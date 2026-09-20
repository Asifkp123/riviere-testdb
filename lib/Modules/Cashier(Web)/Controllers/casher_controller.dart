import 'dart:async';
import 'dart:convert';

import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import 'package:flutter/services.dart';
import 'package:universal_html/html.dart' as html;
import 'package:share_plus/share_plus.dart';
import 'package:cross_file/cross_file.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';

import 'package:riviere/Modules/Cashier(Web)/Services/region_sale_repor_cash_sheet/region_sale_report_cash_sheet_pdf.dart';
import 'package:riviere/Modules/Cashier(Web)/Services/region_sale_repor_cash_sheet/region_sale_report_cash_sheet_excel.dart';
import 'package:riviere/Modules/Cashier(Web)/models/staff.dart';
import 'package:riviere/Modules/store manager (Web)/modal/couponModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:riviere/Services/firestore_logger.dart';

import 'package:excel/excel.dart' hide Border;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../../utils/api_urls.dart';
import '../../Head Cashier/Controllers/headCashierDashboardScreenController.dart';
import '../../Sales Executive/models/salesReportModelForSe.dart';
import 'package:riviere/Modules/Store Operator/modals/class.dart';
import '../Services/cashier_homescreen_excel_service.dart';
import '../Services/regionsalesreport/region_sales_report_excel_service.dart';
import '../Services/regionsalesreport/region_sales_report_pdf_service.dart';
import '../models/CouponReportModel.dart';
import '../models/cashSettleMentModel.dart';
import '../models/searchRoute_Model.dart';
import '../models/credit_settlement_model.dart';
import '../models/search_tabs_Model.dart';

import '../Services/cashier_homescreen_pdf_service.dart';
import '../Services/sales_by_cash_sheet/sales_by_cash_sheet_pdf.dart';
import '../Services/sales_by_cash_sheet/sales_by_cash_sheet_excel.dart';

class CashierProvider with ChangeNotifier {
  DateTime parseDateSafely(dynamic date) {
    if (date == null) return DateTime.now();
    if (date is Timestamp) return date.toDate();
    if (date is DateTime) return date;
    return DateTime.tryParse(date.toString()) ?? DateTime.now();
  }

  CashierProvider() {
    startNotificationListener();
  }

  bool isLoading = false;

  /// for headCash total fetch home page
  // Future<void> fetchTotalProductsFromTotalSalesForHC(String regionId,BuildContext context) async {
  //   final Map<String, Map<String, dynamic>> productMap = {};
  //   double totalDeposit = 0.0;
  //   double totalDepositPrice = 0.0/;
  //   double totalFacility = 0.0;
  //   double totalDsrBottles=0.0;
  //   double totalDsrBottlesAmount=0.0;
  //   totalSalesProductsHistory.clear();
  //   // DateTime startDate = DateTime(selectedCashierDateTime.year, selectedCashierDateTime.month, selectedCashierDateTime.day);
  //   // DateTime endDate = DateTime(selectedCashierDateTime.year, selectedCashierDateTime.month, selectedCashierDateTime.day, 23, 59, 59, 999);
  //   final dateProvider = Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
  //   DateTime firstDate = DateTime(dateProvider.selectedDate.year, dateProvider.selectedDate.month, dateProvider.selectedDate.day);
  //   DateTime endDate = DateTime(dateProvider.selectedDate.year, dateProvider.selectedDate.month, dateProvider.selectedDate.day, 23, 59, 59, 999);
  //   ;
  //   QuerySnapshot<Map<String, dynamic>>  billsSnapshot= await db.collection('BILLS')
  //       .where("REGION_ID",isEqualTo: regionId)
  //       .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
  //       .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate).get();
  //   // switch(fromWhere){
  //   //   case "TOTAL_SALES":
  //   //     billsSnapshot= await db.collection('BILLS')
  //   //         .where("ADDED_BY_ID",isEqualTo: staffId)
  //   //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
  //   //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate).get();
  //   //     break;
  //   //   case "SALES_BY_CASH":
  //   //     billsSnapshot= await db.collection('BILLS')
  //   //         .where("ADDED_BY_ID",isEqualTo: staffId)
  //   //         .where("PAYMENT_TYPE", arrayContains: "CASH")
  //   //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
  //   //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //   //         .get();
  //   //     break;
  //   //   case "SALES_BY_CARD":
  //   //     billsSnapshot= await db.collection('BILLS')
  //   //         .where("ADDED_BY_ID",isEqualTo: staffId)
  //   //         .where("PAYMENT_TYPE", arrayContains: "CARD")
  //   //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
  //   //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //   //         .get();
  //   //     break;
  //   //     default:
  //   //     break;
  //   // }
  //   totalSalesProductsHistory.clear();
  //   for (var doc in billsSnapshot.docs) {
  //     final data = doc.data();
  //     totalDsrBottles+= (data["DSR_BOTTLES"] ?? 0).toDouble();
  //     totalDsrBottlesAmount+=(data["DSR_BOTTLES"] ?? 0).toDouble()*(data["CUSTOMER_PRICE"] ?? 0).toDouble();
  //     if (data['PRODUCTS'] is Map<String, dynamic>) {
  //       final productsMap = Map<String, dynamic>.from(data['PRODUCTS']);
  //
  //       for (var entry in productsMap.entries) {
  //         final productData = Map<String, dynamic>.from(entry.value);
  //         final name = (productData["NAME"] ?? "").toString();
  //         final quantity = (productData["QUANTITY"] ?? 0).toDouble();
  //         final price = (productData["PRICE"] ?? 0).toDouble();
  //         final category = (productData["CATEGORY"] ?? "").toString();
  //
  //         if (name.isNotEmpty) {
  //           if (!productMap.containsKey(name)) {
  //             productMap[name] = {
  //               'name': name,
  //               'count': 0.0,
  //               'totalAmount': 0.0,
  //               'category':category,
  //
  //             };
  //           }
  //           productMap[name]!['count'] += quantity;
  //           productMap[name]!['totalAmount'] += quantity * price;
  //         }
  //       }
  //     }
  //     // --- FIVE_GALLON_BOTTLE ---
  //     if (data["FIVE_GALLON_BOTTLE"] is Map<String, dynamic>) {
  //       final bottleData = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //
  //       totalDeposit += (bottleData["DEPOSIT"] ?? 0).toDouble();
  //       totalDepositPrice = (bottleData["DEPOSIT_PRICE"] ?? 0).toDouble();
  //       totalFacility += (bottleData["FACILITY"] ?? 0).toDouble();
  //     }
  //   }
  //   totalSalesProductsHistory = productMap.values.toList();
  //
  //   totalSalesProductsHistory.add({
  //     'name': 'Water',
  //     'count': totalDsrBottles,
  //     'totalAmount': totalDsrBottlesAmount,
  //     'category': 'Water',
  //   });
  //   totalSalesProductsHistory.add({
  //     'name': 'Five Gallon Bottle Deposit',
  //     'count': totalDeposit,
  //     'totalAmount': totalDeposit*totalDepositPrice,
  //     'category': 'Five Gallon Deposit',
  //   });
  //   totalSalesProductsHistory.add({
  //     'name': 'Five Gallon Bottle Facility',
  //     'count': totalFacility,
  //     'totalAmount': 0,
  //     'category': 'Five Gallon Facility',
  //   });
  //
  //   totalSalesProductsHistory.add({
  //     'name': 'Total',
  //     'count': totalSalesProductsHistory.fold(0.0, (price, item) => price + item['count']??0.0),
  //     'totalAmount': totalSalesProductsHistory.fold(0.0, (price, item) => price + item['totalAmount']??0.0),
  //     'category': 'Total',
  //   });
  //   List<String> customOrder = [
  //     "Water",
  //     "Five Gallon Deposit",
  //     "Five Gallon Facility",
  //     "Accessories",
  //     "Pet Bottles",
  //     "Total",
  //   ];
  //   totalSalesProductsHistory.sort((a, b) {
  //     int indexA = customOrder.indexOf(a['category']);
  //     int indexB = customOrder.indexOf(b['category']);
  //     indexA = indexA == -1 ? customOrder.length : indexA;
  //     indexB = indexB == -1 ? customOrder.length : indexB;
  //
  //     return indexA.compareTo(indexB);
  //   });
  //
  //
  //   notifyListeners();
  // }
  /// for headCash total fetch home page
//   Future<void> fetchTotalProductsFromTotalSalesForHC(
//       String regionId, BuildContext context,
//       {String? routeNumber}) async {
//     print(
//         "fetchTotalProductsFromTotalSalesForHC called with regionId: $regionId, route: $routeNumber");
//
//     final Map<String, Map<String, dynamic>> productMap = {};
//
//     totalSalesProductsHistory.clear();
//     double totalDsrBottles = 0.0;
//     double totalDsrBottlesAmount = 0.0;
//     double totalFocBottles = 0.0;
//     double totalMfocBottles = 0.0;
//
//     final dateProvider =
//         Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
//
//     DateTime firstDate = DateTime(dateProvider.selectedDate.year,
//         dateProvider.selectedDate.month, dateProvider.selectedDate.day);
//
//     DateTime endDate = DateTime(
//         dateProvider.selectedDate.year,
//         dateProvider.selectedDate.month,
//         dateProvider.selectedDate.day,
//         23,
//         59,
//         59,
//         999);
//
//     final startOfDay =
//         "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";
//
//     final endOfDay =
//         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
//
//     var query = db
//         .collection('BILLS')
//         .where("REGION_ID", isEqualTo: regionId)
//         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
//
//     if (routeNumber != null && routeNumber.isNotEmpty) {
//       query = query.where("ROUTE_NUMBER", isEqualTo: routeNumber);
//     }
//
//     QuerySnapshot<Map<String, dynamic>> billsSnapshot = await query.get();
//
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

  //
  // Future<void> fetchTotalProductsFromTotalSalesForCashier(
  //   String regionId,
  //   String routeNumber,
  //   BuildContext context,
  // ) async {
  //   Map<String, String> executiveNames = {};
  //   Map<String, String> executiveIds = {};
  //
  //   try {
  //     final executivesSnapshot = await db
  //         .collection("STAFF_DETAILS")
  //         .where("STAFF_REGION_ID", isEqualTo: regionId)
  //         .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive")
  //         .get();
  //
  //     for (var doc in executivesSnapshot.docs) {
  //       final data = doc.data();
  //       final name = data['STAFF_NAME']?.toString() ?? '';
  //       final sid = data['STAFF_ID']?.toString() ?? '';
  //       final routes = data['STAFF_ROUTE'] ?? [];
  //
  //       if (routes is List) {
  //         for (var r in routes) {
  //           executiveNames[r.toString().trim()] = name;
  //           executiveIds[r.toString().trim()] = sid;
  //         }
  //       }
  //     }
  //   } catch (e) {
  //     print("Error fetching executives for region: $e");
  //   }
  //   print(
  //       "fetchTotalProductsFromTotalSalesForHC called with regionId: $regionId");
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? cashierId = prefs.getString("userId");
  //   print(cashierId);
  //   final Map<String, Map<String, dynamic>> productMap = {};
  //
  //   double totalDeposit = 0.0;
  //   double totalDepositPrice = 0.0;
  //   double totalDsrBottles = 0.0;
  //   double totalDsrBottlesAmount = 0.0;
  //   double totalFocBottles = 0.0;
  //   double totalCouponCount = 0.0; // ADD THIS to track total coupons
  //   double totalMfocBottles = 0.0; // ADD THIS to track total coupons
  //
  //   totalSalesProductsHistory.clear();
  //
  //   final dateProvider =
  //       Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
  //
  //   final start = dateProvider.startDateForRegionSalesReport;
  //   final end = dateProvider.endDateForRegionSalesReport;
  //
  //   if (start == null || end == null) {
  //     print("Date range not selected");
  //     return;
  //   }
  //
  //   // DateTime firstDate = DateTime(start.year, start.month, start.day);
  //   //
  //   // DateTime endDate = DateTime(
  //   //   end.year,
  //   //   end.month,
  //   //   end.day,
  //   //   23,
  //   //   59,
  //   //   59,
  //   //   999,
  //   // );
  //
  //   // QuerySnapshot<Map<String, dynamic>> billsSnapshot = await db
  //   //     .collection('BILLS')
  //   //     .where("SETTLED_BY", isEqualTo: cashierId)
  //   //     // .where("REGION_ID", isEqualTo: regionId)
  //   //     .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
  //   //     .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //   //     .get();
  //
  //   final startOfDay =
  //       "${start.year}-${start.month.toString().padLeft(2, '0')}-${start.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //   final endOfDay =
  //       "${end.year}-${end.month.toString().padLeft(2, '0')}-${end.day.toString().padLeft(2, '0')} 23:59:59";
  //
  //   var query = db
  //       .collection('BILLS')
  //       .where("SETTLED_BY", isEqualTo: cashierId)
  //       .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //       .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
  //
  //   if (routeNumber != null && routeNumber.toString().isNotEmpty) {
  //     query = query.where("ROUTE_NUMBER", isEqualTo: routeNumber);
  //   }
  //
  //   final billsSnapshot = await query.get();
  //
  //   for (var doc in billsSnapshot.docs) {
  //     final data = doc.data();
  //     final String route = (data['ROUTE_NUMBER'] ?? 'N/A').toString().trim();
  //     final String originalId = (data['ADDED_BY_ID'] ?? 'Unknown').toString();
  //     final String execId = executiveIds[route] ?? '';
  //     final String sid = execId.isNotEmpty ? execId : originalId;
  //
  //     if (selectedSalesExecutiveId.isNotEmpty && sid != selectedSalesExecutiveId) {
  //       continue;
  //     }
  //
  //     final billId = doc.id;
  //
  //     // ✅ REMOVED fiveGallonVatAmount — no longer used for water
  //     final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
  //     final coupon = (data["COUPON_COUNT"] ?? 0).toDouble();
  //     final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
  //     final mfoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
  //     final netFilled = filled - coupon;
  //     final waterPrice = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
  //     final taxCategory = (data["TAX_CATEGORY"] ?? "").toString();
  //     final vatAmount = (data["VAT_AMOUNT"] ?? 0).toDouble();
  //
  //     // ✅ FIX: use qty × price so amount is always consistent with unitPrice
  //     double fiveGallonVat =
  //         (data["FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
  //     // double waterLineAmount = taxCategory == "EXCLUDING" && fiveGallonVat > 0
  //     //     ? fiveGallonVat
  //     //     : netFilled * waterPrice;
  //     double waterLineAmount = 0;
  //     if (netFilled > 0) {
  //       waterLineAmount = taxCategory == "EXCLUDING" && fiveGallonVat > 0
  //           ? fiveGallonVat
  //           : netFilled * waterPrice;
  //     }
  //     totalDsrBottles += netFilled;
  //     totalDsrBottlesAmount += waterLineAmount; // ✅ fixed
  //     totalFocBottles += foc;
  //     totalMfocBottles += mfoc;
  //
  //     // ---- Ensure WATER exists ----
  //     if (!productMap.containsKey("Water")) {
  //       productMap["Water"] = {
  //         'name': "Water",
  //         'count': 0.0,
  //         'totalAmount': 0.0,
  //         'category': "Water",
  //         'details': []
  //       };
  //     }
  //
  //     // ---- Add WATER details ----
  //     productMap["Water"]!['count'] += netFilled;
  //     productMap["Water"]!['totalAmount'] += waterLineAmount; // ✅ fixed
  //     // productMap["Water"]!['details'].add({
  //     //   'billId': billId,
  //     //   'date': data["ADDED_BY_DATE"],
  //     //   'quantity': netFilled,
  //     //   'unitPrice': waterPrice,
  //     //   'amount': waterLineAmount, // ✅ fixed: qty × unitPrice = consistent
  //     // });
  //     if (netFilled > 0) {
  //       productMap["Water"]!['details'].add({
  //         'billId': billId,
  //         'date': data["ADDED_BY_DATE"],
  //         'quantity': netFilled,
  //         'unitPrice': waterPrice,
  //         'amount': waterLineAmount,
  //       });
  //     }
  //     // ---- ADD FOC BOTTLES TRACKING ----
  //     if (foc > 0) {
  //       if (!productMap.containsKey("FOC Bottles")) {
  //         productMap["FOC Bottles"] = {
  //           'name': "FOC Bottles",
  //           'count': 0.0,
  //           'totalAmount': 0.0,
  //           'category': "FOC",
  //           'details': []
  //         };
  //       }
  //       productMap["FOC Bottles"]!['count'] += foc;
  //       productMap["FOC Bottles"]!['totalAmount'] += 0;
  //       productMap["FOC Bottles"]!['details'].add({
  //         'billId': billId,
  //         'date': data["ADDED_BY_DATE"],
  //         'quantity': foc,
  //         'unitPrice': 0,
  //         'amount': 0,
  //       });
  //     }
  //
  //     // ---- ADD M-FOC BOTTLES TRACKING ----
  //     if (mfoc > 0) {
  //       if (!productMap.containsKey("M-FOC Bottles")) {
  //         productMap["M-FOC Bottles"] = {
  //           'name': "M-FOC Bottles",
  //           'count': 0.0,
  //           'totalAmount': 0.0,
  //           'category': "M-FOC",
  //           'details': []
  //         };
  //       }
  //       productMap["M-FOC Bottles"]!['count'] += mfoc;
  //       productMap["M-FOC Bottles"]!['totalAmount'] += 0;
  //       productMap["M-FOC Bottles"]!['details'].add({
  //         'billId': billId,
  //         'date': data["ADDED_BY_DATE"],
  //         'quantity': mfoc,
  //         'unitPrice': 0,
  //         'amount': 0,
  //       });
  //     }
  //
  //     // ---- COUPON DETAILS (per-coupon breakdown) ----
  //     if (data["PAYMENT_TYPE"] != null &&
  //         (data["PAYMENT_TYPE"] as List).contains("COUPON")) {
  //       final List<dynamic> couponDetailsList =
  //           (data["COUPON_DETAILS"] as List<dynamic>?) ?? [];
  //
  //       if (couponDetailsList.isEmpty) {
  //         print(
  //             "DEBUG_ROUTE: BillId: $billId, COUPON in PAYMENT_TYPE but COUPON_DETAILS is empty");
  //       }
  //
  //       for (var couponEntry in couponDetailsList) {
  //         final Map<String, dynamic> couponMap =
  //             couponEntry as Map<String, dynamic>;
  //
  //         final int redeemedCount = (couponMap["redeemed_count"] ?? 0) as int;
  //         final double unitPrice = (couponMap["leaf_price"] ?? 0).toDouble();
  //         final double totalAmount =
  //             (couponMap["total_amount"] ?? 0).toDouble();
  //         String couponName =
  //             (couponMap["coupon_name"] ?? "").toString().trim();
  //
  //         if (couponName.isEmpty) couponName = "Coupon";
  //
  //         print("DEBUG_ROUTE11111: BillId: $billId, CouponName: '$couponName', "
  //             "RedeemedCount: $redeemedCount, LeafPrice: $unitPrice, Total: $totalAmount");
  //
  //         if (redeemedCount <= 0) continue;
  //
  //         productMap["Water"]!['count'] += redeemedCount.toDouble();
  //         productMap["Water"]!['totalAmount'] += totalAmount;
  //         productMap["Water"]!['details'].add({
  //           'billId': billId,
  //           'date': data["ADDED_BY_DATE"],
  //           'quantity': redeemedCount.toDouble(),
  //           'unitPrice': unitPrice,
  //           'amount': totalAmount,
  //           'couponName': couponName,
  //         });
  //       }
  //     }
  //
  //     // ----------------------------------------------------------
  //     // PRODUCTS
  //     // ----------------------------------------------------------
  //     if (data['PRODUCTS'] != null) {
  //       final rawProducts = data['PRODUCTS'];
  //       final Map<String, dynamic> productsMapInDoc = {};
  //
  //       if (rawProducts is Map) {
  //         rawProducts.forEach((k, v) {
  //           if (v is Map) {
  //             productsMapInDoc[k.toString()] = Map<String, dynamic>.from(v);
  //           }
  //         });
  //       }
  //
  //       print("DEBUG_ROUTE PRODUCTS keys: ${productsMapInDoc.keys.toList()}");
  //
  //       for (var entry in productsMapInDoc.entries) {
  //         final productData = Map<String, dynamic>.from(entry.value);
  //
  //         final name = (productData["NAME"] ?? "").toString();
  //         final quantity = (productData["QUANTITY"] ?? 0).toDouble();
  //         final price = (productData["PRICE"] ?? 0).toDouble();
  //         final category = (productData["CATEGORY"] ?? "").toString();
  //         final agreement = (productData["AGREEMENT_TYPE"] ?? "").toString();
  //         final plan = (productData["PLAN"] ?? "").toString();
  //         final productVatAmount =
  //             (productData["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
  //
  //         print("DEBUG_ROUTE PRODUCT: name=$name, qty=$quantity, "
  //             "category=$category, agreement=$agreement, plan=$plan, vat=$productVatAmount");
  //
  //         if (name.isEmpty) continue;
  //         if (category == "Accessories" && plan == "Facility") continue;
  //         if (!(agreement == "NEW" ||
  //             agreement == "EXTRA" ||
  //             agreement == "NIL")) continue;
  //
  //         final bool isFacilityProduct =
  //             (category.toLowerCase() == "facility" ||
  //                 plan.toLowerCase() == "facility");
  //
  //         double lineAmount = isFacilityProduct ? 0 : productVatAmount;
  //
  //         if (!productMap.containsKey(name)) {
  //           productMap[name] = {
  //             'name': name,
  //             'count': 0.0,
  //             'totalAmount': 0.0,
  //             'category': category,
  //             'isFacility': isFacilityProduct,
  //             'details': []
  //           };
  //         }
  //
  //         productMap[name]!['count'] += quantity;
  //         productMap[name]!['totalAmount'] += lineAmount;
  //         productMap[name]!['isFacility'] = isFacilityProduct;
  //         productMap[name]!['details'].add({
  //           'billId': billId,
  //           'date': data["ADDED_BY_DATE"],
  //           'quantity': quantity,
  //           'unitPrice': price,
  //           'amount': lineAmount,
  //           'isFacility': isFacilityProduct,
  //         });
  //       }
  //     }
  //     // PET BOTTLES FOC (NEW LOGIC)
  //     // ----------------------------------------------------------
  //     if (data['PRODUCTS'] is Map<String, dynamic>) {
  //       final productsMap = Map<String, dynamic>.from(data['PRODUCTS']);
  //
  //       for (var entry in productsMap.entries) {
  //         final productData = Map<String, dynamic>.from(entry.value);
  //
  //         final name = (productData["NAME"] ?? "").toString();
  //         final category = (productData["CATEGORY"] ?? "").toString();
  //         final foc = (productData["FOC"] ?? 0);
  //         final focCount =
  //             foc is int ? foc.toDouble() : (foc as num).toDouble();
  //
  //         if (category != "Pet Bottles" || name.isEmpty || focCount <= 0)
  //           continue;
  //
  //         final focKey = "$name FOC";
  //
  //         productMap.putIfAbsent(
  //           focKey,
  //           () => {
  //             'name': name,
  //             'count': 0.0,
  //             'totalAmount': 0.0,
  //             'category': 'Pet Bottles FOC',
  //             'details': [],
  //             'isFocItem': true,
  //           },
  //         );
  //
  //         productMap[focKey]!['count'] += focCount;
  //       }
  //     }
  //     // ----------------------------------------------------------
  //     // FIVE GALLON BOTTLE (Deposit)
  //     // ----------------------------------------------------------
  //     if (data["FIVE_GALLON_BOTTLE"] is Map<String, dynamic>) {
  //       final bottleData =
  //           Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //       final agreementType = (data["AGREEMENT_TYPE"] ?? "").toString();
  //
  //       if (agreementType == "NEW" || agreementType == "EXTRA") {
  //         double deposit = (bottleData["DEPOSIT"] ?? 0).toDouble();
  //         double depositPrice = (bottleData["DEPOSIT_PRICE"] ?? 0).toDouble();
  //         final depositName = "Five Gallon Bottle Deposit";
  //
  //         if (!productMap.containsKey(depositName)) {
  //           productMap[depositName] = {
  //             'name': depositName,
  //             'count': 0.0,
  //             'totalAmount': 0.0,
  //             'category': 'Five Gallon Deposit',
  //             'details': []
  //           };
  //         }
  //
  //         productMap[depositName]!['count'] += deposit;
  //         productMap[depositName]!['totalAmount'] += deposit * depositPrice;
  //         productMap[depositName]!['details'].add({
  //           'billId': billId,
  //           'date': data["ADDED_BY_DATE"],
  //           'deposit': deposit,
  //           'unitPrice': depositPrice,
  //           'amount': deposit * depositPrice,
  //         });
  //       }
  //     }
  //
  //     // ----------------------------------------------------------
  //     // COUPON DATA (coupon card sales)
  //     // ----------------------------------------------------------
  //     if (data["COUPON_DATA"] is Map<String, dynamic>) {
  //       final couponDataMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
  //
  //       for (var entry in couponDataMap.entries) {
  //         final couponData = Map<String, dynamic>.from(entry.value);
  //
  //         final name = (couponData["NAME"] ?? "").toString();
  //         final quantity = (couponData["QUANTITY"] ?? 0).toDouble();
  //         final price = (couponData["PRICE"] ?? 0).toDouble();
  //         final couponVatAmount =
  //             (couponData["COUPON_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
  //         if (name.isEmpty) continue;
  //
  //         if (!productMap.containsKey(name)) {
  //           productMap[name] = {
  //             'name': name,
  //             'count': 0.0,
  //             'totalAmount': 0.0,
  //             'category': 'Coupon',
  //             'details': []
  //           };
  //         }
  //
  //         productMap[name]!['count'] += quantity;
  //         productMap[name]!['totalAmount'] += couponVatAmount;
  //         productMap[name]!['details'].add({
  //           'billId': billId,
  //           'date': data["ADDED_BY_DATE"],
  //           'quantity': quantity,
  //           'unitPrice': price,
  //           'amount': couponVatAmount,
  //         });
  //       }
  //     }
  //   }
  //
  //   // Aggregate details by unit price for each product
  //   productMap.forEach((key, item) {
  //     List details = item['details'] ?? [];
  //     if (details.isEmpty) return;
  //
  //     final filteredDetails = aggregateDetailsByUnitPrice(details)
  //         .where((d) => (d['quantity'] ?? d['deposit'] ?? 0) > 0)
  //         .toList();
  //
  //     item['details'] = filteredDetails;
  //
  //     // ✅ Recalculate totalAmount from filtered details
  //     item['totalAmount'] = filteredDetails.fold(
  //       0.0,
  //       (sum, d) => sum + ((d['amount'] ?? 0.0) as num).toDouble(),
  //     );
  //   });
  //
  //   // Convert map to list (hide zeros)
  //   // Convert map to list (hide zeros)
  //   totalSalesProductsHistory = productMap.values
  //       .where((item) =>
  //           (item['count'] ?? 0) > 0 || (item['totalAmount'] ?? 0) > 0)
  //       .toList();
  //
  //   // ✅ Add summary row AFTER recalculation
  //   totalSalesProductsHistory.add({
  //     'name': 'Total',
  //     'count': totalSalesProductsHistory.fold(
  //         0.0, (a, b) => a + (b['count'] ?? 0.0)),
  //     'totalAmount': totalSalesProductsHistory.fold(
  //         0.0, (a, b) => a + (b['totalAmount'] ?? 0.0)),
  //     'category': 'Total',
  //     'details': []
  //   });
  //
  //   notifyListeners();
  // }
  /// cloud function

  Future<void> fetchTotalProductsFromTotalSalesForHC(
      String regionId, BuildContext context,
      {String? routeNumber}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTotalProductsFromTotalSalesForHC',
    );
    print(
        "🔥 [HC Telemetry] fetchTotalProductsFromTotalSalesForHC started (regionId=$regionId)");

    final dateProvider =
        Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);

    DateTime firstDate = DateTime(dateProvider.selectedDate.year,
        dateProvider.selectedDate.month, dateProvider.selectedDate.day);

    DateTime endDate = DateTime(
        dateProvider.selectedDate.year,
        dateProvider.selectedDate.month,
        dateProvider.selectedDate.day,
        23,
        59,
        59,
        999);

    final startOfDay = firstDate.toIso8601String();
    final endOfDay = endDate.toIso8601String();

    try {
      final uri = Uri.parse(
              "$backendUrl/api/total-products-from-total-sales-head-cashier")
          .replace(
        queryParameters: {
          'regionId': regionId,
          if (routeNumber != null && routeNumber.isNotEmpty)
            'routeNumber': routeNumber,
          'startDate': startOfDay,
          'endDate': endOfDay,
        },
      );

      final response = await http.get(uri, headers: {
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        if (responseData['success'] == true && responseData['data'] != null) {
          final data = responseData['data'];

          // Clear and update the history list
          totalSalesProductsHistory.clear();
          if (data['totalSalesProductsHistory'] != null) {
            totalSalesProductsHistory = List<Map<String, dynamic>>.from(
                data['totalSalesProductsHistory']);
          }

          // Update total VAT amount
          totalVatAmount = (data['totalVatAmount'] ?? 0.0).toDouble();

          print(
              "✅ [HC Telemetry] fetchTotalProductsFromTotalSalesForHC completed: ${totalSalesProductsHistory.length} products");
        } else {
          throw Exception(responseData['message'] ?? "Unknown server error");
        }
      } else {
        throw Exception(
            "Failed to fetch data: Server returned status code ${response.statusCode}");
      }
    } catch (error, stackTrace) {
      session.trackError(error.toString(), stackTrace);
      print(
          "❌ [HC Telemetry] Error in fetchTotalProductsFromTotalSalesForHC: $error");
    } finally {
      notifyListeners();
      session.end();
    }
  }

  Future<void> fetchTotalProductsFromTotalSalesForCashier(
    String regionId,
    String routeNumber,
    BuildContext context,
  ) async {
    print("rfjhbgvj3hrtg  " + routeNumber);
    print("rfjhbgvj3hrtg  " + regionId);
    try {
      final dateProvider = Provider.of<HeadCashierDashboardScreenProvider>(
        context,
        listen: false,
      );

      final start = dateProvider.startDateForRegionSalesReport;
      final end = dateProvider.endDateForRegionSalesReport;

      if (start == null || end == null) {
        print("Date range not selected");
        return;
      }

      final prefs = await SharedPreferences.getInstance();
      final cashierId = prefs.getString("userId") ?? "";

      final startDateStr =
          "${start.year}-${start.month.toString().padLeft(2, '0')}-${start.day.toString().padLeft(2, '0')}";
      final endDateStr =
          "${end.year}-${end.month.toString().padLeft(2, '0')}-${end.day.toString().padLeft(2, '0')}";

      final params = <String, String>{
        "regionId": regionId,
        "cashierId": cashierId,
        "startDate": startDateStr,
        "endDate": endDateStr,
      };

      if (routeNumber.trim().isNotEmpty &&
          routeNumber.trim().toLowerCase() != "all") {
        params["routeNumber"] = routeNumber.trim();
      }
      if (selectedSalesExecutiveId.trim().isNotEmpty) {
        params["selectedSalesExecutiveId"] = selectedSalesExecutiveId.trim();
      }

      final uri = Uri.parse(
        "$backendUrl/api/total-products-from-total-sales-cashier",
      ).replace(queryParameters: params);

      print("Calling API: $uri");

      final response = await http.get(uri).timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          throw Exception("Request timed out");
        },
      );

      print("Response status: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        if (decoded["success"] == true) {
          final data = decoded["data"];
          final List<dynamic> history = data["totalSalesProductsHistory"] ?? [];

          totalSalesProductsHistory
            ..clear()
            ..addAll(history.cast<Map<String, dynamic>>());

          print(
              "Fetched ${totalSalesProductsHistory.length} product rows successfully");

          notifyListeners();
        } else {
          print("API returned success=false: ${decoded["message"]}");
        }
      } else {
        print("API error: ${response.statusCode} - ${response.body}");
      }
    } on http.ClientException catch (e) {
      print("Network/ClientException: $e");
    } on FormatException catch (e) {
      print("JSON parsing error: $e");
    } catch (e, stackTrace) {
      print(
          "Unexpected error in fetchTotalProductsFromTotalSalesForCashierApi: $e");
      print("StackTrace: $stackTrace");
    }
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

  // Future<void> fetchCustomersByCashReceivedForHC(
  //     String regionId, BuildContext context)
  // async {
  //   customersByCashReceivedList.clear();
  //
  //   final dateProvider =
  //       Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
  //   DateTime firstDate = DateTime(dateProvider.selectedDate.year,
  //       dateProvider.selectedDate.month, dateProvider.selectedDate.day);
  //   DateTime endDate = DateTime(
  //       dateProvider.selectedDate.year,
  //       dateProvider.selectedDate.month,
  //       dateProvider.selectedDate.day,
  //       23,
  //       59,
  //       59,
  //       999);
  //
  //   final billsSnapshot = await db
  //       .collection('BILLS')
  //       .where("REGION_ID", isEqualTo: regionId)
  //       .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
  //       .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //       .where("CUSTOMER_CATEGORY", whereIn: [
  //     "Residence Customer",
  //     "Watchman",
  //     "Corporate Customer",
  //     "Shop"
  //   ]).get();
  //
  //   final serviceSnapshot = await db
  //       .collection('SERVICE_AGREEMENTS')
  //       .where("REGION_ID", isEqualTo: regionId)
  //       .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
  //       .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //      .get();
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
  //
  //
  //     if (isCouponOnlySale||agreementType == "CANCEL" || (isCancelled&&isLost)) {
  //       continue;
  //     }
  //     final Map<String, dynamic> productsMap =
  //     (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //         ? Map<String, dynamic>.from(data["PRODUCTS"])
  //         : {};
  //
  //     List<Map<String, dynamic>> productsList = [];
  //
  //     if (data.containsKey("FOC_BOTTLES")) {
  //
  //       final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
  //
  //       if (foc > 0) {
  //
  //         productsList.add({
  //           'productName': "FOC Bottle",
  //           'category':"FOC Bottle",
  //           'price':0.0,
  //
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
  //     if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //       final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //
  //       final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
  //       final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
  //       final facilityCount = (fg["FACILITY"] ?? 0).toInt();
  //       final mainQty = totalQty - depositCount;
  //       double price = 0.0;
  //
  //
  //
  //       // ---------------- AGREEMENT TYPES ----------------
  //       if (agreementType == "LOST") {
  //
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
  //       }
  //
  //       else if (agreementType == "NEW" || agreementType == "EXTRA") {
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
  //       else if (agreementType == "RETURN") {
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
  //       }
  //
  //       else {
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
  //       if (mainQty > 0&&agreementType == "LOST") {
  //         final name = agreementType == "LOST"
  //             ? "Five Gallon Bottle(Lost)"
  //             : "Water";
  //
  //         productsList.add({
  //           'productName': name,
  //           'category': name,
  //           'price': price,
  //           'qty': totalQty.toDouble(),
  //           'agreementType': agreementType,
  //           'plan': "",
  //           'productId': "",
  //           'returnProductId': "",
  //           'imageUrl': "",
  //         });
  //       }
  //
  //       // ---------------- EXTRA WATER PRODUCT ----------------
  //       final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
  //
  //       if (filled > 0) {
  //         final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
  //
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
  //     else {
  //       final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
  //
  //       if (filled > 0) {
  //         final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
  //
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
  //     productsMap.forEach((key, value) {
  //       if (value is Map) {
  //         final product = Map<String, dynamic>.from(value);
  //         final plan = product["PLAN"] ?? "";
  //
  //         productsList.add({
  //           'productName': product["NAME"] ?? "",
  //           'category': product["CATEGORY"] ?? "",
  //           'price': data["AGREEMENT_TYPE"] == "LOST"
  //               ? ((product["PLAN"] == "Deposit"
  //               ? 0.0
  //               : (product["PRICE"] ?? 0).toDouble()))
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
  //       }
  //     });
  //
  //     if (data["COUPON_DATA"] != null && data["COUPON_DATA"] is Map) {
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
  //     customersByCashReceivedList.add({
  //       'customer name': data["CUSTOMER_NAME"] ?? "",
  //       'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //       'customer id': data["CUSTOMER_ID"] ?? "",
  //       'by cash': (data["CASH"] ?? 0).toDouble(),
  //       'by card': (data["CARD"] ?? 0).toDouble(),
  //       'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
  //       'time': data["ADDED_BY_DATE"] != null
  //           ? data["ADDED_BY_DATE"].toDate()
  //           : DateTime.now(),
  //       'products': productsList,
  //     });
  //   }
  //
  //   // cancelled with lost and cancel
  //   //   for (var doc in serviceSnapshot.docs) {
  //   //     final data = doc.data();
  //   //
  //   //     final List<dynamic> agreements =
  //   //     data["AGREEMENTS"] != null ? List<dynamic>.from(data["AGREEMENTS"]) : [];
  //   //
  //   //     bool isCancelled = agreements.contains("CANCELLED");
  //   //     bool isLost = agreements.contains("LOST");
  //   //
  //   //     final agreementType = data["AGREEMENT_TYPE"] ?? "";
  //   //
  //   //     /// ---- VALID AGREEMENT FILTER ----
  //   //     bool isValidService =
  //   //         agreementType == "CANCEL" ||( agreementType == "LOST" &&
  //   //             isCancelled &&
  //   //             isLost);
  //   //
  //   //     if (!isValidService) continue;
  //   //
  //   //     List<Map<String, dynamic>> productsList = [];
  //   //
  //   //     // ---------------- FOC ----------------
  //   //     if (data.containsKey("FOC_BOTTLES")) {
  //   //       final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
  //   //
  //   //       if (foc > 0) {
  //   //         productsList.add({
  //   //           'productName': "FOC Bottle",
  //   //           'category': "FOC Bottle",
  //   //           'price': 0.0,
  //   //           'qty': foc,
  //   //           'agreementType': agreementType,
  //   //           'plan': "",
  //   //           'productId': "",
  //   //           'returnProductId': "",
  //   //           'imageUrl': "",
  //   //         });
  //   //       }
  //   //     }
  //   //
  //   //     // ---------------- FIVE GALLON ----------------
  //   //     if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //   //       final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //   //
  //   //       final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
  //   //       final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
  //   //       final facilityCount = (fg["FACILITY"] ?? 0).toInt();
  //   //       final mainQty = totalQty - depositCount;
  //   //
  //   //       // LOST CASE
  //   //       if (agreementType == "LOST") {
  //   //         if (depositCount > 0) {
  //   //           productsList.add({
  //   //             'productName': "Five Gallon Deposit(Lost)",
  //   //             'category': "Five Gallon Deposit(Lost)",
  //   //             'price': 0.0,
  //   //             'qty': depositCount.toDouble(),
  //   //             'agreementType': agreementType,
  //   //             'plan': "",
  //   //             'productId': "",
  //   //             'returnProductId': "",
  //   //             'imageUrl': "",
  //   //           });
  //   //         }
  //   //
  //   //         if (mainQty > 0) {
  //   //           productsList.add({
  //   //             'productName': "Five Gallon Bottle(Lost)",
  //   //             'category': "Five Gallon Bottle(Lost)",
  //   //             'price': 0.0,
  //   //             'qty': totalQty.toDouble(),
  //   //             'agreementType': agreementType,
  //   //             'plan': "",
  //   //             'productId': "",
  //   //             'returnProductId': "",
  //   //             'imageUrl': "",
  //   //           });
  //   //         }
  //   //       }
  //   //
  //   //       // CANCEL CASE
  //   //       if (agreementType == "CANCEL") {
  //   //         if (depositCount > 0) {
  //   //           productsList.add({
  //   //             'productName': "Five Gallon Deposit(cancel)",
  //   //             'category': "Five Gallon Deposit(cancel)",
  //   //             'price': -20.0,
  //   //             'qty': depositCount.toDouble(),
  //   //             'agreementType': agreementType,
  //   //             'plan': "",
  //   //             'productId': "",
  //   //             'returnProductId': "",
  //   //             'imageUrl': "",
  //   //           });
  //   //         }
  //   //
  //   //         if (facilityCount > 0) {
  //   //           productsList.add({
  //   //             'productName': "Five Gallon(cancel)",
  //   //             'category': "Five Gallon(cancel)",
  //   //             'price': agreementType == "CANCEL"?0.0:20,
  //   //             'qty': facilityCount.toDouble(),
  //   //             'agreementType': agreementType,
  //   //             'plan': "",
  //   //             'productId': "",
  //   //             'returnProductId': "",
  //   //             'imageUrl': "",
  //   //           });
  //   //         }
  //   //
  //   //         final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
  //   //         final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
  //   //
  //   //         if (filled > 0) {
  //   //           productsList.add({
  //   //             'productName': "Water",
  //   //             'category': "Water",
  //   //             'price': price,
  //   //             'qty': filled,
  //   //             'agreementType': agreementType,
  //   //             'plan': "",
  //   //             'productId': "",
  //   //             'returnProductId': "",
  //   //             'imageUrl': "",
  //   //           });
  //   //         }
  //   //       }
  //   //     }
  //   //
  //   //     // ---------------- OTHER PRODUCTS ----------------
  //   //     final productsMap =
  //   //     (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //   //         ? Map<String, dynamic>.from(data["PRODUCTS"])
  //   //         : {};
  //   //
  //   //     productsMap.forEach((key, value) {
  //   //       if (value is Map) {
  //   //         final product = Map<String, dynamic>.from(value);
  //   //         final plan = product["PLAN"] ?? "";
  //   //
  //   //         productsList.add({
  //   //           'productName': product["NAME"] ?? "",
  //   //           'category': product["CATEGORY"] ?? "",
  //   //           'price': agreementType == "LOST"
  //   //               ? (plan == "Deposit" ? 0.0 : (product["PRICE"] ?? 0).toDouble())
  //   //               : (plan == "Facility" ? 0.0 : (product["PRICE"] ?? 0).toDouble()),
  //   //           'qty': (product["QUANTITY"] ?? 0).toDouble(),
  //   //           'agreementType': product["AGREEMENT_TYPE"] ?? "",
  //   //           'plan': plan,
  //   //           'productId': product["PRODUCT_ID"] ?? "",
  //   //           'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //   //           'imageUrl': product["IMAGE_URL"] ?? "",
  //   //         });
  //   //       }
  //   //     });
  //   //
  //   //     customersByCashReceivedList.add({
  //   //       'customer name': data["CUSTOMER_NAME"] ?? "",
  //   //       'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //   //       'customer id': data["CUSTOMER_ID"] ?? "",
  //   //       'by cash': (data["CASH"] ?? 0).toDouble(),
  //   //       'by card': (data["CARD"] ?? 0).toDouble(),
  //   //       'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
  //   //       'time': data["ADDED_BY_DATE"] != null
  //   //           ? data["ADDED_BY_DATE"].toDate()
  //   //           : DateTime.now(),
  //   //       'products': productsList,
  //   //     });
  //   //   }
  //   for (var doc in serviceSnapshot.docs) {
  //     final data = doc.data();
  //
  //     final List<dynamic> agreements =
  //     data["AGREEMENTS"] != null ? List<dynamic>.from(data["AGREEMENTS"]) : [];
  //
  //     bool isCancelled = agreements.contains("CANCELLED");
  //     bool isLost = agreements.contains("LOST");
  //
  //     final agreementType = data["AGREEMENT_TYPE"] ?? "";
  //
  //
  //     if (agreementType == "LOST" && data["APPROVED_CREDIT_CUSTOMER"] == "APPROVED") {
  //       List<Map<String, dynamic>> productsList = [];
  //
  //       if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //         final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //         final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
  //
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
  //       final productsMap = (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //           ? Map<String, dynamic>.from(data["PRODUCTS"])
  //           : {};
  //
  //       productsMap.forEach((key, value) {
  //         if (value is Map) {
  //           final product = Map<String, dynamic>.from(value);
  //           final productName = product["NAME"] ?? "";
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
  //         'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
  //         'by card': 0.0,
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
  //     /// ---- VALID AGREEMENT FILTER ----
  //     bool isValidService =
  //         agreementType == "CANCEL" || (agreementType == "LOST" &&
  //             isCancelled &&
  //             isLost);
  //
  //     if (!isValidService) continue;
  //
  //     List<Map<String, dynamic>> productsList = [];
  //
  //     // ---------------- FOC ----------------
  //     if (data.containsKey("FOC_BOTTLES")) {
  //       final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
  //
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
  //       // LOST CASE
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
  //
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
  //       // CANCEL CASE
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
  //
  //         if (facilityCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon(cancel)",
  //             'category': "Five Gallon(cancel)",
  //             'price': agreementType == "CANCEL"?0.0:20,
  //             'qty': facilityCount.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //
  //         final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
  //         final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
  //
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
  //
  //         productsList.add({
  //           'productName': product["NAME"] ?? "",
  //           'category': product["CATEGORY"] ?? "",
  //           'price': agreementType == "LOST"
  //               ? (plan == "Deposit" ? 0.0 : (product["PRICE"] ?? 0).toDouble())
  //               : (plan == "Facility" ? 0.0 : (product["PRICE"] ?? 0).toDouble()),
  //           'qty': (product["QUANTITY"] ?? 0).toDouble(),
  //           'agreementType': product["AGREEMENT_TYPE"] ?? "",
  //           'plan': plan,
  //           'productId': product["PRODUCT_ID"] ?? "",
  //           'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //           'imageUrl': product["IMAGE_URL"] ?? "",
  //         });
  //       }
  //     });
  //
  //     customersByCashReceivedList.add({
  //       'customer name': data["CUSTOMER_NAME"] ?? "",
  //       'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //       'customer id': data["CUSTOMER_ID"] ?? "",
  //       'by cash': (data["CASH"] ?? 0).toDouble(),
  //       'by card': (data["CARD"] ?? 0).toDouble(),
  //       'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
  //       'time': data["ADDED_BY_DATE"] != null
  //           ? data["ADDED_BY_DATE"].toDate()
  //           : DateTime.now(),
  //       'products': productsList,
  //     });
  //   }
  //
  //   notifyListeners();
  // }
// old
//   Future<void> fetchCustomersByCashReceivedForHC(
//       String regionId, BuildContext context,
//       {String? routeNumber}) async {
//     customersByCashReceivedList.clear();
//
//     final dateProvider =
//         Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
//
//     DateTime firstDate = DateTime(dateProvider.selectedDate.year,
//         dateProvider.selectedDate.month, dateProvider.selectedDate.day);
//
//     DateTime endDate = DateTime(
//         dateProvider.selectedDate.year,
//         dateProvider.selectedDate.month,
//         dateProvider.selectedDate.day,
//         23,
//         59,
//         59,
//         999);
//
//     final startOfDay =
//         "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";
//
//     final endOfDay =
//         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
//
//     try {
//       var billsQuery = db
//           .collection('BILLS')
//           .where("REGION_ID", isEqualTo: regionId)
//           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
//
//       var serviceQuery = db
//           .collection('SERVICE_AGREEMENTS')
//           .where("REGION_ID", isEqualTo: regionId)
//           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
//
//       if (routeNumber != null && routeNumber.isNotEmpty) {
//         billsQuery = billsQuery.where("ROUTE_NUMBER", isEqualTo: routeNumber);
//         serviceQuery =
//             serviceQuery.where("ROUTE_NUMBER", isEqualTo: routeNumber);
//       }
//
//       final billsSnapshot = await billsQuery.get();
//
//       final serviceSnapshot = await serviceQuery.get();
//
//       customersByCashReceivedList.clear();
//
//
//       for (var doc in billsSnapshot.docs) {
//         final data = doc.data();
//         if (data["CREDIT_CUSTOMER"] == "YES") {
//           continue;
//         }
//         final grandTotal = (data["GRAND_TOTAL"] ?? 0).toDouble();
//         final paymentTypeList = data["PAYMENT_TYPE"] as List<dynamic>? ?? [];
//         final isCouponOnlySale = grandTotal == 0;
//
//         final List<dynamic> agreements = data["AGREEMENTS"] != null
//             ? List<dynamic>.from(data["AGREEMENTS"])
//             : [];
//         bool isCancelled = agreements.contains("CANCELLED");
//         bool isLost = agreements.contains("LOST");
//
//         final agreementType = data["AGREEMENT_TYPE"] ?? "";
//         final billType = data["BILL_TYPE"] ?? "";
//
//         if (agreementType == "CANCEL") continue;
//         if (agreementType != "NEW" &&
//             agreementType != "EXTRA" &&
//             billType != "SALE") {
//           if ((isCouponOnlySale && agreementType != "RETURN") ||
//               agreementType == "CANCEL" ||
//               (isCancelled && isLost)) {
//             continue;
//           }
//         }
//
//         final Map<String, dynamic> productsMap =
//         (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
//             ? Map<String, dynamic>.from(data["PRODUCTS"])
//             : {};
//
//         List<Map<String, dynamic>> productsList = [];
//
//         // ---------------- FOC ----------------
//         if (data.containsKey("FOC_BOTTLES")) {
//           final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
//           if (foc > 0) {
//             productsList.add({
//               'productName': "FOC Bottle",
//               'category': "FOC Bottle",
//               'price': 0.0,
//               'qty': foc,
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//
//         // ---------------- M-FOC ----------------
//         if (data.containsKey("M_FOC_BOTTLES")) {
//           final mfoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
//           if (mfoc > 0) {
//             productsList.add({
//               'productName': "M-FOC Bottle",
//               'category': "M-FOC Bottle",
//               'price': 0.0,
//               'qty': mfoc,
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//
//         // ---------------- FIVE GALLON BOTTLE ----------------
//         if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//           final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//
//           final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
//           final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
//           final facilityCount = (fg["FACILITY"] ?? 0).toInt();
//           final mainQty = totalQty - depositCount;
//           double price = 0.0;
//
//           // ---------------- AGREEMENT TYPES ----------------
//           if (agreementType == "LOST") {
//             if (depositCount > 0) {
//               productsList.add({
//                 'productName': "Five Gallon Deposit(Lost)",
//                 'category': "Five Gallon Deposit(Lost)",
//                 'price': 0.0,
//                 'qty': depositCount.toDouble(),
//                 'agreementType': agreementType,
//                 'plan': "",
//                 'productId': "",
//                 'returnProductId': "",
//                 'imageUrl': "",
//               });
//             }
//             if (facilityCount > 0) {
//               productsList.add({
//                 'productName': "Five Gallon Bottle(Lost)",
//                 'category': "Five Gallon Bottle(Lost)",
//                 'price': 20.0,
//                 'qty': facilityCount.toDouble(),
//                 'agreementType': agreementType,
//                 'plan': "",
//                 'productId': "",
//                 'returnProductId': "",
//                 'imageUrl': "",
//               });
//             }
//           } else if (agreementType == "NEW" || agreementType == "EXTRA") {
//             if (depositCount > 0) {
//               productsList.add({
//                 'productName': "Five Gallon Deposit",
//                 'category': "Five Gallon Deposit",
//                 'price': 20.0,
//                 'qty': depositCount.toDouble(),
//                 'agreementType': agreementType,
//                 'plan': "",
//                 'productId': "",
//                 'returnProductId': "",
//                 'imageUrl': "",
//               });
//             }
//           } else if (agreementType == "RETURN") {
//             print("rfgf");
//             if (depositCount > 0) {
//               productsList.add({
//                 'productName': "Five Gallon Deposit",
//                 'category': "Five Gallon Deposit",
//                 'price': -20.0,
//                 'qty': depositCount.toDouble(),
//                 'agreementType': agreementType,
//                 'plan': "",
//                 'productId': "",
//                 'returnProductId': "",
//                 'imageUrl': "",
//               });
//             }
//           } else {
//             if (depositCount > 0) {
//               productsList.add({
//                 'productName': "Five Gallon Deposit",
//                 'category': "Five Gallon Deposit",
//                 'price': 20.0,
//                 'qty': depositCount.toDouble(),
//                 'agreementType': agreementType,
//                 'plan': "",
//                 'productId': "",
//                 'returnProductId': "",
//                 'imageUrl': "",
//               });
//             }
//           }
//
//           // ---------------- MAIN WATER PRODUCT ----------------
//           // if (mainQty > 0 && agreementType == "LOST") {
//           //   final name = "Five Gallon Bottle(Lost)";
//           //   productsList.add({
//           //     'productName': name,
//           //     'category': name,
//           //     'price': price,
//           //     'qty': totalQty.toDouble(),
//           //     'agreementType': agreementType,
//           //     'plan': "",
//           //     'productId': "",
//           //     'returnProductId': "",
//           //     'imageUrl': "",
//           //   });
//           // }
//
//           // ---------------- FILLED WATER ----------------
//           final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
//           if (filled > 0) {
//             final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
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
//         } else {
//           final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
//           if (filled > 0) {
//             final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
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
//
//         // ---------------- PRODUCTS MAP ----------------
//         productsMap.forEach((key, value) {
//           if (value is Map) {
//             final product = Map<String, dynamic>.from(value);
//             print(
//                 "PRODUCT: ${product['NAME']} QTY: ${product['QUANTITY']} FOC: ${product['FOC']}");
//             final plan = product["PLAN"] ?? "";
//             final category = product["CATEGORY"] ?? "";
//
//             if (category == "Accessories" && plan == "Facility") {
//               return;
//             }
//             final String productStatus =
//             (product["PRODUCT_STATUS"] ?? '').toString();
//             if (productStatus == 'COUPON_PRODUCT') return;
//             productsList.add({
//               'productName': product["NAME"] ?? "",
//               'category': product["CATEGORY"] ?? "",
//               'price': data["AGREEMENT_TYPE"] == "LOST"
//                   ? (product["PLAN"] == "Deposit"
//                   ? 0.0
//                   : (product["PRICE"] ?? 0).toDouble())
//                   : (product["PLAN"] == "Facility"
//                   ? 0.0
//                   : (product["PRICE"] ?? 0).toDouble()),
//               'qty': (product["QUANTITY"] ?? 0).toDouble(),
//               'agreementType': product["AGREEMENT_TYPE"] ?? "",
//               'plan': plan,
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
//
//         // ---------------- COUPON_DATA (adds product rows) ----------------
//         // Each entry in this map becomes a visible product row in the table.
//         if (data["COUPON_DATA"] != null && data["COUPON_DATA"] is Map) {
//           final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
//           couponMap.forEach((key, value) {
//             if (value is Map) {
//               final coupon = Map<String, dynamic>.from(value);
//               productsList.add({
//                 'productName': coupon["NAME"] ?? key,
//                 'category': "CouponBook", // ← FIX: UI will show 0.00 everywhere
//                 'price': (coupon["PRICE"] ?? 0).toDouble(),
//                 'qty': (coupon["QUANTITY"] ?? 0).toDouble(),
//                 'agreementType': "",
//                 'plan': "",
//                 'productId': coupon["COUPON_ID"] ?? "",
//                 'returnProductId': "",
//                 'imageUrl': coupon["IMAGE_URL"] ?? "",
//               });
//             }
//           });
//         }
//
//         // ---------------- COUPON_DETAILS (NO product rows) ----------------
//         // COUPON_DETAILS is an array of redeemed coupon leafs.
//         // We do NOT add product rows for these — the amount is captured
//         // in 'by coupon' below via data["COUPON"] and shown in the
//         // Coupon column on the Water row in the UI.
//         // (No code needed here — just don't process COUPON_DETAILS as rows.)
//
//         if (agreementType == "RETURN" &&
//             (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble() == 0) {
//           continue;
//         }
//         if (productsList.isEmpty &&
//             (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble() == 0 &&
//             (data["CASH"] ?? 0).toDouble() == 0 &&
//             (data["CARD"] ?? 0).toDouble() == 0) {
//           continue;
//         }
//
//         customersByCashReceivedList.add({
//           'customer name': data["CUSTOMER_NAME"] ?? "",
//           'customer phone': data["CUSTOMER_PHONE"] ?? "",
//           'customer id': data["CUSTOMER_ID"] ?? "",
//           'route': data["ROUTE_NUMBER"] ?? "",
//           'by cash': (data["CASH"] ?? 0).toDouble(),
//           'by card': (data["CARD"] ?? 0).toDouble(),
//           // 'by coupon': (data["COUPON"] ?? 0).toDouble(),
//           'by coupon': () {
//             double couponTotal = 0.0;
//             if (data["COUPON_DETAILS"] != null &&
//                 data["COUPON_DETAILS"] is List) {
//               for (var entry in (data["COUPON_DETAILS"] as List)) {
//                 if (entry is Map) {
//                   couponTotal +=
//                       ((entry["total_amount"] ?? 0) as num).toDouble();
//                 }
//               }
//             }
//             return couponTotal;
//           }(),
//           'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
//               (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
//           'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
//               (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
//           'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
//           'time': data["ADDED_BY_DATE"] != null
//               ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
//               : DateTime.now(),
//           'products': productsList,
//         });
//       }
//
//       // ================================================================
//       // SERVICE AGREEMENTS
//       // ================================================================
//       for (var doc in serviceSnapshot.docs) {
//         final data = doc.data();
//
//         final List<dynamic> agreements = data["AGREEMENTS"] != null
//             ? List<dynamic>.from(data["AGREEMENTS"])
//             : [];
//
//         bool isCancelled = agreements.contains("CANCELLED");
//         bool isLost = agreements.contains("LOST");
//
//         final agreementType = data["AGREEMENT_TYPE"] ?? "";
//
//         // ---- LOST + already has a bill entry → merge products into existing ----
//         if (agreementType == "LOST" && isCancelled && isLost) {
//           final customerId = data["CUSTOMER_ID"] ?? "";
//           Map<String, dynamic>? existingCustomer;
//           try {
//             existingCustomer = customersByCashReceivedList.firstWhere(
//                   (item) => item['customer id'] == customerId,
//             );
//           } catch (e) {
//             existingCustomer = null;
//           }
//
//           if (existingCustomer != null) {
//             List<Map<String, dynamic>> existingProducts =
//             existingCustomer['products'];
//
//             if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//               final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//               final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
//               final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
//
//               if (depositCount > 0) {
//                 existingProducts.add({
//                   'productName': "Five Gallon Deposit(Lost)",
//                   'category': "Five Gallon Deposit(Lost)",
//                   'price': 0.0,
//                   'qty': depositCount.toDouble(),
//                   'agreementType': "LOST",
//                   'plan': "",
//                   'productId': "",
//                   'returnProductId': "",
//                   'imageUrl': "",
//                 });
//               }
//
//               final mainQty = totalQty - depositCount;
//               if (mainQty > 0) {
//                 existingProducts.add({
//                   'productName': "Five Gallon Bottle(Lost)",
//                   'category': "Five Gallon Bottle(Lost)",
//                   'price': 0.0,
//                   'qty': mainQty.toDouble(),
//                   'agreementType': "LOST",
//                   'plan': "",
//                   'productId': "",
//                   'returnProductId': "",
//                   'imageUrl': "",
//                 });
//               }
//             }
//
//             final productsMap =
//             (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
//                 ? Map<String, dynamic>.from(data["PRODUCTS"])
//                 : {};
//
//             productsMap.forEach((key, value) {
//               if (value is Map) {
//                 final product = Map<String, dynamic>.from(value);
//                 final plan = product["PLAN"] ?? "";
//                 final productName = product["NAME"] ?? "";
//                 final category = product["CATEGORY"] ?? "";
//
//                 if (category == "Accessories" &&
//                     plan == "Facility" &&
//                     agreementType != "LOST") {
//                   return;
//                 }
//                 existingProducts.add({
//                   'productName': "$productName(Lost)",
//                   'category': product["CATEGORY"] ?? "",
//                   'price': plan == "Deposit"
//                       ? 0.0
//                       : (product["PRICE"] ?? 0).toDouble(),
//                   'qty': (product["QUANTITY"] ?? 0).toDouble(),
//                   'agreementType': "LOST",
//                   'plan': plan,
//                   'productId': product["PRODUCT_ID"] ?? "",
//                   'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                   'imageUrl': product["IMAGE_URL"] ?? "",
//                 });
//               }
//             });
//           }
//
//           continue;
//         }
//
//         // ---- LOST + APPROVED credit customer ----
//         if (agreementType == "LOST" &&
//             data["APPROVED_CREDIT_CUSTOMER"] == "APPROVED") {
//           List<Map<String, dynamic>> productsList = [];
//
//           if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//             final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//             final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
//             if (totalQty > 0) {
//               productsList.add({
//                 'productName': "Five Gallon Bottle(Lost)",
//                 'category': "Five Gallon Bottle(Lost)",
//                 'price': 0.0,
//                 'qty': totalQty.toDouble(),
//                 'agreementType': "LOST",
//                 'plan': "",
//                 'productId': "",
//                 'returnProductId': "",
//                 'imageUrl': "",
//               });
//             }
//           }
//
//           final productsMap =
//           (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
//               ? Map<String, dynamic>.from(data["PRODUCTS"])
//               : {};
//
//           productsMap.forEach((key, value) {
//             if (value is Map) {
//               final product = Map<String, dynamic>.from(value);
//               final productName = product["NAME"] ?? "";
//               final plan = product["PLAN"] ?? "";
//               final category = product["CATEGORY"] ?? "";
//
//               if (category == "Accessories" && plan == "Facility") {
//                 return;
//               }
//               productsList.add({
//                 'productName': "$productName(Lost)",
//                 'category': product["CATEGORY"] ?? "",
//                 'price': (product["PRICE"] ?? 0).toDouble(),
//                 'qty': (product["QUANTITY"] ?? 0).toDouble(),
//                 'agreementType': "LOST",
//                 'plan': product["PLAN"] ?? "",
//                 'productId': product["PRODUCT_ID"] ?? "",
//                 'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                 'imageUrl': product["IMAGE_URL"] ?? "",
//               });
//             }
//           });
//
//           customersByCashReceivedList.add({
//             'customer name': data["CUSTOMER_NAME"] ?? "",
//             'customer phone': data["CUSTOMER_PHONE"] ?? "",
//             'customer id': data["CUSTOMER_ID"] ?? "",
//             'route': data["ROUTE_NUMBER"] ?? "",
//             'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
//             'by card': 0.0,
//             'by coupon': 0.0,
//             'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
//                 (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
//             'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
//                 (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
//             'totalAmount': (data["TOTAL_PRICE"] ?? 0).toDouble(),
//             'time': data["ADDED_BY_DATE"] != null
//                 ? data["ADDED_BY_DATE"].toDate()
//                 : DateTime.now(),
//             'products': productsList,
//           });
//
//           continue;
//         }
//
//         // ---- LOST + NOT approved credit customer ----
//         if (agreementType == "LOST" &&
//             data["APPROVED_CREDIT_CUSTOMER"] != "APPROVED") {
//           final customerId = data["CUSTOMER_ID"] ?? "";
//           bool alreadyExists = customersByCashReceivedList
//               .any((item) => item['customer id'] == customerId);
//
//           if (alreadyExists) {
//             print("Duplicate removed: $customerId");
//             continue;
//           }
//
//           List<Map<String, dynamic>> productsList = [];
//
//           if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//             final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//             final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
//             if (totalQty > 0) {
//               productsList.add({
//                 'productName': "Five Gallon Bottle(Lost)",
//                 'category': "Five Gallon Bottle(Lost)",
//                 'price': 0.0,
//                 'qty': totalQty.toDouble(),
//                 'agreementType': "LOST",
//                 'plan': "",
//                 'productId': "",
//                 'returnProductId': "",
//                 'imageUrl': "",
//               });
//             }
//           }
//
//           final productsMap =
//           (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
//               ? Map<String, dynamic>.from(data["PRODUCTS"])
//               : {};
//
//           productsMap.forEach((key, value) {
//             if (value is Map) {
//               final product = Map<String, dynamic>.from(value);
//               final plan = product["PLAN"] ?? "";
//               final category = product["CATEGORY"] ?? "";
//
//               if (category == "Accessories" && plan == "Facility") {
//                 return;
//               }
//               productsList.add({
//                 'productName': product["NAME"] ?? "",
//                 'category': product["CATEGORY"] ?? "",
//                 'price': 0.0,
//                 'qty': (product["QUANTITY"] ?? 0).toDouble(),
//                 'agreementType': "LOST",
//                 'plan': product["PLAN"] ?? "",
//                 'productId': product["PRODUCT_ID"] ?? "",
//                 'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                 'imageUrl': product["IMAGE_URL"] ?? "",
//               });
//             }
//           });
//
//           customersByCashReceivedList.add({
//             'customer name': data["CUSTOMER_NAME"] ?? "",
//             'customer phone': data["CUSTOMER_PHONE"] ?? "",
//             'customer id': data["CUSTOMER_ID"] ?? "",
//             'route': data["ROUTE_NUMBER"] ?? "",
//             'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
//             'by card': 0.0,
//             'by coupon': 0.0,
//             'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
//                 (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
//             'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
//                 (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
//             'totalAmount': (data["TOTAL_PRICE"] ?? 0).toDouble(),
//             'time': data["ADDED_BY_DATE"] != null
//                 ? data["ADDED_BY_DATE"].toDate()
//                 : DateTime.now(),
//             'products': productsList,
//           });
//
//           continue;
//         }
//
//         // ---- RETURN ----
//         if (agreementType == "RETURN") {
//           final customerId = data["CUSTOMER_ID"] ?? "";
//           bool alreadyExists = customersByCashReceivedList
//               .any((item) => item['customer id'] == customerId);
//           if (alreadyExists) {
//             print("RETURN skipped for duplicate customer: $customerId");
//             continue;
//           }
//           if ((data["TOTAL_PRICE"] ?? 0).toDouble() == 0) {
//             continue;
//           }
//           List<Map<String, dynamic>> productsList = [];
//
//           if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//             final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//             final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
//             if (depositCount > 0) {
//               productsList.add({
//                 'productName': "Five Gallon Deposit",
//                 'category': "Five Gallon Deposit",
//                 'price': -20.0,
//                 'qty': depositCount.toDouble(),
//                 'agreementType': "RETURN",
//                 'plan': "",
//                 'productId': "",
//                 'returnProductId': "",
//                 'imageUrl': "",
//               });
//             }
//           }
//
//           final productsMap =
//           (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
//               ? Map<String, dynamic>.from(data["PRODUCTS"])
//               : {};
//
//           productsMap.forEach((key, value) {
//             if (value is Map) {
//               final product = Map<String, dynamic>.from(value);
//               final plan = product["PLAN"] ?? "";
//               final category = product["CATEGORY"] ?? "";
//
//               if (category == "Accessories" && plan == "Facility") {
//                 return;
//               }
//               productsList.add({
//                 'productName': product["NAME"] ?? "",
//                 'category': product["CATEGORY"] ?? "",
//                 'price': plan == "Deposit"
//                     ? -20.0
//                     : -(product["PRICE"] ?? 0).toDouble(),
//                 'qty': (product["QUANTITY"] ?? 0).toDouble(),
//                 'agreementType': "RETURN",
//                 'plan': plan,
//                 'productId': product["PRODUCT_ID"] ?? "",
//                 'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                 'imageUrl': product["IMAGE_URL"] ?? "",
//               });
//             }
//           });
//
//           final totalPrice = -(data["TOTAL_PRICE"] ?? 0).toDouble();
//
//           customersByCashReceivedList.add({
//             'customer name': data["CUSTOMER_NAME"] ?? "",
//             'customer phone': data["CUSTOMER_PHONE"] ?? "",
//             'customer id': data["CUSTOMER_ID"] ?? "",
//             'route': data["ROUTE_NUMBER"] ?? "",
//             'by cash': totalPrice,
//             'by card': 0.0,
//             'by coupon': 0.0,
//             'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
//                 (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
//             'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
//                 (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
//             'totalAmount': totalPrice,
//             'time': data["ADDED_BY_DATE"] != null
//                 ? data["ADDED_BY_DATE"].toDate()
//                 : DateTime.now(),
//             'products': productsList,
//           });
//
//           continue;
//         }
//
//         // ---- VALID SERVICE FILTER (CANCEL only at this point) ----
//         bool isValidService = agreementType == "CANCEL" ||
//             (agreementType == "LOST" && isCancelled && isLost);
//         if (!isValidService) continue;
//
//         List<Map<String, dynamic>> productsList = [];
//
//         // ---------------- FOC ----------------
//         if (data.containsKey("FOC_BOTTLES")) {
//           final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
//           if (foc > 0) {
//             productsList.add({
//               'productName': "FOC Bottle",
//               'category': "FOC Bottle",
//               'price': 0.0,
//               'qty': foc,
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//
//         // ---------------- FIVE GALLON ----------------
//         if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//           final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//
//           final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
//           final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
//           final facilityCount = (fg["FACILITY"] ?? 0).toInt();
//           final mainQty = totalQty - depositCount;
//
//           if (agreementType == "LOST") {
//             if (depositCount > 0) {
//               productsList.add({
//                 'productName': "Five Gallon Deposit(Lost)",
//                 'category': "Five Gallon Deposit(Lost)",
//                 'price': 0.0,
//                 'qty': depositCount.toDouble(),
//                 'agreementType': agreementType,
//                 'plan': "",
//                 'productId': "",
//                 'returnProductId': "",
//                 'imageUrl': "",
//               });
//             }
//             if (mainQty > 0) {
//               productsList.add({
//                 'productName': "Five Gallon Bottle(Lost)",
//                 'category': "Five Gallon Bottle(Lost)",
//                 'price': 0.0,
//                 'qty': totalQty.toDouble(),
//                 'agreementType': agreementType,
//                 'plan': "",
//                 'productId': "",
//                 'returnProductId': "",
//                 'imageUrl': "",
//               });
//             }
//           }
//
//           if (agreementType == "CANCEL") {
//             if (depositCount > 0) {
//               productsList.add({
//                 'productName': "Five Gallon Deposit(cancel)",
//                 'category': "Five Gallon Deposit(cancel)",
//                 'price': -20.0,
//                 'qty': depositCount.toDouble(),
//                 'agreementType': agreementType,
//                 'plan': "",
//                 'productId': "",
//                 'returnProductId': "",
//                 'imageUrl': "",
//               });
//             }
//             if (facilityCount > 0) {
//               productsList.add({
//                 'productName': "Five Gallon(cancel)",
//                 'category': "Five Gallon(cancel)",
//                 'price': 0.0,
//                 'qty': facilityCount.toDouble(),
//                 'agreementType': agreementType,
//                 'plan': "",
//                 'productId': "",
//                 'returnProductId': "",
//                 'imageUrl': "",
//               });
//             }
//             final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
//             final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
//             if (filled > 0) {
//               productsList.add({
//                 'productName': "Water",
//                 'category': "Water",
//                 'price': price,
//                 'qty': filled,
//                 'agreementType': agreementType,
//                 'plan': "",
//                 'productId': "",
//                 'returnProductId': "",
//                 'imageUrl': "",
//               });
//             }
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
//                 agreementType != "CANCEL") {
//               return;
//             }
//             final displayName = agreementType == "CANCEL"
//                 ? "$productName(cancel)"
//                 : agreementType == "LOST"
//                 ? "$productName(Lost)"
//                 : productName;
//
//             final qty = (product["QUANTITY"] ?? 0).toDouble();
//             if (agreementType == "CANCEL" && qty <= 0) return;
//
//             productsList.add({
//               'productName': displayName,
//               'category': product["CATEGORY"] ?? "",
//               'price': agreementType == "LOST"
//                   ? (plan == "Deposit"
//                   ? 0.0
//                   : (product["PRICE"] ?? 0).toDouble())
//                   : (plan == "Facility"
//                   ? 0.0
//                   : (product["PRICE"] ?? 0).toDouble()),
//               'qty': qty,
//               'agreementType': product["AGREEMENT_TYPE"] ?? "",
//               'plan': plan,
//               'productId': product["PRODUCT_ID"] ?? "",
//               'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//               'imageUrl': product["IMAGE_URL"] ?? "",
//             });
//           }
//         });
//
//         // ================= COUPON HANDLING =================
//         double totalCouponAmount = 0;
//         List<Map<String, dynamic>> couponDetails = [];
//
//         if (data["COUPON_DETAILS"] != null && data["COUPON_DETAILS"] is List) {
//           final List<dynamic> couponList =
//           List<dynamic>.from(data["COUPON_DETAILS"]);
//
//           for (var entry in couponList) {
//             if (entry is! Map) continue;
//
//             final coupon = Map<String, dynamic>.from(entry);
//
//             final String couponName =
//             (coupon["coupon_name"] ?? "").toString().trim();
//
//             final int redeemedCount = (coupon["redeemed_count"] ?? 0) as int;
//
//             final double leafPrice = (coupon["leaf_price"] ?? 0).toDouble();
//
//             final double totalAmount = (coupon["total_amount"] ?? 0).toDouble();
//
//             if (redeemedCount <= 0) continue;
//
//             totalCouponAmount += totalAmount;
//
//             couponDetails.add({
//               "couponName": couponName,
//               "quantity": redeemedCount.toDouble(),
//               "unitPrice": leafPrice,
//               "amount": totalAmount,
//             });
//           }
//         }
//
//         // ================= ATTACH COUPON TO WATER =================
//         for (var product in productsList) {
//           if (product['productName'] == "Water") {
//             product['couponAmount'] = totalCouponAmount;
//             product['couponDetails'] = couponDetails;
//             product['cashAmount'] = (data["CASH"] ?? 0).toDouble();
//             product['cardAmount'] = (data["CARD"] ?? 0).toDouble();
//           }
//         }
//
//         // ================= ADD CUSTOMER =================
//         customersByCashReceivedList.add({
//           'customer name': data["CUSTOMER_NAME"] ?? "",
//           'customer phone': data["CUSTOMER_PHONE"] ?? "",
//           'customer id': data["CUSTOMER_ID"] ?? "",
//           'route': data["ROUTE_NUMBER"] ?? "",
//           'by cash': (data["CASH"] ?? 0).toDouble(),
//           'by card': (data["CARD"] ?? 0).toDouble(),
//           'by coupon': 0.0,
//           // 'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
//           'totalAmount': agreementType == "CANCEL"
//               ? 0.0
//               : (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
//           'time': data["ADDED_BY_DATE"] != null
//               ? data["ADDED_BY_DATE"].toDate()
//               : DateTime.now(),
//           'products': productsList,
//         });
//       }
//
//       notifyListeners();
//     } catch (e, stack) {
//       print("Error fetching customers by cash received: $e");
//       print(stack);
//     }
//   }

  // Future<void> fetchCustomersByCashReceivedForCashier(
  //     String regionId, String routeNumber, BuildContext context) async {
  //   customersByCashReceivedList.clear();
  //
  //   final dateProvider =
  //       Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? cashierId = prefs.getString("userId");
  //
  //   Map<String, String> executiveNames = {};
  //   Map<String, String> executiveIds = {};
  //
  //   try {
  //     final executivesSnapshot = await db
  //         .collection("STAFF_DETAILS")
  //         .where("STAFF_REGION_ID", isEqualTo: regionId)
  //         .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive")
  //         .get();
  //
  //     for (var doc in executivesSnapshot.docs) {
  //       final data = doc.data();
  //       final name = data['STAFF_NAME']?.toString() ?? '';
  //       final sid = data['STAFF_ID']?.toString() ?? '';
  //       final routes = data['STAFF_ROUTE'] ?? [];
  //
  //       if (routes is List) {
  //         for (var r in routes) {
  //           executiveNames[r.toString().trim()] = name;
  //           executiveIds[r.toString().trim()] = sid;
  //         }
  //       }
  //     }
  //   } catch (e) {
  //     print("Error fetching executives for region: $e");
  //   }
  //
  //   final start = dateProvider.startDateForRegionSalesReport;
  //   final end = dateProvider.endDateForRegionSalesReport;
  //
  //   if (start == null || end == null) {
  //     print("Date range not selected");
  //     return;
  //   }
  //   final startOfDay =
  //       "${start.year}-${start.month.toString().padLeft(2, '0')}-${start.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //   final endOfDay =
  //       "${end.year}-${end.month.toString().padLeft(2, '0')}-${end.day.toString().padLeft(2, '0')} 23:59:59";
  //
  //   try {
  //     var billQuery = db
  //         .collection('BILLS')
  //         .where("SETTLED_BY", isEqualTo: cashierId)
  //         // .where("REGION_ID", isEqualTo: regionId)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
  //
  //     if (routeNumber != null && routeNumber.toString().isNotEmpty) {
  //       billQuery = billQuery.where("ROUTE_NUMBER", isEqualTo: routeNumber);
  //     }
  //
  //     final billsSnapshot = await billQuery.get();
  //
  //     var serviceQuery = db
  //         .collection('SERVICE_AGREEMENTS')
  //         .where("SETTLED_BY", isEqualTo: cashierId)
  //         // .where("REGION_ID", isEqualTo: regionId)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
  //
  //     if (routeNumber != null && routeNumber.toString().isNotEmpty) {
  //       serviceQuery =
  //           serviceQuery.where("ROUTE_NUMBER", isEqualTo: routeNumber);
  //     }
  //
  //     final serviceSnapshot = await serviceQuery.get();
  //
  //     customersByCashReceivedList.clear();
  //     for (var doc in billsSnapshot.docs) {
  //       final data = doc.data();
  //       final String route = (data['ROUTE_NUMBER'] ?? 'N/A').toString().trim();
  //       final String originalId = (data['ADDED_BY_ID'] ?? 'Unknown').toString();
  //       final String execId = executiveIds[route] ?? '';
  //       final String sid = execId.isNotEmpty ? execId : originalId;
  //
  //       if (selectedSalesExecutiveId.isNotEmpty && sid != selectedSalesExecutiveId) {
  //         continue;
  //       }
  //       if (data["CREDIT_CUSTOMER"] == "YES") {
  //         continue;
  //       }
  //       final grandTotal = (data["GRAND_TOTAL"] ?? 0).toDouble();
  //       final paymentTypeList = data["PAYMENT_TYPE"] as List<dynamic>? ?? [];
  //       final isCouponOnlySale = grandTotal == 0;
  //
  //       final List<dynamic> agreements = data["AGREEMENTS"] != null
  //           ? List<dynamic>.from(data["AGREEMENTS"])
  //           : [];
  //       bool isCancelled = agreements.contains("CANCELLED");
  //       bool isLost = agreements.contains("LOST");
  //
  //       final agreementType = data["AGREEMENT_TYPE"] ?? "";
  //       final billType = data["BILL_TYPE"] ?? "";
  //
  //       if (agreementType == "CANCEL") continue;
  //       if (agreementType != "NEW" &&
  //           agreementType != "EXTRA" &&
  //           billType != "SALE") {
  //         if ((isCouponOnlySale && agreementType != "RETURN") ||
  //             agreementType == "CANCEL" ||
  //             (isCancelled && isLost)) {
  //           continue;
  //         }
  //       }
  //
  //       final Map<String, dynamic> productsMap =
  //           (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //               ? Map<String, dynamic>.from(data["PRODUCTS"])
  //               : {};
  //
  //       List<Map<String, dynamic>> productsList = [];
  //
  //       // ---------------- FOC ----------------
  //       if (data.containsKey("FOC_BOTTLES")) {
  //         final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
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
  //       // ---------------- M-FOC ----------------
  //       if (data.containsKey("M_FOC_BOTTLES")) {
  //         final mfoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
  //         if (mfoc > 0) {
  //           productsList.add({
  //             'productName': "M-FOC Bottle",
  //             'category': "M-FOC Bottle",
  //             'price': 0.0,
  //             'qty': mfoc,
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       }
  //
  //       // ---------------- FIVE GALLON BOTTLE ----------------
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
  //           if (facilityCount > 0) {
  //             productsList.add({
  //               'productName': "Five Gallon Bottle(Lost)",
  //               'category': "Five Gallon Bottle(Lost)",
  //               'price': 20.0,
  //               'qty': facilityCount.toDouble(),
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
  //           print("rfgf");
  //           if (depositCount > 0) {
  //             productsList.add({
  //               'productName': "Five Gallon Deposit",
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
  //         // if (mainQty > 0 && agreementType == "LOST") {
  //         //   final name = "Five Gallon Bottle(Lost)";
  //         //   productsList.add({
  //         //     'productName': name,
  //         //     'category': name,
  //         //     'price': price,
  //         //     'qty': totalQty.toDouble(),
  //         //     'agreementType': agreementType,
  //         //     'plan': "",
  //         //     'productId': "",
  //         //     'returnProductId': "",
  //         //     'imageUrl': "",
  //         //   });
  //         // }
  //
  //         // ---------------- FILLED WATER ----------------
  //         final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
  //         if (filled > 0) {
  //           final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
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
  //         if (filled > 0) {
  //           final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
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
  //       // ---------------- PRODUCTS MAP ----------------
  //       productsMap.forEach((key, value) {
  //         if (value is Map) {
  //           final product = Map<String, dynamic>.from(value);
  //           print(
  //               "PRODUCT: ${product['NAME']} QTY: ${product['QUANTITY']} FOC: ${product['FOC']}");
  //           final plan = product["PLAN"] ?? "";
  //           final category = product["CATEGORY"] ?? "";
  //
  //           if (category == "Accessories" && plan == "Facility") {
  //             return;
  //           }
  //           final String productStatus =
  //               (product["PRODUCT_STATUS"] ?? '').toString();
  //           if (productStatus == 'COUPON_PRODUCT') return;
  //           productsList.add({
  //             'productName': product["NAME"] ?? "",
  //             'category': product["CATEGORY"] ?? "",
  //             'price': data["AGREEMENT_TYPE"] == "LOST"
  //                 ? (product["PLAN"] == "Deposit"
  //                     ? 0.0
  //                     : (product["PRICE"] ?? 0).toDouble())
  //                 : (product["PLAN"] == "Facility"
  //                     ? 0.0
  //                     : (product["PRICE"] ?? 0).toDouble()),
  //             'qty': (product["QUANTITY"] ?? 0).toDouble(),
  //             'agreementType': product["AGREEMENT_TYPE"] ?? "",
  //             'plan': plan,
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
  //
  //       // ---------------- COUPON_DATA (adds product rows) ----------------
  //       // Each entry in this map becomes a visible product row in the table.
  //       if (data["COUPON_DATA"] != null && data["COUPON_DATA"] is Map) {
  //         final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
  //         couponMap.forEach((key, value) {
  //           if (value is Map) {
  //             final coupon = Map<String, dynamic>.from(value);
  //             productsList.add({
  //               'productName': coupon["NAME"] ?? key,
  //               'category': "CouponBook", // ← FIX: UI will show 0.00 everywhere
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
  //       // ---------------- COUPON_DETAILS (NO product rows) ----------------
  //       // COUPON_DETAILS is an array of redeemed coupon leafs.
  //       // We do NOT add product rows for these — the amount is captured
  //       // in 'by coupon' below via data["COUPON"] and shown in the
  //       // Coupon column on the Water row in the UI.
  //       // (No code needed here — just don't process COUPON_DETAILS as rows.)
  //
  //       if (agreementType == "RETURN" &&
  //           (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble() == 0) {
  //         continue;
  //       }
  //       if (productsList.isEmpty &&
  //           (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble() == 0 &&
  //           (data["CASH"] ?? 0).toDouble() == 0 &&
  //           (data["CARD"] ?? 0).toDouble() == 0) {
  //         continue;
  //       }
  //
  //       customersByCashReceivedList.add({
  //         'customer name': data["CUSTOMER_NAME"] ?? "",
  //         'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //         'customer id': data["CUSTOMER_ID"] ?? "",
  //         'route': data["ROUTE_NUMBER"] ?? "",
  //         'by cash': (data["CASH"] ?? 0).toDouble(),
  //         'by card': (data["CARD"] ?? 0).toDouble(),
  //         // 'by coupon': (data["COUPON"] ?? 0).toDouble(),
  //         'by coupon': () {
  //           double couponTotal = 0.0;
  //           if (data["COUPON_DETAILS"] != null &&
  //               data["COUPON_DETAILS"] is List) {
  //             for (var entry in (data["COUPON_DETAILS"] as List)) {
  //               if (entry is Map) {
  //                 couponTotal +=
  //                     ((entry["total_amount"] ?? 0) as num).toDouble();
  //               }
  //             }
  //           }
  //           return couponTotal;
  //         }(),
  //         'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
  //             (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //         'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
  //             (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //         'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
  //         // 'time': data["ADDED_BY_DATE"] != null
  //         //     ? data["ADDED_BY_DATE"].toDate()
  //         //     : DateTime.now(),
  //         'time': data["ADDED_BY_DATE"] != null
  //             ? (data["ADDED_BY_DATE"] is Timestamp
  //                 ? data["ADDED_BY_DATE"].toDate()
  //                 : DateTime.parse(data["ADDED_BY_DATE"]))
  //             : DateTime.now(),
  //         'products': productsList,
  //       });
  //     }
  //
  //     // ================================================================
  //     // SERVICE AGREEMENTS
  //     // ================================================================
  //     for (var doc in serviceSnapshot.docs) {
  //       final data = doc.data();
  //       final String route = (data['ROUTE_NUMBER'] ?? 'N/A').toString().trim();
  //       final String originalId = (data['ADDED_BY_ID'] ?? 'Unknown').toString();
  //       final String execId = executiveIds[route] ?? '';
  //       final String sid = execId.isNotEmpty ? execId : originalId;
  //
  //       if (selectedSalesExecutiveId.isNotEmpty && sid != selectedSalesExecutiveId) {
  //         continue;
  //       }
  //
  //       final List<dynamic> agreements = data["AGREEMENTS"] != null
  //           ? List<dynamic>.from(data["AGREEMENTS"])
  //           : [];
  //
  //       bool isCancelled = agreements.contains("CANCELLED");
  //       bool isLost = agreements.contains("LOST");
  //
  //       final agreementType = data["AGREEMENT_TYPE"] ?? "";
  //
  //       // ---- LOST + already has a bill entry → merge products into existing ----
  //       if (agreementType == "LOST" && isCancelled && isLost) {
  //         final customerId = data["CUSTOMER_ID"] ?? "";
  //         Map<String, dynamic>? existingCustomer;
  //         try {
  //           existingCustomer = customersByCashReceivedList.firstWhere(
  //             (item) => item['customer id'] == customerId,
  //           );
  //         } catch (e) {
  //           existingCustomer = null;
  //         }
  //
  //         if (existingCustomer != null) {
  //           List<Map<String, dynamic>> existingProducts =
  //               existingCustomer['products'];
  //
  //           if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //             final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //             final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
  //             final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
  //
  //             if (depositCount > 0) {
  //               existingProducts.add({
  //                 'productName': "Five Gallon Deposit(Lost)",
  //                 'category': "Five Gallon Deposit(Lost)",
  //                 'price': 0.0,
  //                 'qty': depositCount.toDouble(),
  //                 'agreementType': "LOST",
  //                 'plan': "",
  //                 'productId': "",
  //                 'returnProductId': "",
  //                 'imageUrl': "",
  //               });
  //             }
  //
  //             final mainQty = totalQty - depositCount;
  //             if (mainQty > 0) {
  //               existingProducts.add({
  //                 'productName': "Five Gallon Bottle(Lost)",
  //                 'category': "Five Gallon Bottle(Lost)",
  //                 'price': 0.0,
  //                 'qty': mainQty.toDouble(),
  //                 'agreementType': "LOST",
  //                 'plan': "",
  //                 'productId': "",
  //                 'returnProductId': "",
  //                 'imageUrl': "",
  //               });
  //             }
  //           }
  //
  //           final productsMap =
  //               (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //                   ? Map<String, dynamic>.from(data["PRODUCTS"])
  //                   : {};
  //
  //           productsMap.forEach((key, value) {
  //             if (value is Map) {
  //               final product = Map<String, dynamic>.from(value);
  //               final plan = product["PLAN"] ?? "";
  //               final productName = product["NAME"] ?? "";
  //               final category = product["CATEGORY"] ?? "";
  //
  //               if (category == "Accessories" &&
  //                   plan == "Facility" &&
  //                   agreementType != "LOST") {
  //                 return;
  //               }
  //               existingProducts.add({
  //                 'productName': "$productName(Lost)",
  //                 'category': product["CATEGORY"] ?? "",
  //                 'price': plan == "Deposit"
  //                     ? 0.0
  //                     : (product["PRICE"] ?? 0).toDouble(),
  //                 'qty': (product["QUANTITY"] ?? 0).toDouble(),
  //                 'agreementType': "LOST",
  //                 'plan': plan,
  //                 'productId': product["PRODUCT_ID"] ?? "",
  //                 'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //                 'imageUrl': product["IMAGE_URL"] ?? "",
  //               });
  //             }
  //           });
  //         }
  //
  //         continue;
  //       }
  //
  //       // ---- LOST + APPROVED credit customer ----
  //       if (agreementType == "LOST" &&
  //           data["APPROVED_CREDIT_CUSTOMER"] == "APPROVED") {
  //         List<Map<String, dynamic>> productsList = [];
  //
  //         if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //           final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //           final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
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
  //             (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //                 ? Map<String, dynamic>.from(data["PRODUCTS"])
  //                 : {};
  //
  //         productsMap.forEach((key, value) {
  //           if (value is Map) {
  //             final product = Map<String, dynamic>.from(value);
  //             final productName = product["NAME"] ?? "";
  //             final plan = product["PLAN"] ?? "";
  //             final category = product["CATEGORY"] ?? "";
  //
  //             if (category == "Accessories" && plan == "Facility") {
  //               return;
  //             }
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
  //         customersByCashReceivedList.add({
  //           'customer name': data["CUSTOMER_NAME"] ?? "",
  //           'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //           'customer id': data["CUSTOMER_ID"] ?? "",
  //           'route': data["ROUTE_NUMBER"] ?? "",
  //           'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
  //           'by card': 0.0,
  //           'by coupon': 0.0,
  //           'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
  //               (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //           'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
  //               (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //           'totalAmount': (data["TOTAL_PRICE"] ?? 0).toDouble(),
  //           'time': data["ADDED_BY_DATE"] != null
  //               ? data["ADDED_BY_DATE"].toDate()
  //               : DateTime.now(),
  //           'products': productsList,
  //         });
  //
  //         continue;
  //       }
  //
  //       // ---- LOST + NOT approved credit customer ----
  //       if (agreementType == "LOST" &&
  //           data["APPROVED_CREDIT_CUSTOMER"] != "APPROVED") {
  //         final customerId = data["CUSTOMER_ID"] ?? "";
  //         bool alreadyExists = customersByCashReceivedList
  //             .any((item) => item['customer id'] == customerId);
  //
  //         if (alreadyExists) {
  //           print("Duplicate removed: $customerId");
  //           continue;
  //         }
  //
  //         List<Map<String, dynamic>> productsList = [];
  //
  //         if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //           final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //           final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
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
  //             (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //                 ? Map<String, dynamic>.from(data["PRODUCTS"])
  //                 : {};
  //
  //         productsMap.forEach((key, value) {
  //           if (value is Map) {
  //             final product = Map<String, dynamic>.from(value);
  //             final plan = product["PLAN"] ?? "";
  //             final category = product["CATEGORY"] ?? "";
  //
  //             if (category == "Accessories" && plan == "Facility") {
  //               return;
  //             }
  //             productsList.add({
  //               'productName': product["NAME"] ?? "",
  //               'category': product["CATEGORY"] ?? "",
  //               'price': 0.0,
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
  //         customersByCashReceivedList.add({
  //           'customer name': data["CUSTOMER_NAME"] ?? "",
  //           'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //           'customer id': data["CUSTOMER_ID"] ?? "",
  //           'route': data["ROUTE_NUMBER"] ?? "",
  //           'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
  //           'by card': 0.0,
  //           'by coupon': 0.0,
  //           'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
  //               (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //           'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
  //               (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //           'totalAmount': (data["TOTAL_PRICE"] ?? 0).toDouble(),
  //           'time': data["ADDED_BY_DATE"] != null
  //               ? data["ADDED_BY_DATE"].toDate()
  //               : DateTime.now(),
  //           'products': productsList,
  //         });
  //
  //         continue;
  //       }
  //
  //       // ---- RETURN ----
  //       if (agreementType == "RETURN") {
  //         final customerId = data["CUSTOMER_ID"] ?? "";
  //         bool alreadyExists = customersByCashReceivedList
  //             .any((item) => item['customer id'] == customerId);
  //         if (alreadyExists) {
  //           print("RETURN skipped for duplicate customer: $customerId");
  //           continue;
  //         }
  //         if ((data["TOTAL_PRICE"] ?? 0).toDouble() == 0) {
  //           continue;
  //         }
  //         List<Map<String, dynamic>> productsList = [];
  //
  //         if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //           final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //           final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
  //           if (depositCount > 0) {
  //             productsList.add({
  //               'productName': "Five Gallon Deposit",
  //               'category': "Five Gallon Deposit",
  //               'price': -20.0,
  //               'qty': depositCount.toDouble(),
  //               'agreementType': "RETURN",
  //               'plan': "",
  //               'productId': "",
  //               'returnProductId': "",
  //               'imageUrl': "",
  //             });
  //           }
  //         }
  //
  //         final productsMap =
  //             (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //                 ? Map<String, dynamic>.from(data["PRODUCTS"])
  //                 : {};
  //
  //         productsMap.forEach((key, value) {
  //           if (value is Map) {
  //             final product = Map<String, dynamic>.from(value);
  //             final plan = product["PLAN"] ?? "";
  //             final category = product["CATEGORY"] ?? "";
  //
  //             if (category == "Accessories" && plan == "Facility") {
  //               return;
  //             }
  //             productsList.add({
  //               'productName': product["NAME"] ?? "",
  //               'category': product["CATEGORY"] ?? "",
  //               'price': plan == "Deposit"
  //                   ? -20.0
  //                   : -(product["PRICE"] ?? 0).toDouble(),
  //               'qty': (product["QUANTITY"] ?? 0).toDouble(),
  //               'agreementType': "RETURN",
  //               'plan': plan,
  //               'productId': product["PRODUCT_ID"] ?? "",
  //               'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //               'imageUrl': product["IMAGE_URL"] ?? "",
  //             });
  //           }
  //         });
  //
  //         final totalPrice = -(data["TOTAL_PRICE"] ?? 0).toDouble();
  //
  //         customersByCashReceivedList.add({
  //           'customer name': data["CUSTOMER_NAME"] ?? "",
  //           'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //           'customer id': data["CUSTOMER_ID"] ?? "",
  //           'route': data["ROUTE_NUMBER"] ?? "",
  //           'by cash': totalPrice,
  //           'by card': 0.0,
  //           'by coupon': 0.0,
  //           'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
  //               (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //           'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
  //               (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //           'totalAmount': totalPrice,
  //           'time': data["ADDED_BY_DATE"] != null
  //               ? data["ADDED_BY_DATE"].toDate()
  //               : DateTime.now(),
  //           'products': productsList,
  //         });
  //
  //         continue;
  //       }
  //
  //       // ---- VALID SERVICE FILTER (CANCEL only at this point) ----
  //       bool isValidService = agreementType == "CANCEL" ||
  //           (agreementType == "LOST" && isCancelled && isLost);
  //       if (!isValidService) continue;
  //
  //       List<Map<String, dynamic>> productsList = [];
  //
  //       // ---------------- FOC ----------------
  //       if (data.containsKey("FOC_BOTTLES")) {
  //         final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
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
  //         if (agreementType == "CANCEL") {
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
  //           if (facilityCount > 0) {
  //             productsList.add({
  //               'productName': "Five Gallon(cancel)",
  //               'category': "Five Gallon(cancel)",
  //               'price': 0.0,
  //               'qty': facilityCount.toDouble(),
  //               'agreementType': agreementType,
  //               'plan': "",
  //               'productId': "",
  //               'returnProductId': "",
  //               'imageUrl': "",
  //             });
  //           }
  //           final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
  //           final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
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
  //       final productsMap =
  //           (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //               ? Map<String, dynamic>.from(data["PRODUCTS"])
  //               : {};
  //
  //       productsMap.forEach((key, value) {
  //         if (value is Map) {
  //           final product = Map<String, dynamic>.from(value);
  //           final plan = product["PLAN"] ?? "";
  //           final productName = product["NAME"] ?? "";
  //           final category = product["CATEGORY"] ?? "";
  //
  //           if (category == "Accessories" &&
  //               plan == "Facility" &&
  //               agreementType != "CANCEL") {
  //             return;
  //           }
  //           final displayName = agreementType == "CANCEL"
  //               ? "$productName(cancel)"
  //               : agreementType == "LOST"
  //                   ? "$productName(Lost)"
  //                   : productName;
  //
  //           final qty = (product["QUANTITY"] ?? 0).toDouble();
  //           if (agreementType == "CANCEL" && qty <= 0) return;
  //
  //           productsList.add({
  //             'productName': displayName,
  //             'category': product["CATEGORY"] ?? "",
  //             'price': agreementType == "LOST"
  //                 ? (plan == "Deposit"
  //                     ? 0.0
  //                     : (product["PRICE"] ?? 0).toDouble())
  //                 : (plan == "Facility"
  //                     ? 0.0
  //                     : (product["PRICE"] ?? 0).toDouble()),
  //             'qty': qty,
  //             'agreementType': product["AGREEMENT_TYPE"] ?? "",
  //             'plan': plan,
  //             'productId': product["PRODUCT_ID"] ?? "",
  //             'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //             'imageUrl': product["IMAGE_URL"] ?? "",
  //           });
  //         }
  //       });
  //
  //       // ================= COUPON HANDLING =================
  //       double totalCouponAmount = 0;
  //       List<Map<String, dynamic>> couponDetails = [];
  //
  //       if (data["COUPON_DETAILS"] != null && data["COUPON_DETAILS"] is List) {
  //         final List<dynamic> couponList =
  //             List<dynamic>.from(data["COUPON_DETAILS"]);
  //
  //         for (var entry in couponList) {
  //           if (entry is! Map) continue;
  //
  //           final coupon = Map<String, dynamic>.from(entry);
  //
  //           final String couponName =
  //               (coupon["coupon_name"] ?? "").toString().trim();
  //
  //           final int redeemedCount = (coupon["redeemed_count"] ?? 0) as int;
  //
  //           final double leafPrice = (coupon["leaf_price"] ?? 0).toDouble();
  //
  //           final double totalAmount = (coupon["total_amount"] ?? 0).toDouble();
  //
  //           if (redeemedCount <= 0) continue;
  //
  //           totalCouponAmount += totalAmount;
  //
  //           couponDetails.add({
  //             "couponName": couponName,
  //             "quantity": redeemedCount.toDouble(),
  //             "unitPrice": leafPrice,
  //             "amount": totalAmount,
  //           });
  //         }
  //       }
  //
  //       // ================= ATTACH COUPON TO WATER =================
  //       for (var product in productsList) {
  //         if (product['productName'] == "Water") {
  //           product['couponAmount'] = totalCouponAmount;
  //           product['couponDetails'] = couponDetails;
  //           product['cashAmount'] = (data["CASH"] ?? 0).toDouble();
  //           product['cardAmount'] = (data["CARD"] ?? 0).toDouble();
  //         }
  //       }
  //
  //       // ================= ADD CUSTOMER =================
  //       customersByCashReceivedList.add({
  //         'customer name': data["CUSTOMER_NAME"] ?? "",
  //         'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //         'customer id': data["CUSTOMER_ID"] ?? "",
  //         'route': data["ROUTE_NUMBER"] ?? "",
  //         'by cash': (data["CASH"] ?? 0).toDouble(),
  //         'by card': (data["CARD"] ?? 0).toDouble(),
  //         'by coupon': 0.0,
  //         // 'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
  //         'totalAmount': agreementType == "CANCEL"
  //             ? 0.0
  //             : (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
  //         'time': data["ADDED_BY_DATE"] != null
  //             ? data["ADDED_BY_DATE"].toDate()
  //             : DateTime.now(),
  //         'products': productsList,
  //       });
  //     }
  //     notifyListeners();
  //   } catch (e, stack) {
  //     print("Error fetchCustomersByCashReceivedForHC: $e");
  //     print(stack);
  //   }
  // }

  /// backend function
  Future<void> fetchCustomersByCashReceivedForHC(
      String regionId, BuildContext context,
      {String? routeNumber}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomersByCashReceivedForHC',
    );
    print(
        "🔥 [HC Telemetry] fetchCustomersByCashReceivedForHC started (regionId=$regionId)");

    final dateProvider =
        Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);

    DateTime firstDate = DateTime(dateProvider.selectedDate.year,
        dateProvider.selectedDate.month, dateProvider.selectedDate.day);

    DateTime endDate = DateTime(
        dateProvider.selectedDate.year,
        dateProvider.selectedDate.month,
        dateProvider.selectedDate.day,
        23,
        59,
        59,
        999);

    final startOfDay = firstDate.toIso8601String();
    final endOfDay = endDate.toIso8601String();

    try {
      customersByCashReceivedList.clear();

      // Build URI with query parameters
      // NOTE: Replace `baseUrl` with your actual API server URL variable
      final uri =
          Uri.parse("$backendUrl/api/customers-by-cash-received-head-cashier")
              .replace(
        queryParameters: {
          'regionId': regionId,
          if (routeNumber != null && routeNumber.isNotEmpty)
            'routeNumber': routeNumber,
          'startDate': startOfDay,
          'endDate': endOfDay,
        },
      );

      final response = await http.get(uri, headers: {
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        if (responseData['success'] == true && responseData['data'] != null) {
          final List<dynamic> dataList = responseData['data'];

          customersByCashReceivedList = dataList.map((item) {
            final mapItem = Map<String, dynamic>.from(item);
            // Parse time from String to DateTime
            if (mapItem['time'] != null) {
              mapItem['time'] = DateTime.tryParse(mapItem['time'].toString()) ??
                  DateTime.now();
            } else {
              mapItem['time'] = DateTime.now();
            }

            // Cast products list
            if (mapItem['products'] != null) {
              mapItem['products'] = List<Map<String, dynamic>>.from(
                  (mapItem['products'] as List)
                      .map((p) => Map<String, dynamic>.from(p)));
            } else {
              mapItem['products'] = <Map<String, dynamic>>[];
            }
            return mapItem;
          }).toList();

          print(
              "✅ [HC Telemetry] fetchCustomersByCashReceivedForHC completed: ${customersByCashReceivedList.length} records");
        } else {
          throw Exception(responseData['message'] ?? "Unknown server error");
        }
      } else {
        throw Exception(
            "Failed to fetch data: Server returned status code ${response.statusCode}");
      }
    } catch (error, stackTrace) {
      session.trackError(error.toString(), stackTrace);
      print(
          "❌ [HC Telemetry] Error in fetchCustomersByCashReceivedForHC: $error");
    } finally {
      notifyListeners();
      session.end();
    }
  }

  /// backend function

  Future<void> fetchCustomersByCashReceivedForCashier(
    String regionId,
    String routeNumber,
    BuildContext context,
  ) async {
    customersByCashReceivedList.clear();

    final dateProvider =
        Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? cashierId = prefs.getString("userId");

    final start = dateProvider.startDateForRegionSalesReport;
    final end = dateProvider.endDateForRegionSalesReport;

    if (start == null || end == null) {
      debugPrint("Date range not selected");
      return;
    }
    if (cashierId == null || cashierId.isEmpty) {
      debugPrint("Missing cashierId (userId) in SharedPreferences");
      return;
    }

    String fmtDate(DateTime d) =>
        "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";

    final uri = Uri.parse("$backendUrl/api/customers-by-cash-received-cashier")
        .replace(queryParameters: {
      "regionId": regionId,
      if (routeNumber.isNotEmpty) "routeNumber": routeNumber,
      "cashierId": cashierId,
      "startDate": fmtDate(start),
      "endDate": fmtDate(end),
      if (selectedSalesExecutiveId.isNotEmpty)
        "selectedSalesExecutiveId": selectedSalesExecutiveId,
    });

    debugPrint("GET $uri");

    try {
      final response = await http.get(uri).timeout(const Duration(seconds: 30));

      debugPrint(
          "customers-by-cash-received-cashier response: ${response.statusCode}");

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;

        if (decoded["success"] == true) {
          final List<dynamic> rawList = decoded["data"] as List<dynamic>? ?? [];

          customersByCashReceivedList.clear();
          for (final item in rawList) {
            final map = Map<String, dynamic>.from(item as Map);

            // 'time' comes back as an ISO date string from JSON - convert back
            // to DateTime so the rest of the UI code doesn't need to change.
            if (map['time'] != null && map['time'] is String) {
              map['time'] = DateTime.tryParse(map['time']) ?? DateTime.now();
            }

            // Ensure 'products' entries are typed as expected downstream.
            if (map['products'] is List) {
              map['products'] = (map['products'] as List)
                  .map((p) => Map<String, dynamic>.from(p as Map))
                  .toList();
            }

            customersByCashReceivedList.add(map);
          }

          notifyListeners();
        } else {
          debugPrint(
              "API returned success=false: ${decoded["message"] ?? "unknown error"}");
        }
      } else {
        debugPrint("Failed request: ${response.statusCode} - ${response.body}");
      }
    } on http.ClientException catch (e) {
      debugPrint("Network error fetching customersByCashReceived: $e");
    } on FormatException catch (e) {
      debugPrint("JSON parsing error fetching customersByCashReceived: $e");
    } catch (e, stack) {
      debugPrint("Error fetchCustomersByCashReceivedForCashier: $e");
      debugPrint("$stack");
    }
  }

  ///select date for coupon details
  final FirebaseFirestore db = FirebaseFirestore.instance;
  bool isLoadingSettlements = false;
  TextEditingController searchController = TextEditingController();
  TextEditingController recivedAmountController = TextEditingController();
  String selectedDate = '';
  double pendingAmount = 0.0;
  String selectedSalesmanId = '';
  String selectedStaffJobRole = '';
  double selectedSalesmanCredit = 0.0; // Define the missing variable
  void selectDate(String date) {
    selectedDate = date;
    notifyListeners();
  }

  final Map<int, bool> _visibilityStates = {};

  void toggleVisibility(int index) {
    if (_visibilityStates.containsKey(index)) {
      _visibilityStates[index] = !_visibilityStates[index]!;
    } else {
      _visibilityStates[index] = true;
    }
    notifyListeners();
  }

  bool isVisible(int index) {
    return _visibilityStates[index] ?? false;
  }

  /// allocated coupon selection
  final List<String> _selectedCoupons = [];

  List<String> get selectedCoupons => _selectedCoupons;

  void toggleCouponSelection(String couponCode) {
    if (_selectedCoupons.contains(couponCode)) {
      _selectedCoupons.remove(couponCode); // Deselect coupon
    } else {
      _selectedCoupons.add(couponCode); // Select coupon
    }
    notifyListeners(); // Notify listeners to update UI
  }

  // Clear selected coupons
  void clearSelection() {
    _selectedCoupons.clear();
    notifyListeners();
  }

  String selectedsettlementdate = '';

  void selectSettlementDate(String date) {
    selectedsettlementdate = date;
    notifyListeners();
  }

  // bool isCashier = false;
  //
  // void toggleCashier(bool value) {
  //   isCashier = value;
  //   notifyListeners();
  // }

  final Map<int, bool> isCashier = {};

  void toggleCashier(int index) {
    if (isCashier.containsKey(index)) {
      isCashier[index] = !isCashier[index]!;
    } else {
      isCashier[index] = true;
    }
    notifyListeners();
  }

  bool isVisiblecashier(int index) {
    return isCashier[index] ?? false;
  }

  List<Map<String, dynamic>> _tabs = [
    {"title": "Route 115 - A", "page": ''},
    {"title": "Route 116 - B", "page": ""},
    {"title": "Route 116 - C", "page": ""},
    {"title": "Route 116 - C", "page": ""},
    {"title": "Route 116 - C", "page": ""},
    {"title": "Route 116 - C", "page": ""},
    {"title": "Route 116 - C", "page": ""},
    {"title": "Route 116 - C", "page": ""},
    {"title": "Route 116 - C", "page": ""},
    {"title": "Route 116 - C", "page": ""},
    {"title": "Route 116 - C", "page": ""},
    {"title": "Route 116 - C", "page": ""},
    {"title": "Route 116 - C", "page": ""},
    {"title": "Route 116 - C", "page": ""},
    {"title": "Route 116 - C", "page": ""},
    {"title": "Route 116 - C", "page": ""},
  ];

  List<Map<String, dynamic>> get tabs => _tabs;

  void addTab(String title, Widget page) {
    _tabs.add({"title": title, "page": page});
    notifyListeners();
  }

  void closeTab(int index) {
    _tabs.removeAt(index);
    notifyListeners();
  }

  List<Map<String, String>> _items = [
    {"route": "Route No :105 A", "salesman": "Sainul Abid, Muhammed Naushad"},
    {"route": "Route No :106 B", "salesman": "John Doe, Jane Smith"},
    {"route": "Route No :107 C", "salesman": "Alice, Bob"},
    {"route": "Route No :108 D", "salesman": "Sainul Abid, Muhammed Naushad"},
    {"route": "Route No :109 F", "salesman": "John Doe, Jane Smith"},
  ];

  List<Map<String, String>> get items => _items;

  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners(); // Notify listeners to rebuild the UI
  }

  List<SearchSalesmanDetailsModel> searchedSalesMansList = [];
  setSalesmanSelection() {
    searchedSalesMansList.first.isSelected = true;
    notifyListeners();
  }

  // setSalesmanSelectionItemWise(String itemId) {
  //   for (var element in searchedSalesMansList) {
  //     element.isSelected = false;
  //     if (element.staffId == itemId) {
  //       element.isSelected = true;
  //     }
  //   }
  //   notifyListeners();
  // }

  void setSalesmanSelectionItemWiseSr(String staffId) {
    isRouteReportSelected = false;
    for (int i = 0; i < searchedSalesMansList.length; i++) {
      searchedSalesMansList[i].isSelected =
          searchedSalesMansList[i].staffId == staffId;
    }
    notifyListeners();
  }

  void setRouteWiseSelected() {
    if (searchedSalesMansList.length == 0) {
      return;
    }
    isRouteReportSelected = true;
    for (int i = 0; i < searchedSalesMansList.length; i++) {
      searchedSalesMansList[i].isSelected = false;
    }
    notifyListeners();
  }

  checkSalesmanExistOrNotInRoute(
    String regionId,
    String route,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkSalesmanExistOrNotInRoute',
      customTag: route,
    );
    try {
      print("region id " + regionId);
      print("route  " + route);
      searchedSalesMansList.clear();
      session.trackQuery('STAFF_DETAILS', 'regionId: $regionId, route: $route');
      final querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where("STAFF_REGION_ID", isEqualTo: regionId)
          .where("STAFF_JOB_ROLE", whereIn: ["Salesman", "Driver"])
          .where("STAFF_ROUTE_LOWERCASE", arrayContains: route)
          .get();
      if (querySnapshot.docs.isNotEmpty) {
        searchedSalesMansList.clear();
        for (var element in querySnapshot.docs) {
          Map<dynamic, dynamic> map = element.data();
          List<String> routes = [];
          if (map["STAFF_ROUTE"] is List) {
            routes = List<String>.from(map["STAFF_ROUTE"]);
          } else if (map["STAFF_ROUTE"] != null) {
            routes = [map["STAFF_ROUTE"].toString()];
          }
          List<String> routeIds = [];
          if (map["STAFF_ROUTE_ID"] is List) {
            routeIds = List<String>.from(map["STAFF_ROUTE_ID"]);
          } else if (map["STAFF_ROUTE_ID"] != null) {
            routeIds = [map["STAFF_ROUTE_ID"].toString()];
          }
          searchedSalesMansList.add(SearchSalesmanDetailsModel(
            element.id,
            map["STAFF_ID"] ?? "",
            (map["FIRST_NAME"] != null &&
                    map["FIRST_NAME"].toString().trim().isNotEmpty)
                ? map["FIRST_NAME"].toString().trim()
                : (map["STAFF_NAME"] ?? ""),
            map["STAFF_PHONE_NUMBER"] ?? "",
            routes,
            routeIds,
            map["STAFF_REGION"] ?? "",
            map["STAFF_REGION_ID"] ?? "",
            false,
            map["CREDIT_LIMIT"] ?? 0,
            map["STAFF_JOB_ROLE"] ?? "",
          ));
        }
        print("searchedSalesMansList length: ${searchedSalesMansList.length}");

        notifyListeners();
      }
    } catch (e, stackTrace) {
      session.trackError(e.toString(), stackTrace);
    } finally {
      session.end();
    }
  }

  TextEditingController searchRouteOrSeCt = TextEditingController();
  List<SearchRouteAndSEModel> salesExecutiveAndRouteList = [];
  clearHomeSearchCt() {
    // searchRouteOrSeCt.clear();
    // isSearchFocused = false;
    salesExecutiveAndRouteList.clear();
    searchedSalesMansList.clear();
    // selectedSearchFilter = '';
    _isExpanded = false;
    notifyListeners();
  }

  String searchStaffId = "";
  String searchStaffPhone = "";
  String searchStaffName = "";
  String searchStaffType = "";
  List<dynamic> searchStaffRoute = [];
  double searchStaffCreditLimit = 0;

  setSearchStaffDetailsForHeadCashier(String staffName, String staffType,
      List<dynamic> route, double creditLimit) {
    print("🔥 HC Route: $route");
    if (staffType == "Executive") {
      searchStaffType = "Sales Executive";
    } else if (staffType == "Driver") {
      searchStaffType = "Driver";
    } else {
      searchStaffType = "Salesman";
    }
    searchStaffName = staffName;
    searchStaffRoute = route;
    searchStaffCreditLimit = creditLimit;
    notifyListeners();
  }

  setSearchStaffDetails(
      String staffJobRole,
      String staffName,
      String staffId,
      String staffPhone,
      String staffType,
      List<dynamic> route,
      double creditLimit) {
    print("🔥 Selected Staff Route: $route");
    searchStaffType = staffJobRole;
    searchStaffId = staffId;
    searchStaffName = staffName;
    searchStaffPhone = staffPhone;
    searchStaffRoute = route;
    searchStaffCreditLimit = creditLimit;
    notifyListeners();
  }

  List<SearchRouteAndSEModel> fillterSalesExecutiveAndRouteList = [];
  String _cachedRegionIdForExecutives = '';
  Future<void>? _executivesFetchFuture;

  searchSalesExecutiveOrRouteNumber(String query, String regionId) async {
    salesExecutiveAndRouteList.clear();
    notifyListeners();

    if (query.isEmpty) {
      return;
    }

    print(regionId + ' FKERJFKERF ');
    final String queryTrimmed = query.toLowerCase().trim();

    if (selectedSearchFilter != "ROUTE") {
      // If the region changed, invalidate the cache and fetch future
      if (_cachedRegionIdForExecutives != regionId) {
        _cachedRegionIdForExecutives = regionId;
        fillterSalesExecutiveAndRouteList.clear();
        _executivesFetchFuture = null;
      }

      // If cache is empty, fetch once (reusing the future if another call is currently fetching)
      if (fillterSalesExecutiveAndRouteList.isEmpty) {
        _executivesFetchFuture ??= () async {
          try {
            final querySnapshot = await db
                .collection('STAFF_DETAILS')
                .where("STAFF_REGION_ID", isEqualTo: regionId)
                .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive")
                .get();

            List<SearchRouteAndSEModel> temp = [];
            for (var element in querySnapshot.docs) {
              Map<String, dynamic> map = element.data();
              List<String> allRoutes = [];
              if (map["STAFF_ROUTE"] is List) {
                allRoutes = List<String>.from(map["STAFF_ROUTE"]);
              } else if (map["STAFF_ROUTE"] != null) {
                allRoutes = [map["STAFF_ROUTE"].toString()];
              }
              temp.add(
                SearchRouteAndSEModel(
                  element.id,
                  map["STAFF_NAME"] ?? "",
                  map["STAFF_ID"] ?? "",
                  map["STAFF_PHONE_NUMBER"] ?? "",
                  map["CREDIT_LIMIT"] ?? 0,
                  allRoutes,
                  map["STAFF_REGION"] ?? "",
                  map["STAFF_REGION_ID"] ?? "",
                  selectedSearchFilter,
                  map["STAFF_JOB_ROLE"] ?? "",
                ),
              );
            }
            fillterSalesExecutiveAndRouteList = temp;
          } catch (e) {
            _executivesFetchFuture = null;
            rethrow;
          }
        }();

        await _executivesFetchFuture;
      }

      // Discard this result if the search query has changed since the async operation started
      if (searchRouteOrSeCt.text.toLowerCase().trim() != queryTrimmed) {
        return;
      }

      // Client-side filter: match any word in the name so both first and
      // last name searches work (e.g., "asif" and "mohammed" both match
      // "Asif Mohammed")
      salesExecutiveAndRouteList = fillterSalesExecutiveAndRouteList
          .where(
              (staff) => staff.staffName.toLowerCase().contains(queryTrimmed))
          .toList();
    } else {
      final querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where("STAFF_REGION_ID", isEqualTo: regionId)
          .where('STAFF_ROUTE_LOWERCASE', arrayContains: queryTrimmed)
          .get();

      // Discard this result if the search query has changed since the async operation started
      if (searchRouteOrSeCt.text.toLowerCase().trim() != queryTrimmed) {
        return;
      }

      Set<String> addedDocumentIds = {};
      salesExecutiveAndRouteList.clear();
      for (var element in querySnapshot.docs) {
        if (!addedDocumentIds.contains(element.id)) {
          Map<String, dynamic> map = element.data();
          List<String> allRoutes = [];

          if (map["STAFF_ROUTE"] is List) {
            allRoutes = List<String>.from(map["STAFF_ROUTE"]);
          } else if (map["STAFF_ROUTE"] != null) {
            allRoutes = [map["STAFF_ROUTE"].toString()];
          }

          List<String> routes =
              allRoutes.where((r) => r.toLowerCase() == queryTrimmed).toList();

          salesExecutiveAndRouteList.add(
            SearchRouteAndSEModel(
              element.id,
              map["STAFF_NAME"] ?? "",
              map["STAFF_ID"] ?? "",
              map["STAFF_PHONE_NUMBER"] ?? "",
              map["CREDIT_LIMIT"] ?? 0,
              routes,
              map["STAFF_REGION"] ?? "",
              map["STAFF_REGION_ID"] ?? "",
              selectedSearchFilter,
              map["STAFF_JOB_ROLE"] ?? "",
            ),
          );
          addedDocumentIds.add(element.id);
        }
      }
    }
    notifyListeners();
  }

  searchSalesAlradyFetchedExecutiveOrRouteNumber(String query) async {
    // fillterSalesExecutiveAndRouteList.contains(element)
    notifyListeners();
  }

  void setupTextFieldListener() {
    searchRouteOrSeCt.addListener(() {
      if (searchRouteOrSeCt.text.isEmpty) {
        salesExecutiveAndRouteList.clear();
        notifyListeners();
      }
    });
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
  double totalSaleCreditAmount = 0;
  int totalSaleCreditCount = 0;
  int totalSalesCouponCount = 0;
  double totalSalesCouponAmount = 0;
  List<double> cashierSalesReportAmountList = [];
  List<int> cashierSalesReportCountList = [];
  double depositReturnedAmount = 0;
  double shortageAmount = 0;
  int shortageCount = 0;
  int excessCount = 0;
  double excessAmount = 0;
  double totalCreditCustomerAmount = 0;
  int totalCreditCustomerCount = 0;
  double depositReturnedAmountNew = 0.0;
  int depositReturnedCount = 0;
  double totalVatAmount = 0.0;
  int couponLeafCount = 0;
  int totalCouponsFromData = 0;
  double totalLostAmount = 0;
  double totalDepositReturnBottles = 0;
  double returnTotal = 0;
  double saleByCouponAmount = 0.0;
  double lostBillsTotal = 0.0;
  double couponReceivedCash = 0.0;
  double cashToCardTransfer = 0.0;
  double cardToCashTransfer = 0.0;
  double totalSalesByOnlineAmount = 0;
  int totalCountByOnline = 0;
  List<Map<String, dynamic>> customersByOnlineList = [];
  Future<void> fetchSeOrRouteSalesReport(
      String userId, DateTime startDate, DateTime endDate,
      {bool isSalesmenRequired = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSeOrRouteSalesReport',
      customTag: isSalesmenRequired ? 'RouteSalesman' : 'Executive',
    );

    final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

    // ✅ Convert to String
    String startDateStr = formatter.format(startDate);
    String endDateStr = formatter.format(endDate);
    print(
        "fetchSeOrRouteSalesReport called with userId: $userId, startDate: $startDate, endDate: $endDate, isSalesmenRequired: $isSalesmenRequired");
    if (isFetchingSalesReport) {
      session.end();
      return;
    }
    print("eeeeeeeeeeeeeeeeee  : $isSalesmenRequired");
    try {
      session.trackQuery('BILLS', 'userId: $userId');
      cashierSalesReportAmountList.clear();
      cashierSalesReportCountList.clear();
      isFetchingSalesReport = true;
      depositReturnedAmount = 0;
      totalSalesAmount = 0;
      totalSalesByCardAmount = 0;
      totalSalesByCashAmount = 0;
      totalSalesByCashAmountCount = 0;
      totalSalesByCorporateCustomers = 0;
      totalSalesByCorporateCustomersCount = 0;
      totalPenalty = 0;
      totalPenaltyCount = 0;
      totalSaleCreditAmount = 0;
      totalSaleCreditCount = 0;
      totalSalesCouponAmount = 0;
      totalSalesCouponCount = 0;
      totalCouponBookSaleAmount = 0;
      totalCouponBookSaleCount = 0;
      shortageAmount = 0;
      shortageCount = 0;
      excessCount = 0;
      excessAmount = 0;
      totalCreditCustomerAmount = 0;
      totalCreditCustomerCount = 0;
      depositReturnedCount = 0;
      totalLostAmount = 0;
      totalDepositReturnBottles = 0;
      returnTotal = 0;
      saleByCouponAmount = 0;
      lostBillsTotal = 0;
      couponReceivedCash = 0;
      cashToCardTransfer = 0.0;
      cardToCashTransfer = 0.0;
      totalSalesByOnlineAmount = 0;
      totalCountByOnline = 0;
      cashierSalesReportAmountList.clear();
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? cashierId = prefs.getString("userId");
      print("eeeeeeeeeeeeeeeeee  : $isSalesmenRequired");
      final results = await Future.wait([
        // Total Sales Amount
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            // .where("SALES_AMOUNT_TOTAL_ONLY", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('SALES_AMOUNT_TOTAL_ONLY'))
            .get(),
        // Card Payments Amount
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("PAYMENT_TYPE", arrayContains: "CARD")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('CARD'))
            .get(),
        // Card Payments Count
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .where("CARD", isGreaterThan: 0)
            .count()
            .get(),

        // Corporate Customer Amount
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .where("GRAND_TOTAL", isGreaterThan: 0)
            .aggregate(sum('GRAND_TOTAL'))
            .get(),

        // Corporate Customer Count
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
            .where("GRAND_TOTAL", isNotEqualTo: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .where("GRAND_TOTAL", isGreaterThan: 0)
            .count()
            .get(),

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            // .where("PAYMENT_TYPE", arrayContains: "CASH")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('CASH'))
            .get(),
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .where("CASH", isGreaterThan: 0)
            .count()
            .get(),

        // Credit Payments Amount
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("PAYMENT_TYPE", arrayContains: "CREDIT")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('CREDIT'))
            .get(),
        // Credit Payments Count
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .where("CREDIT", isGreaterThan: 0)
            .count()
            .get(),

        // lost.....
        db
            .collection("SERVICE_AGREEMENTS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('TOTAL_PRICE'))
            .get(),
        db
            .collection("SERVICE_AGREEMENTS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .count()
            .get(),

        db
            .collection("SERVICE_AGREEMENTS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
            .where("RETURN_AMOUNT", isLessThan: 0)
            .aggregate(sum('RETURN_AMOUNT'))
            .get(),

        /// coupon book sale

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('COUPON'))
            .get(),
        // Credit Payments Count
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .where("COUPON", isGreaterThan: 0)
            .count()
            .get(),

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('CREDIT'))
            .get(),

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .count()
            .get(),

        db
            .collection("SERVICE_AGREEMENTS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
            // .where("RETURN_AMOUNT", isLessThan: 0)
            .count()
            .get(),

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('VAT_AMOUNT'))
            .get(),

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('COUPON_COUNT'))
            .get(),

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('LOST_AMOUNT'))
            .get(),

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('COUPON_COUNT'))
            .get(),

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('RETURN_AMOUNT'))
            .get(),

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("LOST_AMOUNT", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('LOST_AMOUNT'))
            .get(),

        db
            .collection("BILLS")
            .where("TYPE", isEqualTo: "COUPON_RECEIVED")
            .where("STAFF_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('CASH'))
            .get(),

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("TYPE", isEqualTo: "EXCESS_TRANSFER")
            .where("FROM_TYPE", isEqualTo: "CASH")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('TRANSFER_AMOUNT'))
            .get(),

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("TYPE", isEqualTo: "EXCESS_TRANSFER")
            .where("FROM_TYPE", isEqualTo: "CARD")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('TRANSFER_AMOUNT'))
            .get(),
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('BANK_AMOUNT'))
            .get(),

        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .where("BANK_AMOUNT", isGreaterThan: 0)
            .count()
            .get(),
      ]);

      QuerySnapshot<Map<String, dynamic>> couponSaleBills = await db
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("PAYMENT_TYPE", arrayContains: "COUPON")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .get();

      for (var doc in couponSaleBills.docs) {
        final data = doc.data();

        if (data["COUPON_DETAILS"] is List) {
          List couponList = data["COUPON_DETAILS"];

          for (var coupon in couponList) {
            final redeemedCount = (coupon["redeemed_count"] as num?) ?? 0;

            final leafPrice = (coupon["leaf_price"] as num?) ?? 0;

            final couponName = (coupon["coupon_name"] ?? "").toString();

            if (redeemedCount > 0) {
              final amount = redeemedCount * leafPrice;
              couponLeafCount += redeemedCount.toInt()!;

              saleByCouponAmount += amount;

              print(
                  "Bill ${doc.id} → $couponName : $redeemedCount × $leafPrice = $amount AED");
            }
          }
        }
      }

      QuerySnapshot<Map<String, dynamic>> shortageSnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where("ADDED_BY", isEqualTo: userId)
          .where("TYPE", isEqualTo: "Shortage")
          .where("APPROVAL_STATUS", whereIn: ["PENDING", 'REJECT'])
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
          .where("ADDED_BY", isEqualTo: userId)
          .where("TYPE", isEqualTo: "Excess")
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();
      print("Total excess documents: ${excessSnapshot.docs.length}");
      for (var doc in excessSnapshot.docs) {
        final data = doc.data();
        print("=== Document ${doc.id} ===");
        print("Full document: $data");

        List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];

        for (var product in otherProducts) {
          int qty = product["quantity"] ?? 0;
          double price = (product["PRICE"] ?? 0.0).toDouble();
          excessAmount += price * qty;
          excessCount += qty;
        }
      }

      // totalSalesAmount = results[0].getSum('TOTAL_SALES_AMOUNT') ?? 0;
      totalSalesAmount = results[0].getSum('SALES_AMOUNT_TOTAL_ONLY') ?? 0;
      print("🟡 saleByCouponAmount: $saleByCouponAmount");
      print("🟡 lostBillsTotal: $lostBillsTotal");
      print(
          "🟢 FINAL TOTAL = (totalSalesAmount + saleByCouponAmount) - lostBillsTotal");
      print(
          "🟢 FINAL TOTAL = ($totalSalesAmount + $saleByCouponAmount) - $lostBillsTotal = ${(totalSalesAmount + saleByCouponAmount) - lostBillsTotal}");
      totalSalesByCardAmount = results[1].getSum('CARD') ?? 0;
      totalCountByCard = results[2].count ?? 0;
      totalSalesByCorporateCustomers = results[3].getSum('GRAND_TOTAL') ?? 0;
      totalSalesByCorporateCustomersCount = results[4].count ?? 0;
      totalSalesByCashAmount = results[5].getSum('CASH') ?? 0;
      totalSalesByCashAmountCount = results[6].count ?? 0;
      totalSaleCreditAmount = results[7].getSum('CREDIT') ?? 0;
      totalSaleCreditCount = results[8].count ?? 0;
      totalPenalty = results[9].getSum('TOTAL_PRICE') ?? 0;
      totalPenaltyCount = results[10].count ?? 0;
      depositReturnedAmount = results[11].getSum('RETURN_AMOUNT') ?? 0;
      totalSalesCouponAmount = results[12].getSum('COUPON') ?? 0;
      totalSalesCouponCount = results[13].count ?? 0;
      totalCreditCustomerAmount = results[14].getSum('CREDIT') ?? 0;
      totalCreditCustomerCount = results[15].count ?? 0;
      depositReturnedCount = results[16].count ?? 0;
      totalVatAmount = results[17].getSum('VAT_AMOUNT') ?? 0;
      couponLeafCount = (results[18].getSum('COUPON_COUNT') ?? 0).toInt();
      totalLostAmount = results[19].getSum('LOST_AMOUNT') ?? 0;
      returnTotal = results[21].getSum('RETURN_AMOUNT') ?? 0;
      lostBillsTotal = (results[22].getSum('LOST_AMOUNT') ?? 0).toDouble();
      couponReceivedCash = (results[23].getSum('CASH') ?? 0).toDouble();
      cashToCardTransfer =
          (results[24].getSum('TRANSFER_AMOUNT') ?? 0).toDouble();
      cardToCashTransfer =
          (results[25].getSum('TRANSFER_AMOUNT') ?? 0).toDouble();
      totalSalesByOnlineAmount =
          (results[26].getSum('BANK_AMOUNT') ?? 0).toDouble();
      totalCountByOnline = results[27].count ?? 0;
      print(
          '${totalSalesCouponAmount} NFKRFNKRFNKRFN $lostBillsTotal $startDate $endDate $userId');
      print("fsddfddddddddddddddddd");
      print(depositReturnedAmount);
      print(
          '${returnTotal} mkmknkref ${(totalCreditCustomerAmount - totalLostAmount)}');
      totalCreditCustomerAmount =
          totalCreditCustomerAmount - totalLostAmount + (returnTotal);
      totalSalesByCashAmount = totalSalesByCashAmount + totalLostAmount;

      totalSalesByCashAmount =
          totalSalesByCashAmount - cashToCardTransfer + cardToCashTransfer;
      totalSalesByCardAmount =
          totalSalesByCardAmount + cashToCardTransfer - cardToCashTransfer;

      QuerySnapshot<Map<String, dynamic>> depositReturnSnapshot = await db
          .collection("SERVICE_AGREEMENTS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
          // .where("RETURN_AMOUNT", isLessThan: 0)
          .get();
      depositReturnedCount = 0;
      for (var doc in depositReturnSnapshot.docs) {
        final data = doc.data();
        print("ddaaaaaaaaaaaaaaad: ${doc.id}");
        int bottleCount = 0;

        if (data["FIVE_GALLON_BOTTLE"] != null &&
            data["FIVE_GALLON_BOTTLE"] is Map) {
          var depositValue = data["FIVE_GALLON_BOTTLE"]["DEPOSIT"];
          bottleCount = depositValue is int
              ? depositValue
              : (depositValue is double
                  ? depositValue.toInt()
                  : int.tryParse(depositValue.toString()) ?? 0);
        }
        if (bottleCount <= 0) continue;
        depositReturnedCount += 1;
        double depositPrice = 20.0;
        if (data["FIVE_GALLON_BOTTLE"] != null && data["FIVE_GALLON_BOTTLE"] is Map) {
          var priceVal = data["FIVE_GALLON_BOTTLE"]["DEPOSIT_PRICE"];
          if (priceVal != null) {
            double p = priceVal is num ? priceVal.toDouble() : (double.tryParse(priceVal.toString()) ?? 20.0);
            if (p > 0) {
              depositPrice = p;
            }
          }
        }
        totalDepositReturnBottles += depositPrice * bottleCount;
        print(totalDepositReturnBottles);
        print("corectvaluessssssssssssssssssss");
      }

      // shortageAmount = results[15].getSum('PRICE') ?? 0;
      // shortageCount  = results[16].count ?? 0;
      // excessAmount   = results[17].getSum('PRICE') ?? 0;
      // excessCount    = results[18].count ?? 0;

      print("totalcreditCount  $couponLeafCount");
      print("totalcreditAmount  $totalSaleCreditAmount");
      print("excessAmount11111111111  $excessAmount");
      print("excessAmount  $userId");

      final couponBookCountSnapshot = await db
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("COUPON_AMOUNT", isGreaterThan: 0)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .count()
          .get();

      final couponBookAmountSnapshot = await db
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("COUPON_BOOK", isEqualTo: "YES")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .aggregate(sum('COUPON_AMOUNT'))
          .get();

      // Fetch list of coupon book sale documents for VAT calculation
      final couponBookListSnapshot = await db
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("COUPON_BOOK", isEqualTo: "YES")
          .where("COUPON_AMOUNT", isGreaterThan: 0)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .get();
      print("couponbokcountandamountttttttttttttttt");
      print(totalCouponBookSaleAmount);
      print(totalCouponBookSaleCount);
      totalCouponBookSaleCount = 0;
      totalCouponBookSaleAmount = 0;
      totalCouponsFromData = 0;
      totalCouponBookSaleCount = couponBookCountSnapshot.count ?? 0;

      // Calculate VAT-inclusive total amount from the list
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
          // final double vatAmount = report.vatAmount;
          final double vatAmount = itemAmount * 0.05;
          if (isExcluding && itemAmount > 0 && vatAmount > 0) {
            totalAmountWithVat += itemAmount + vatAmount;
          } else {
            totalAmountWithVat += itemAmount;
          }
        }
      }

      // Set totalCouponBookSaleAmount to VAT-inclusive total if list has data, otherwise use aggregate
      if (couponBookListSnapshot.docs.isNotEmpty && totalAmountWithVat > 0) {
        print("if working..............");
        totalCouponBookSaleAmount = totalAmountWithVat;
      } else {
        print("else working..............");
        // Fallback to aggregate (without VAT) when list is empty
        totalCouponBookSaleAmount =
            couponBookAmountSnapshot.getSum('COUPON_AMOUNT') ?? 0;
      }
      print(
          '$isSalesmenRequired knKRNFRJFNRF $totalSalesCouponAmount JJJJIIDID ${couponLeafWiseReportMap.values.toList().length} JJJKKKK $couponLeafCount $totalCreditCustomerAmount');
      if (isSalesmenRequired) {
        print(
            "$lostBillsTotal Lost Bill $totalSalesAmount nvmmmmmmmmmmmmmmmf  ");
        cashierSalesReportAmountList = [
          totalSalesAmount,
          (totalSalesByCashAmount +
                  totalSalesByOnlineAmount +
                  totalSalesByCardAmount +
                  couponReceivedCash) -
              depositReturnedAmount.abs(),
          totalSalesByCashAmount + couponReceivedCash, // index 2
          totalSalesByCardAmount, // index 3
          totalSalesByCorporateCustomers,
          totalCreditCustomerAmount,
          totalSalesCouponAmount, // index 5 (Penalty)
          totalPenalty, // 7
          shortageAmount,
          depositReturnedAmount,
          totalCouponBookSaleAmount,
          totalSalesByOnlineAmount,
          // excessAmount,
        ];
        cashierSalesReportCountList = [
          0, // index 0
          0, // index 1
          totalSalesByCashAmountCount, // index 2
          totalCountByCard, // index 3
          totalSalesByCorporateCustomersCount,
          totalCreditCustomerCount,
          couponLeafCount,
          // couponLeafWiseReportMap.values.toList().length,
          totalPenaltyCount, // index 5 (Penalty)
          shortageCount,
          depositReturnedCount,
          totalCouponBookSaleCount,
          totalCountByOnline,
          // excessCount,
        ];
      } else {
        print("asif 112121122222222  : $excessAmount");

        cashierSalesReportAmountList = [
          (totalSalesAmount), // index 0
          (totalSalesByCashAmount +
                  totalSalesByCardAmount +
                  totalSalesByOnlineAmount +
                  couponReceivedCash) -
              depositReturnedAmount.abs(), // index 1 total received amount
          totalSalesByCashAmount + couponReceivedCash, // index 2
          totalSalesByCardAmount, // index 3
          totalSalesByCorporateCustomers,
          totalCreditCustomerAmount, // index 4 (Corporate Customers)
          totalSalesCouponAmount, // index 5 (Penalty)
          totalPenalty, // 7
          shortageAmount,
          depositReturnedAmount,
          totalCouponBookSaleAmount,
          totalSalesByOnlineAmount,

          // excessAmount,
        ];
        cashierSalesReportCountList = [
          0, // index 0
          0, // index 1
          totalSalesByCashAmountCount, // index 2
          totalCountByCard, // index 3
          totalSalesByCorporateCustomersCount,
          totalCreditCustomerCount,
          couponLeafCount,
          // couponLeafWiseReportMap.values.toList().length,
          totalSalesCouponCount, // index 5 (Penalty)
          totalPenaltyCount, // index 5 (Penalty)
          shortageCount,
          depositReturnedCount,
          totalCouponBookSaleCount,
          totalCountByOnline,
          // excessCount,
        ];
      }
      isFetchingSalesReport = false;
      notifyListeners();
    } catch (e, stackTrace) {
      session.trackError(e.toString(), stackTrace);
      isFetchingSalesReport = false;
      debugPrint("Error: $e");
    } finally {
      session.end();
    }
  }

  String selectedCashierDate = '';
  DateTime selectedCashierDateTime = DateTime.now();
  void selectCashierDate(DateTime date) {
    selectedCashierDate = DateFormat('dd/MM/yyyy').format(date);
    selectedCashierDateTime = date;
    cashierModeOfsaleDateFilterTime = date;
    _isExpanded = false;
    todayBillsMap = {};
    todayLostAdjustmentMap = {};
    notifyListeners();
  }

  void resetCashierDateFilter() {
    DateTime now = DateTime.now();
    selectedCashierDate = DateFormat('dd/MM/yyyy').format(now);
    selectedCashierDateTime = now;
    cashierModeOfsaleDateFilterTime = now;
    _isExpanded = false;
    todayBillsMap = {};
    todayLostAdjustmentMap = {};
    clearSettlementControllers();
    notifyListeners();
  }

  bool isSearchFocused = false;
  String selectedSearchFilter = '';
  FocusNode searchFocusNode = FocusNode();
  String searchFieldName(String fieldName) {
    String text = "";
    if (fieldName == "ROUTE") {
      text = "Route";
    } else {
      text = "Sales Executive";
    }
    return text;
  }

  void setSearchFocused(bool focused) {
    isSearchFocused = focused;
    notifyListeners();
  }

// Set selected filter (Customers or Buildings)
  void setSearchFilter(String filter) {
    selectedSearchFilter = filter;
    notifyListeners();
  }

  List<Map<String, dynamic>> depositReturnList = [];
  double totalDepositReturnAmount = 0.0;
  int totalDepositReturnCount = 0;
  Future<void> fetchDepositReturnsByRoute(
      String routeId, regionId, String fromWhere) async {
    depositReturnList.clear();

    DateTime startDate = DateTime(
      selectedCashierDateTime.year,
      selectedCashierDateTime.month,
      selectedCashierDateTime.day,
    );
    DateTime endDate = DateTime(
      selectedCashierDateTime.year,
      selectedCashierDateTime.month,
      selectedCashierDateTime.day,
      23,
      59,
      59,
      999,
    );

    final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

// ✅ Convert to String
    String startDateStr = formatter.format(startDate);
    String endDateStr = formatter.format(endDate);

    try {
      QuerySnapshot<Map<String, dynamic>> snapshot = await db
          .collection("SERVICE_AGREEMENTS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
          // .where("RETURN_AMOUNT", isLessThan: 0)
          .get();

      totalDepositReturnCount = 0;
      // totalDepositReturnCount = snapshot.docs.length;

      for (var doc in snapshot.docs) {
        final data = doc.data();
        int depositCount = 0;
        if (data["FIVE_GALLON_BOTTLE"] != null &&
            data["FIVE_GALLON_BOTTLE"] is Map) {
          var depositValue = data["FIVE_GALLON_BOTTLE"]["DEPOSIT"];
          depositCount = depositValue is int
              ? depositValue
              : (depositValue is double
                  ? depositValue.toInt()
                  : int.tryParse(depositValue.toString()) ?? 0);
        }

        if (depositCount <= 0) continue;
        totalDepositReturnCount += 1;
        double amount = -((data["TOTAL_PRICE"] ?? 0).toDouble());
        // totalDepositReturnAmount += amount;
        int bottleCount = 0;

        if (data["FIVE_GALLON_BOTTLE"] != null &&
            data["FIVE_GALLON_BOTTLE"] is Map) {
          bottleCount = (data["FIVE_GALLON_BOTTLE"]["DEPOSIT"] ?? 0) as int;
        } else {
          bottleCount = (data["DSR_BOTTLES"] ?? 0) as int;
        }

        depositReturnList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'route': data["ROUTE_NUMBER"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'totalAmount': amount,
          // 'time': (data["ADDED_BY_DATE"] as Timestamp).toDate(),
          'time': data["ADDED_BY_DATE"] ?? '',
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

  Future<void> fetchDepositReturns(String staffId, String fromWhere) async {
    depositReturnList.clear();
    final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

    DateTime startDate = DateTime(
      selectedCashierDateTime.year,
      selectedCashierDateTime.month,
      selectedCashierDateTime.day,
    );

    DateTime endDate = DateTime(
      selectedCashierDateTime.year,
      selectedCashierDateTime.month,
      selectedCashierDateTime.day,
      23,
      59,
      59,
    );

// 🔽 Convert to String
//     String startDateStr = formatter.format(startDate);
//     String endDateStr = formatter.format(endDate);

    final startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";

    final endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    try {
      QuerySnapshot<Map<String, dynamic>> snapshot = await db
          .collection("SERVICE_AGREEMENTS")
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
          // .where("RETURN_AMOUNT", isLessThan: 0)
          .get();

      totalDepositReturnCount = 0;
      // totalDepositReturnCount = snapshot.docs.length;

      for (var doc in snapshot.docs) {
        final data = doc.data();
        int depositCount = 0;
        if (data["FIVE_GALLON_BOTTLE"] != null &&
            data["FIVE_GALLON_BOTTLE"] is Map) {
          var depositValue = data["FIVE_GALLON_BOTTLE"]["DEPOSIT"];
          depositCount = depositValue is int
              ? depositValue
              : (depositValue is double
                  ? depositValue.toInt()
                  : int.tryParse(depositValue.toString()) ?? 0);
        }

        if (depositCount <= 0) continue;
        totalDepositReturnCount += 1;
        double amount = -((data["TOTAL_PRICE"] ?? 0).toDouble());
        // totalDepositReturnAmount += amount;
        int bottleCount = 0;

        if (data["FIVE_GALLON_BOTTLE"] != null &&
            data["FIVE_GALLON_BOTTLE"] is Map) {
          bottleCount = (data["FIVE_GALLON_BOTTLE"]["DEPOSIT"] ?? 0) as int;
        } else {
          bottleCount = (data["DSR_BOTTLES"] ?? 0) as int;
        }

        depositReturnList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'route': data["ROUTE_NUMBER"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'totalAmount': amount,
          // 'time': (data["ADDED_BY_DATE"] as Timestamp).toDate(),
          'time': data["ADDED_BY_DATE"] ?? '',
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

  Future<void> fetchDepositReturnsHeadCash(String regionId,
      {String? routeNumber}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDepositReturnsHeadCash',
    );
    print(
        "🔥 [HC Telemetry] fetchDepositReturnsHeadCash started (regionId=$regionId)");
    depositReturnList.clear();

    DateTime startDate = DateTime(
      selectedCashierDateTime.year,
      selectedCashierDateTime.month,
      selectedCashierDateTime.day,
    );
    DateTime endDate = DateTime(
      selectedCashierDateTime.year,
      selectedCashierDateTime.month,
      selectedCashierDateTime.day,
      23,
      59,
      59,
      999,
    );

    final startOfDay = startDate.toIso8601String();
    final endOfDay = endDate.toIso8601String();

    try {
      // Build URI with query parameters
      // NOTE: Replace `baseUrl` with your actual API server URL variable
      final uri =
          Uri.parse("$backendUrl/api/deposit-returns-head-cashier").replace(
        queryParameters: {
          'regionId': regionId,
          'startDate': startOfDay,
          'endDate': endOfDay,
          if (routeNumber != null && routeNumber.isNotEmpty)
            'routeNumber': routeNumber,
        },
      );

      final response = await http.get(uri, headers: {
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        if (responseData['success'] == true && responseData['data'] != null) {
          final data = responseData['data'];

          // Parse list of reports
          if (data['depositReturnList'] != null) {
            final List<dynamic> list = data['depositReturnList'];
            depositReturnList =
                list.map((item) => Map<String, dynamic>.from(item)).toList();
          }

          // Parse totals
          totalDepositReturnCount =
              (data['totalDepositReturnCount'] ?? 0) as int;
          totalDepositReturnAmount =
              (data['totalDepositReturnAmount'] ?? 0.0).toDouble();

          print(
              "✅ [HC Telemetry] fetchDepositReturnsHeadCash completed: ${depositReturnList.length} records");
        } else {
          throw Exception(responseData['message'] ?? "Unknown server error");
        }
      } else {
        throw Exception(
            "Failed to fetch data: Server returned status code ${response.statusCode}");
      }
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint("❌ [HC Telemetry] Error fetching deposit returns: $e");
    } finally {
      notifyListeners();
      session.end();
    }
  }
  // Future<void> fetchDepositReturnsHeadCash(String regionId,
  //     {String? routeNumber}) async {
  //   depositReturnList.clear();
  //   DateTime startDate = DateTime(
  //     selectedCashierDateTime.year,
  //     selectedCashierDateTime.month,
  //     selectedCashierDateTime.day,
  //   );
  //   DateTime endDate = DateTime(
  //     selectedCashierDateTime.year,
  //     selectedCashierDateTime.month,
  //     selectedCashierDateTime.day,
  //     23,
  //     59,
  //     59,
  //     999,
  //   );
  //
  //   final startOfDay =
  //       "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //   final endOfDay =
  //       "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
  //
  //   try {
  //     var query = db
  //         .collection("SERVICE_AGREEMENTS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"]);
  //
  //     if (routeNumber != null && routeNumber.isNotEmpty) {
  //       query = query.where("ROUTE_NUMBER", isEqualTo: routeNumber);
  //     }
  //
  //     QuerySnapshot<Map<String, dynamic>> snapshot = await query.get();
  //
  //     totalDepositReturnAmount = 0;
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

  // Future<void> fetchDepositReturnsCashier(
  //     String regionId, String routeNumber, BuildContext context)
  // async {
  //   depositReturnList.clear();
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? cashierId = prefs.getString("userId");
  //   final dateProvider =
  //       Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
  //   final start = dateProvider.startDateForRegionSalesReport;
  //   final end = dateProvider.endDateForRegionSalesReport;
  //
  //   if (start == null || end == null) {
  //     print("Date range not selected");
  //     return;
  //   }
  //
  //   DateTime startDate = DateTime(start.year, start.month, start.day);
  //
  //   DateTime endDate = DateTime(
  //     end.year,
  //     end.month,
  //     end.day,
  //     23,
  //     59,
  //     59,
  //     999,
  //   );
  //   final startOfDay = "${startDate.year}-${startDate.month.toString().padLeft(2,'0')}-${startDate.day.toString().padLeft(2,'0')} 00:00:00";
  //   final endOfDay = "${endDate.year}-${endDate.month.toString().padLeft(2,'0')}-${endDate.day.toString().padLeft(2,'0')} 23:59:59";
  //
  //   try {
  //     var snapshotQuery = await db
  //         .collection("SERVICE_AGREEMENTS")
  //         // .where("REGION_ID", isEqualTo: regionId)
  //         .where("SETTLED_BY", isEqualTo: cashierId)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"]);
  //     // .where("RETURN_AMOUNT", isLessThan: 0)
  //     // .get();
  //
  //     if (routeNumber != null && routeNumber.toString().isNotEmpty) {
  //       snapshotQuery =
  //           snapshotQuery.where("ROUTE_NUMBER", isEqualTo: routeNumber);
  //     }
  //
  //     final snapshot = await snapshotQuery.get();
  //
  //     totalDepositReturnAmount = 0;
  //     totalDepositReturnCount = snapshot.docs.length;
  //
  //     for (var doc in snapshot.docs) {
  //       final data = doc.data();
  //       // double amount = (data["RETURN_AMOUNT"] ?? 0).toDouble();
  //       double amount = -((data["TOTAL_PRICE"] ?? 0).toDouble());
  //       totalDepositReturnAmount += amount;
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
  //         'time': data["ADDED_BY_DATE"] != null
  //             ? DateTime.parse(data["ADDED_BY_DATE"].toString())
  //             : DateTime.now(),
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

  /// backend function
  Future<void> fetchDepositReturnsCashier(
      String regionId, String routeNumber, BuildContext context) async {
    depositReturnList.clear();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? cashierId = prefs.getString("userId");

    if (cashierId == null) {
      print("Error: Cashier ID not found in SharedPreferences");
      return;
    }

    final dateProvider =
        Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
    final start = dateProvider.startDateForRegionSalesReport;
    final end = dateProvider.endDateForRegionSalesReport;

    if (start == null || end == null) {
      print("Date range not selected");
      return;
    }

    // Format dates to ISO strings for API request
    String startStr = start.toIso8601String();
    String endStr = end.toIso8601String();

    final uri = Uri.parse("$backendUrl/api/deposit-returns-cashier").replace(
      queryParameters: {
        "regionId": regionId,
        "routeNumber": routeNumber,
        "startDate": startStr,
        "endDate": endStr,
        "cashierId": cashierId,
      },
    );

    try {
      print("Requesting deposit returns API: $uri");
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        if (decoded != null && decoded['success'] == true) {
          final Map<String, dynamic> dataMap = decoded['data'] ?? {};

          totalDepositReturnAmount =
              (dataMap['totalDepositReturnAmount'] ?? 0.0).toDouble();
          totalDepositReturnCount = dataMap['totalDepositReturnCount'] ?? 0;

          final List<dynamic> rawReportList =
              dataMap['depositReturnList'] ?? [];
          List<Map<String, dynamic>> parsedList = [];

          for (var item in rawReportList) {
            if (item is Map) {
              final Map<String, dynamic> rawDoc =
                  Map<String, dynamic>.from(item);

              DateTime timeVal = DateTime.now();
              if (rawDoc['time'] != null) {
                try {
                  timeVal = DateTime.parse(rawDoc['time'].toString());
                } catch (e) {
                  print(
                      "Error parsing depositReturn time: ${rawDoc['time']}, error: $e");
                }
              }

              parsedList.add({
                'customer name': rawDoc['customer name'] ?? '',
                'route': rawDoc['route'] ?? '',
                'customer phone': rawDoc['customer phone'] ?? '',
                'customer id': rawDoc['customer id'] ?? '',
                'totalAmount': (rawDoc['totalAmount'] ?? 0.0).toDouble(),
                'time': timeVal,
                'payment_type': rawDoc['payment_type'] ?? [],
                'product_count': rawDoc['product_count'] ?? 0,
              });
            }
          }

          depositReturnList = parsedList;
        } else {
          print("API returned success: false or empty response");
        }
      } else {
        print("API Error: Received status code ${response.statusCode}");
      }

      notifyListeners();
      debugPrint("Listeners notified, function completed");
    } catch (e, st) {
      debugPrint("Error fetching deposit returns: $e");
      debugPrint("Stacktrace: $st");
    }
  }

  String storeClosingStatusForCashier = "";

  Future<void> fetchStoreStatusForCashier(
      String regionId,
      String routeNumber,
      String salesExecutiveId,
      String fromWhere,
      DateTime startDate,
      DateTime endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchStoreStatusForCashier',
      customTag: fromWhere,
    );
    storeClosingStatusForCashier = "";

    try {
      session.trackQuery(
          'STOCK_TRANSFER', 'fromWhere: $fromWhere, regionId: $regionId');
      QuerySnapshot querySnapshot;

      if (fromWhere == "ROUTE") {
        querySnapshot = await db
            .collection("STOCK_TRANSFER")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .get();
      } else {
        querySnapshot = await db
            .collection("STOCK_TRANSFER")
            .where("REGION_ID", isEqualTo: regionId)
            .where("SALES_EXECUTIVE_ID", isEqualTo: salesExecutiveId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .get();
      }

      if (querySnapshot.docs.isNotEmpty) {
        final data = querySnapshot.docs.first.data() as Map<String, dynamic>;
        storeClosingStatusForCashier =
            data["DAILY_CLOSING_STATUS"] == "Pending" ? "Pending" : "";
      }

      notifyListeners();
    } catch (e, stackTrace) {
      session.trackError(e.toString(), stackTrace);
      print("Error fetching store status: $e");
    } finally {
      session.end();
    }
  }

// Clear selected filter
  Future<void> downloadCashierHomePDF(BuildContext context,
      {String? staffName,
      String? fromWhere,
      String? staffId,
      String? regionId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'downloadCashierHomePDF',
      customTag: fromWhere,
    );
    isLoading = true;
    notifyListeners();
    try {
      List<SearchSalesmanDetailsModel> staffToProcess;
      if (fromWhere == "SALES_EXECUTIVE" && staffId != null) {
        staffToProcess = [
          SearchSalesmanDetailsModel(
              staffId, // docId
              staffId, // staffId (numeric)
              staffName ?? "",
              "", // phone
              [], // route
              [], // routeIds
              "", // region
              regionId ?? "", // regionId
              true, // isSelected
              0, // creditLimit
              "" // jobRole
              )
        ];
      } else {
        staffToProcess = isRouteReportSelected
            ? searchedSalesMansList
            : searchedSalesMansList.where((s) => s.isSelected).toList();
      }

      if (staffToProcess.isEmpty) {
        // showSnackBar(context, 'No data available to download');
        isLoading = false;
        notifyListeners();
        return;
      }

      final dateText = DateFormat('dd/MM/yyyy').format(selectedCashierDateTime);
      DateTime start = DateTime(selectedCashierDateTime.year,
          selectedCashierDateTime.month, selectedCashierDateTime.day);
      DateTime end = DateTime(
          selectedCashierDateTime.year,
          selectedCashierDateTime.month,
          selectedCashierDateTime.day,
          23,
          59,
          59,
          999);
      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
      final startStr = formatter.format(start);
      final endStr = formatter.format(end);

      List<String> staffIds = staffToProcess.map((e) => e.staffId).toList();
      String? actualRegionId = regionId ??
          (staffToProcess.isNotEmpty ? staffToProcess.first.regionId : null);

      QuerySnapshot<Map<String, dynamic>> snapshot;

      if (fromWhere == "SALES_EXECUTIVE" && staffId != null) {
        // Sales Executive Specific Query (Don't filter by designation)
        snapshot = await db
            .collection('BILLS')
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .get();
      } else if (actualRegionId != null && actualRegionId.isNotEmpty) {
        // Best case: Query by Region for the day
        snapshot = await db
            .collection('BILLS')
            .where("REGION_ID", isEqualTo: actualRegionId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .where('ADDED_BY_DESIGNATION',
                whereIn: ['SALESMAN', 'DRIVER']).get();
      } else {
        snapshot = await db
            .collection('BILLS')
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .where('ADDED_BY_DESIGNATION',
                whereIn: ['SALESMAN', 'DRIVER']).get();
      }

      // 2. Process Data
      Map<String, Map<String, dynamic>> staffData =
          {}; // staffId -> {name, prices: {price: qty}}
      Set<String> allPrices = {};
      Set<String> allCoupons = {}; // Track unique coupon names
      Set<String> allCouponBookHeaders = {}; // Track unique coupon book headers

      for (var staff in staffToProcess) {
        // Initialize new fields
        staffData[staff.staffId] = {
          'staffName': staff.staffName,
          'route': staff.routeNumber.join(', '),
          'prices': <String, double>{},
          'total': 0.0, // 5 Gallon Qty
          'lossChargesQty': 0.0,
          'lossChargesAmnt': 0.0,
          'coolerQty': 0.0,
          'coolerAmnt': 0.0,
          'pumpAmnt': 0.0,
          'dispenserAmnt': 0.0,
          'petBottleTissueAmnt': 0.0,
          'totalSalesAmount': 0.0, // Grand Total Revenue
        };
      }

      // --- FETCH LOST AGREEMENTS (Loss Charges) ---
      QuerySnapshot<Map<String, dynamic>> lostSnapshot;
      if (regionId != null && regionId.isNotEmpty) {
        lostSnapshot = await db
            .collection('SERVICE_AGREEMENTS')
            .where("REGION_ID", isEqualTo: regionId)
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .get();
      } else {
        lostSnapshot = await db
            .collection('SERVICE_AGREEMENTS')
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .get();
      }

      // Process Lost Agreements
      for (var doc in lostSnapshot.docs) {
        final data = doc.data();
        final String staffId = data['ADDED_BY_ID']?.toString() ?? '';
        if (!staffData.containsKey(staffId)) continue;

        double bottleQty = 0;

        if (data.containsKey("FIVE_GALLON_BOTTLE")) {
          final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
          final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;
          bottleQty = ((fg["TOTAL_COUNT"] ?? 0) as num).toDouble();
        }

        double amount = ((data["TOTAL_PRICE"] ?? 0) as num).toDouble();

        var staffEntry = staffData[staffId]!;

        staffEntry['lossChargesQty'] =
            (staffEntry['lossChargesQty'] as double) + bottleQty;

        staffEntry['lossChargesAmnt'] =
            (staffEntry['lossChargesAmnt'] as double) + amount;

        staffEntry['totalSalesAmount'] =
            (staffEntry['totalSalesAmount'] as double) + amount;
      }

      for (var doc in snapshot.docs) {
        final data = doc.data();
        final String staffId = data['ADDED_BY_ID']?.toString() ?? '';

        // Only process if this staff is in our list
        if (!staffData.containsKey(staffId)) continue;

        var staffEntry = staffData[staffId]!;

        // Process 5 Gallon Water
        double netFilled = 0;
        double filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
        double coupon = (data["COUPON_COUNT"] ?? 0).toDouble();
        netFilled = filled - coupon;

        if (netFilled > 0) {
          final double price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
          String priceKey = price.toString();
          if (price % 1 == 0) priceKey = price.toInt().toString();

          allPrices.add(priceKey);
          var prices = staffEntry['prices'] as Map<String, double>;
          prices[priceKey] = (prices[priceKey] ?? 0) + netFilled;
          staffEntry['total'] = (staffEntry['total'] as double) + netFilled;
          staffEntry['totalSalesAmount'] =
              (staffEntry['totalSalesAmount'] as double) + (netFilled * price);
        }

        if (data.containsKey("COUPON_DETAILS") &&
            data["COUPON_DETAILS"] is List) {
          final List<dynamic> couponDetailsList =
              List<dynamic>.from(data["COUPON_DETAILS"]); // Safe copy
          print("DEBUG_PDF: Processing COUPON_DETAILS for ${data['BILL_ID']}");

          for (var couponEntry in couponDetailsList) {
            if (couponEntry is! Map) continue;
            final Map<String, dynamic> couponData =
                Map<String, dynamic>.from(couponEntry);
            final String couponName =
                (couponData["coupon_name"] ?? "").toString().trim();
            final int redeemedCount = (couponData["redeemed_count"] ?? 0);

            print("DEBUG_PDF: Found $couponName (Qty: $redeemedCount)");

            if (couponName.isNotEmpty && redeemedCount > 0) {
              allCoupons.add(couponName);

              var staffEntry = staffData[staffId]!;
              if (!staffEntry.containsKey('coupons')) {
                staffEntry['coupons'] = <String, double>{};
              }
              var coupons = staffEntry['coupons'] as Map<String, double>;
              coupons[couponName] =
                  (coupons[couponName] ?? 0) + redeemedCount.toDouble();
            }
          }
        }
        // 2. Check COUPON_DATA (Map)
        else if (data.containsKey("COUPON_DATA") &&
            data["COUPON_DATA"] is Map) {
          final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);

          for (var entry in couponMap.entries) {
            final couponData = Map<String, dynamic>.from(entry.value);
            final String couponName =
                (couponData["NAME"] ?? "").toString().trim();
            final double qty = (couponData["QUANTITY"] ?? 0).toDouble();

            if (couponName.isNotEmpty && qty > 0) {
              allCoupons.add(couponName);

              var staffEntry = staffData[staffId]!;
              if (!staffEntry.containsKey('coupons')) {
                staffEntry['coupons'] = <String, double>{};
              }
              var coupons = staffEntry['coupons'] as Map<String, double>;
              coupons[couponName] = (coupons[couponName] ?? 0) + qty;
            }
          }
        }
        // 3. Fallback to simple fields
        else if (coupon > 0) {
          String couponName = (data["COUPON_NAME"] ?? "").toString().trim();
          if (couponName.isEmpty) couponName = "Coupon";
          allCoupons.add(couponName);
          var staffEntry = staffData[staffId]!;
          if (!staffEntry.containsKey('coupons')) {
            staffEntry['coupons'] = <String, double>{};
          }
          var coupons = staffEntry['coupons'] as Map<String, double>;
          coupons[couponName] = (coupons[couponName] ?? 0) + coupon;
        }
        // --- Process Coupon Book Data (COUPON_DATA) ---
        if (data['COUPON_DATA'] != null && data['COUPON_DATA'] is Map) {
          final couponDataMap = data['COUPON_DATA'] as Map<String, dynamic>;
          for (var entry in couponDataMap.entries) {
            final itemParams = entry.value;
            if (itemParams is Map<String, dynamic>) {
              String name = (itemParams['NAME'] ?? "").toString().trim();
              double price = ((itemParams['PRICE'] ??
                      itemParams['OFFER_PRICE'] ??
                      itemParams['OFFER'] ??
                      0) as num)
                  .toDouble();

              if (name.isNotEmpty && price > 0) {
                // Format Header: First Letter - Price (e.g., "A - 70")
                String header = "${name[0].toUpperCase()} - ${price.toInt()}";
                allCouponBookHeaders.add(header);

                // Add to staffData
                var staffEntry = staffData[staffId]!;
                if (!staffEntry.containsKey('couponBooks')) {
                  staffEntry['couponBooks'] = <String, double>{};
                }
                var couponBooks =
                    staffEntry['couponBooks'] as Map<String, double>;
                couponBooks[header] = (couponBooks[header] ?? 0) + 1;
              }
            }
          }
        }
        // --- Process FOC Data ---
        double focBottles = (data["FOC_BOTTLES"] ?? 0).toDouble();
        double mFocBottles = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
        // Add to FOC structure
        if (focBottles > 0 || mFocBottles > 0) {
          var staffEntry = staffData[staffId]!;
          if (!staffEntry.containsKey('foc')) {
            staffEntry['foc'] = {
              'OTHER FOC': 0.0,
              'M-FOC': 0.0,
            };
          }
          var focMap = staffEntry['foc'] as Map<String, double>;
          focMap['OTHER FOC'] = (focMap['OTHER FOC'] ?? 0) + focBottles;
          focMap['M-FOC'] = (focMap['M-FOC'] ?? 0) + mFocBottles;
        }

        // --- Process Bottle Deposit ---
        if (data["FIVE_GALLON_BOTTLE"] is Map<String, dynamic>) {
          final bottleData =
              Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
          final agreementType = (data["AGREEMENT_TYPE"] ?? "").toString();

          if (agreementType == "NEW" || agreementType == "EXTRA") {
            double deposit = (bottleData["DEPOSIT"] ?? 0).toDouble();
            double depositPrice = (bottleData["DEPOSIT_PRICE"] ?? 0).toDouble();

            if (deposit > 0) {
              var staffEntry = staffData[staffId]!;
              double currentQty = (staffEntry['depositQty'] as double?) ?? 0;
              double currentAmnt =
                  (staffEntry['depositAmount'] as double?) ?? 0;

              staffEntry['depositQty'] = currentQty + deposit;
              staffEntry['depositAmount'] =
                  currentAmnt + (deposit * depositPrice);
            }
          }
        }

        // --- Process Other Products ---
        if (data.containsKey("PRODUCTS") && data['PRODUCTS'] is Map) {
          staffData.putIfAbsent(
              staffId,
              () => {
                    'totalSalesAmount': 0.0,
                    'pumpAmnt': 0.0,
                    'dispenserAmnt': 0.0,
                    'petBottleTissueAmnt': 0.0,
                    'coolerQty': 0.0,
                    'coolerAmnt': 0.0,
                  });

          final productsMap = Map<String, dynamic>.from(data['PRODUCTS']);

          productsMap.forEach((key, value) {
            if (value is Map) {
              final product = Map<String, dynamic>.from(value);

              final name = (product["NAME"] ?? "").toString().toUpperCase();

              final category =
                  (product["CATEGORY"] ?? "").toString().toUpperCase();

              final agreement =
                  (product["AGREEMENT_TYPE"] ?? "").toString().toUpperCase();

              if (agreement == "NEW" ||
                  agreement == "EXTRA" ||
                  agreement == "NIL") {
                double qty = 0;
                double vatAmount = 0;

                var rawQty = product["QUANTITY"];
                var rawVat = product["PRODUCT_VAT_AMOUNT_TOTAL"];

                if (rawQty != null) {
                  qty = double.tryParse(rawQty.toString()) ?? 0;
                }

                if (rawVat != null) {
                  vatAmount = double.tryParse(rawVat.toString()) ?? 0;
                }

                var staffEntry = staffData[staffId]!;

                // Keep amount for total sales
                staffEntry['totalSalesAmount'] =
                    (staffEntry['totalSalesAmount'] as double) + vatAmount;

                // Pump
                if (name.contains("MANUAL PUMP")) {
                  staffEntry['pumpAmnt'] =
                      (staffEntry['pumpAmnt'] as double) + vatAmount;
                }

                // Dispenser
                else if (name.contains("MINI WATER DISPENSER")) {
                  staffEntry['dispenserAmnt'] =
                      (staffEntry['dispenserAmnt'] as double) + vatAmount;
                }

                // PET / Tissue
                else if (category.replaceAll(" ", "").contains("PETBOTTLE") ||
                    category.contains("TISSUE")) {
                  staffEntry['petBottleTissueAmnt'] =
                      (staffEntry['petBottleTissueAmnt'] as double) + vatAmount;
                }

                // Cooler
                else if (name.contains("HOT & COOL DISPENSER")) {
                  staffEntry['coolerQty'] =
                      (staffEntry['coolerQty'] as double) + qty;

                  staffEntry['coolerAmnt'] =
                      (staffEntry['coolerAmnt'] as double) + vatAmount;
                }
              }
            }
          });
        }
      }

      // 3. Prepare for PDF
      List<String> sortedPrices = allPrices.toList();
      sortedPrices.sort(
          (a, b) => double.parse(b).compareTo(double.parse(a))); // Descending

      List<String> sortedCouponHeaders = allCoupons.toList();
      sortedCouponHeaders.sort();

      List<String> sortedCouponBookHeaders = allCouponBookHeaders.toList();
      sortedCouponBookHeaders.sort(); // Sort as needed

      List<Map<String, dynamic>> dataRows = [];
      Map<String, double> columnTotals = {};
      columnTotals['total'] = 0;

      List<String> focHeaders = ['OTHER FOC', 'M-FOC'];

      for (var price in sortedPrices) {
        columnTotals[price] = 0;
      }
      for (var cpn in sortedCouponHeaders) {
        columnTotals[cpn] = 0;
      }
      for (var cbk in sortedCouponBookHeaders) {
        columnTotals[cbk] = 0;
      }
      for (var foc in focHeaders) {
        columnTotals[foc] = 0;
      }
      columnTotals['DEPOSIT_QTY'] = 0;
      columnTotals['DEPOSIT_AMNT'] = 0;
      columnTotals['LOSS_QTY'] = 0;
      columnTotals['LOSS_AMNT'] = 0;
      columnTotals['COOLER_QTY'] = 0;
      columnTotals['COOLER_AMNT'] = 0;
      columnTotals['PUMP_AMNT'] = 0;
      columnTotals['DISPENSER_AMNT'] = 0;
      columnTotals['PET_TISSUE_QTY'] = 0;
      columnTotals['TOTAL_SALES'] = 0;

      for (var staff in staffToProcess) {
        final entry = staffData[staff.staffId];
        if (entry == null) continue;

        Map<String, dynamic> row = {
          'staffName': entry['staffName'],
          'route': entry['route'], // Pass route
          'total': entry['total'], // This is double
        };

        columnTotals['total'] =
            (columnTotals['total']!) + (entry['total'] as double);

        Map<String, double> prices = entry['prices'];
        double total5GallonSalesAmount = 0.0;
        for (var price in sortedPrices) {
          double qty = prices[price] ?? 0;
          row[price] = qty; // double
          columnTotals[price] = (columnTotals[price]!) + qty;

          double numericPrice = double.tryParse(price) ?? 0.0;

          total5GallonSalesAmount += (qty * numericPrice);
        }

        // Add Coupon Data to Row
        Map<String, double> coupons =
            (entry['coupons'] as Map<String, double>?) ?? {};
        for (var cpn in sortedCouponHeaders) {
          double qty = coupons[cpn] ?? 0;
          row[cpn] = qty;
          columnTotals[cpn] = (columnTotals[cpn]!) + qty;
        }

        Map<String, double> couponBooks =
            (entry['couponBooks'] as Map<String, double>?) ?? {};
        double totalCouponBookAmount = 0;
        for (var cbk in sortedCouponBookHeaders) {
          double qty = couponBooks[cbk] ?? 0;
          row[cbk] = qty;
          columnTotals[cbk] = (columnTotals[cbk]!) + qty;
          try {
            var parts = cbk.split(' - ');
            if (parts.length > 1) {
              double price = double.parse(parts.last.trim());
              totalCouponBookAmount += (qty * price);
            }
          } catch (e) {}
        }

        // Add FOC Data to Row
        Map<String, double> focs = (entry['foc'] as Map<String, double>?) ?? {};
        for (var foc in focHeaders) {
          double qty = focs[foc] ?? 0;
          row[foc] = qty;
          columnTotals[foc] = (columnTotals[foc]!) + qty;
        }

        // Add Bottle Deposit Data to Row
        double depositQty = (entry['depositQty'] as double?) ?? 0;
        double depositAmnt = (entry['depositAmount'] as double?) ?? 0;

        row['DEPOSIT_QTY'] = depositQty;
        row['DEPOSIT_AMNT'] = depositAmnt;
        columnTotals['DEPOSIT_QTY'] =
            (columnTotals['DEPOSIT_QTY']!) + depositQty;
        columnTotals['DEPOSIT_AMNT'] =
            (columnTotals['DEPOSIT_AMNT']!) + depositAmnt;

        // Add Loss Charges
        double lossQty = (entry['lossChargesQty'] as double?) ?? 0;
        double lossAmnt = (entry['lossChargesAmnt'] as double?) ?? 0;
        row['LOSS_QTY'] = lossQty;
        row['LOSS_AMNT'] = lossAmnt;
        columnTotals['LOSS_QTY'] = (columnTotals['LOSS_QTY']!) + lossQty;
        columnTotals['LOSS_AMNT'] = (columnTotals['LOSS_AMNT']!) + lossAmnt;

        // Add Cooler Sale
        double coolerQty = (entry['coolerQty'] as double?) ?? 0;
        double coolerAmnt = (entry['coolerAmnt'] as double?) ?? 0;
        row['COOLER_QTY'] = coolerQty;
        row['COOLER_AMNT'] = coolerAmnt;
        columnTotals['COOLER_QTY'] = (columnTotals['COOLER_QTY']!) + coolerQty;
        columnTotals['COOLER_AMNT'] =
            (columnTotals['COOLER_AMNT']!) + coolerAmnt;

        // Add Other Products
        double pumpAmnt = (entry['pumpAmnt'] as double?) ?? 0;
        double dispenserAmnt = (entry['dispenserAmnt'] as double?) ?? 0;

        // double petTissueAmnt = (entry['petBottleTissueAmnt'] as double?) ?? 0;
        double petTissueAmnt = (entry['petBottleTissueAmnt'] as double?) ?? 0;

        row['PUMP_AMNT'] = pumpAmnt;
        row['DISPENSER_AMNT'] = dispenserAmnt;
        // row['PET_TISSUE_AMNT'] = petTissueAmnt;
        row['PET_TISSUE_QTY'] = petTissueAmnt;

        columnTotals['PUMP_AMNT'] = (columnTotals['PUMP_AMNT']!) + pumpAmnt;
        columnTotals['DISPENSER_AMNT'] =
            (columnTotals['DISPENSER_AMNT']!) + dispenserAmnt;
        // columnTotals['PET_TISSUE_AMNT'] =
        //     (columnTotals['PET_TISSUE_AMNT']!) + petTissueAmnt;
        columnTotals['PET_TISSUE_QTY'] =
            (columnTotals['PET_TISSUE_QTY']!) + petTissueAmnt;
        // Add Total Sales
        double depositAmount = (entry['depositAmount'] as double?) ?? 0;
        // + PUMP + DISPENSER + PET_TISSUE
        double finalTotal = total5GallonSalesAmount +
            totalCouponBookAmount +
            depositAmount +
            lossAmnt +
            coolerAmnt +
            pumpAmnt +
            dispenserAmnt +
            petTissueAmnt;

        row['TOTAL_SALES'] = finalTotal;
        columnTotals['TOTAL_SALES'] =
            (columnTotals['TOTAL_SALES']!) + finalTotal;

        dataRows.add(row);
      }

      await CashierHomeScreenPdfService().generateCashierHomePDF(
          dateText: dateText,
          priceHeaders: sortedPrices,
          couponHeaders: sortedCouponHeaders,
          couponBookHeaders: sortedCouponBookHeaders, // Pass new headers
          focHeaders: focHeaders,
          dataRows: dataRows,
          columnTotals: columnTotals);

      isLoading = false;
      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print('Error generating PDF: $e');
      isLoading = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  bool isExcelLoading = false;
  Future<void> downloadCashierHomeExcel(
      {String? staffName,
      String? fromWhere,
      String? staffId,
      String? regionId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'downloadCashierHomeExcel',
      customTag: fromWhere,
    );
    try {
      if (selectedCashierDateTime == null) {
        session.end();
        return;
      }
      isExcelLoading = true;
      notifyListeners();

      // 1. Fetch Data
      List<SearchSalesmanDetailsModel> staffToProcess;
      if (fromWhere == "SALES_EXECUTIVE" && staffId != null) {
        staffToProcess = [
          SearchSalesmanDetailsModel(
              staffId, // docId
              staffId, // staffId (numeric)
              staffName ?? "",
              "", // phone
              [], // route
              [], // routeIds
              "", // region
              regionId ?? "", // regionId
              true, // isSelected
              0, // creditLimit
              "" // jobRole
              )
        ];
      } else {
        staffToProcess = isRouteReportSelected
            ? searchedSalesMansList
            : searchedSalesMansList.where((s) => s.isSelected).toList();
      }

      if (staffToProcess.isEmpty) {
        isExcelLoading = false;
        notifyListeners();
        return;
      }

      final dateText = DateFormat('dd/MM/yyyy').format(selectedCashierDateTime);
      DateTime start = DateTime(selectedCashierDateTime.year,
          selectedCashierDateTime.month, selectedCashierDateTime.day);
      DateTime end = DateTime(
          selectedCashierDateTime.year,
          selectedCashierDateTime.month,
          selectedCashierDateTime.day,
          23,
          59,
          59,
          999);
      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
      final startStr = formatter.format(start);
      final endStr = formatter.format(end);

      List<String> staffIds = staffToProcess.map((e) => e.staffId).toList();
      String? actualRegionId = regionId ??
          (staffToProcess.isNotEmpty ? staffToProcess.first.regionId : null);

      QuerySnapshot<Map<String, dynamic>> snapshot;

      if (fromWhere == "SALES_EXECUTIVE" && staffId != null) {
        snapshot = await db
            .collection('BILLS')
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .get();
      } else if (actualRegionId != null && actualRegionId.isNotEmpty) {
        snapshot = await db
            .collection('BILLS')
            .where("REGION_ID", isEqualTo: actualRegionId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .where('ADDED_BY_DESIGNATION',
                whereIn: ['SALESMAN', 'DRIVER']).get();
      } else {
        snapshot = await db
            .collection('BILLS')
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .where('ADDED_BY_DESIGNATION',
                whereIn: ['SALESMAN', 'DRIVER']).get();
      }

      // 2. Process Data
      Map<String, Map<String, dynamic>> staffData = {};
      Set<String> allPrices = {};
      Set<String> allCoupons = {};
      Set<String> allCouponBookHeaders = {};
      Set<String> allProducts = {};

      for (var staff in staffToProcess) {
        staffData[staff.staffId] = {
          'staffName': staff.staffName,
          'route': staff.routeNumber.join(', '),
          'prices': <String, double>{},
          'total': 0.0,
          'lossChargesQty': 0.0,
          'lossChargesAmnt': 0.0,
          'coolerQty': 0.0,
          'coolerAmnt': 0.0,
          'pumpQty': 0.0,
          'pumpAmnt': 0.0,
          'dispenserQty': 0.0,
          'dispenserAmnt': 0.0,
          'petBottleTissueQty': 0.0,
          'petBottleTissueAmnt': 0.0,
          'totalSalesAmount': 0.0,
          'products': <String, Map<String, double>>{},
        };
      }

      // --- FETCH LOST AGREEMENTS (Loss Charges) ---
      QuerySnapshot<Map<String, dynamic>> lostSnapshot;
      if (regionId != null && regionId.isNotEmpty) {
        lostSnapshot = await db
            .collection('SERVICE_AGREEMENTS')
            .where("REGION_ID", isEqualTo: regionId)
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .get();
      } else {
        lostSnapshot = await db
            .collection('SERVICE_AGREEMENTS')
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr)
            .get();
      }

      for (var doc in lostSnapshot.docs) {
        final data = doc.data();
        final String staffId = data['ADDED_BY_ID']?.toString() ?? '';
        if (!staffData.containsKey(staffId)) continue;

        final agreementType = data["AGREEMENT_TYPE"] ?? "";
        final List<dynamic> agreements = data["AGREEMENTS"] != null
            ? List<dynamic>.from(data["AGREEMENTS"])
            : [];
        bool isCancelled = agreements.contains("CANCELLED");
        bool isLost = agreements.contains("LOST");

        // ---------- APPROVED CREDIT LOST ----------
        if (agreementType == "LOST" &&
            data["APPROVED_CREDIT_CUSTOMER"] == "APPROVED") {
          double totalQty = 0;

          if (data.containsKey("FIVE_GALLON_BOTTLE")) {
            final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
            final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;
            totalQty += (fg["TOTAL_COUNT"] ?? 0).toInt().toDouble();
          }

          if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
            final productsMap = Map<String, dynamic>.from(data["PRODUCTS"]);
            productsMap.forEach((key, value) {
              if (value is Map) {
                totalQty += (value["QUANTITY"] ?? 0).toDouble();
              }
            });
          }

          double amount = (data["TOTAL_PRICE"] ?? 0).toDouble();
          var staffEntry = staffData[staffId]!;
          staffEntry['lossChargesQty'] =
              (staffEntry['lossChargesQty'] as double) + totalQty;
          staffEntry['lossChargesAmnt'] =
              (staffEntry['lossChargesAmnt'] as double) + amount;
          staffEntry['totalSalesAmount'] =
              (staffEntry['totalSalesAmount'] as double) + amount;

          continue;
        }

        // ---------- CANCELLED & LOST ----------
        // Logic matches Loop 2 from fetchCustomersByRoute for isCancelled && isLost
        if (agreementType == "LOST" && isCancelled && isLost) {
          double totalQty = 0;

          if (data.containsKey("FOC_BOTTLES")) {
            totalQty += (data["FOC_BOTTLES"] ?? 0).toDouble();
          }

          if (data.containsKey("FIVE_GALLON_BOTTLE")) {
            final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
            final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;
            final totalCount = (fg["TOTAL_COUNT"] ?? 0).toInt();
            final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
            final mainQty = totalCount - depositCount;

            if (depositCount > 0) totalQty += depositCount;
            if (mainQty > 0)
              totalQty += totalCount; // Using totalCount here per Loop 2 logic
          }

          if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
            final productsMap = Map<String, dynamic>.from(data["PRODUCTS"]);
            productsMap.forEach((key, value) {
              if (value is Map) {
                totalQty += (value["QUANTITY"] ?? 0).toDouble();
              }
            });
          }

          double amount = (data["TOTAL_PRICE"] ?? 0).toDouble();
          var staffEntry = staffData[staffId]!;
          staffEntry['lossChargesQty'] =
              (staffEntry['lossChargesQty'] as double) + totalQty;
          staffEntry['lossChargesAmnt'] =
              (staffEntry['lossChargesAmnt'] as double) + amount;
          staffEntry['totalSalesAmount'] =
              (staffEntry['totalSalesAmount'] as double) + amount;

          continue;
        }

        // Skip other Cancelled Agreements
        if (agreementType == "CANCEL" || (isCancelled && isLost)) {
          continue;
        }

        // ---------- ACTIVE LOST (Standard Logic) ----------
        double totalQty = 0;

        // 1. FOC Bottles
        if (data.containsKey("FOC_BOTTLES")) {
          totalQty += (data["FOC_BOTTLES"] ?? 0).toDouble();
        }

        // 2. M_FOC Bottles
        if (data.containsKey("M_FOC_BOTTLES")) {
          totalQty += (data["M_FOC_BOTTLES"] ?? 0).toDouble();
        }

        // 3. Five Gallon Bottles
        if (data.containsKey("FIVE_GALLON_BOTTLE")) {
          final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
          final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;
          final totalCount = (fg["TOTAL_COUNT"] ?? 0).toInt();
          final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
          final mainQty = totalCount - depositCount;
          final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();

          // Deposit
          if (depositCount > 0) {
            totalQty += depositCount;
          }

          // Main Water (Lost)
          if (mainQty > 0 && agreementType == "LOST") {
            // Logic from fetchCustomersByRoute uses totalCount (totalQty variable there)
            totalQty += totalCount;
          }

          // Extra Water (Filled)
          if (filled > 0) {
            totalQty += filled;
          }
        } else {
          // Fallback if no FIVE_GALLON_BOTTLE map
          final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
          if (filled > 0) {
            totalQty += filled;
          }
        }

        // 4. Products
        if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
          final productsMap = Map<String, dynamic>.from(data["PRODUCTS"]);
          productsMap.forEach((key, value) {
            if (value is Map) {
              final product = Map<String, dynamic>.from(value);
              // Logic to potentially skip accessories/facility/new/extra?
              final plan = product["PLAN"] ?? "";
              final category = product["CATEGORY"] ?? "";
              final pAgreementType = product["AGREEMENT_TYPE"] ?? "";

              if (!((category == "Accessories" && plan == "Facility") &&
                  (pAgreementType == "NEW" || pAgreementType == "EXTRA"))) {
                totalQty += (product["QUANTITY"] ?? 0).toDouble();
              }
            }
          });
        }

        // 5. Coupon Data
        if (data["COUPON_DATA"] != null && data["COUPON_DATA"] is Map) {
          final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
          couponMap.forEach((key, value) {
            if (value is Map) {
              final coupon = Map<String, dynamic>.from(value);
              totalQty += (coupon["QUANTITY"] ?? 0).toDouble();
            }
          });
        }

        double amount = (data["TOTAL_PRICE"] ?? 0).toDouble();

        var staffEntry = staffData[staffId]!;
        staffEntry['lossChargesQty'] =
            (staffEntry['lossChargesQty'] as double) + totalQty;
        staffEntry['lossChargesAmnt'] =
            (staffEntry['lossChargesAmnt'] as double) + amount;
        staffEntry['totalSalesAmount'] =
            (staffEntry['totalSalesAmount'] as double) + amount;
      }

      for (var doc in snapshot.docs) {
        final data = doc.data();
        final String staffId = data['ADDED_BY_ID']?.toString() ?? '';

        if (!staffData.containsKey(staffId)) continue;
        var staffEntry = staffData[staffId]!;

        // Process 5 Gallon Water
        double netFilled = 0;
        double filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
        double coupon = (data["COUPON_COUNT"] ?? 0).toDouble();
        netFilled = filled - coupon;

        if (netFilled > 0) {
          final double price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
          String priceKey = price.toString();
          if (price % 1 == 0) priceKey = price.toInt().toString();

          allPrices.add(priceKey);
          var prices = staffEntry['prices'] as Map<String, double>;
          prices[priceKey] = (prices[priceKey] ?? 0) + netFilled;
          staffEntry['total'] = (staffEntry['total'] as double) + netFilled;
          staffEntry['totalSalesAmount'] =
              (staffEntry['totalSalesAmount'] as double) + (netFilled * price);
        }

        // Process Coupon Details
        if (data.containsKey("COUPON_DETAILS") &&
            data["COUPON_DETAILS"] is List) {
          final List<dynamic> couponDetailsList =
              List<dynamic>.from(data["COUPON_DETAILS"]);

          for (var couponEntry in couponDetailsList) {
            if (couponEntry is! Map) continue;
            final Map<String, dynamic> couponData =
                Map<String, dynamic>.from(couponEntry);
            final String couponName =
                (couponData["coupon_name"] ?? "").toString().trim();
            final int redeemedCount = (couponData["redeemed_count"] ?? 0);

            if (couponName.isNotEmpty && redeemedCount > 0) {
              allCoupons.add(couponName);
              var staffEntry = staffData[staffId]!;
              if (!staffEntry.containsKey('coupons')) {
                staffEntry['coupons'] = <String, Map<String, double>>{};
              }
              var coupons =
                  staffEntry['coupons'] as Map<String, Map<String, double>>;
              if (!coupons.containsKey(couponName)) {
                coupons[couponName] = {'QTY': 0.0, 'AMT': 0.0};
              }
              double leafPrice = double.tryParse(
                      couponData["leaf_price"]?.toString() ?? "0") ??
                  0.0;
              double totalAmount = double.tryParse(
                      couponData["total_amount"]?.toString() ?? "0") ??
                  (leafPrice * redeemedCount);

              coupons[couponName]!['QTY'] =
                  coupons[couponName]!['QTY']! + redeemedCount.toDouble();
              coupons[couponName]!['AMT'] =
                  coupons[couponName]!['AMT']! + totalAmount;
            }
          }
        } else if (data.containsKey("COUPON_DATA") &&
            data["COUPON_DATA"] is Map) {
          final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
          for (var entry in couponMap.entries) {
            final couponData = Map<String, dynamic>.from(entry.value);
            final String couponName =
                (couponData["NAME"] ?? "").toString().trim();
            final double qty = (couponData["QUANTITY"] ?? 0).toDouble();

            if (couponName.isNotEmpty && qty > 0) {
              allCoupons.add(couponName);
              var staffEntry = staffData[staffId]!;
              if (!staffEntry.containsKey('coupons')) {
                staffEntry['coupons'] = <String, Map<String, double>>{};
              }
              var coupons =
                  staffEntry['coupons'] as Map<String, Map<String, double>>;
              if (!coupons.containsKey(couponName)) {
                coupons[couponName] = {'QTY': 0.0, 'AMT': 0.0};
              }
              double price =
                  double.tryParse(couponData["PRICE"]?.toString() ?? "0") ??
                      0.0;
              double totalAmount = double.tryParse(
                      couponData["COUPON_VAT_AMOUNT_TOTAL"]?.toString() ??
                          "0") ??
                  (price * qty);

              coupons[couponName]!['QTY'] = coupons[couponName]!['QTY']! + qty;
              coupons[couponName]!['AMT'] =
                  coupons[couponName]!['AMT']! + totalAmount;
            }
          }
        } else if (coupon > 0) {
          String couponName = (data["COUPON_NAME"] ?? "").toString().trim();
          if (couponName.isEmpty) couponName = "Coupon";
          allCoupons.add(couponName);
          var staffEntry = staffData[staffId]!;
          if (!staffEntry.containsKey('coupons')) {
            staffEntry['coupons'] = <String, Map<String, double>>{};
          }
          var coupons =
              staffEntry['coupons'] as Map<String, Map<String, double>>;
          if (!coupons.containsKey(couponName)) {
            coupons[couponName] = {'QTY': 0.0, 'AMT': 0.0};
          }
          double price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
          double totalAmount = coupon * price;

          coupons[couponName]!['QTY'] = coupons[couponName]!['QTY']! + coupon;
          coupons[couponName]!['AMT'] =
              coupons[couponName]!['AMT']! + totalAmount;
        }

        // Process Coupon Book Data
        if (data['COUPON_DATA'] != null && data['COUPON_DATA'] is Map) {
          final couponDataMap = data['COUPON_DATA'] as Map<String, dynamic>;
          for (var entry in couponDataMap.entries) {
            final itemParams = entry.value;
            if (itemParams is Map<String, dynamic>) {
              String name = (itemParams['NAME'] ?? "").toString().trim();
              double price = double.tryParse((itemParams['PRICE'] ??
                          itemParams['OFFER_PRICE'] ??
                          itemParams['OFFER'] ??
                          0)
                      .toString()) ??
                  0;

              if (name.isNotEmpty && price > 0) {
                String header = "${name[0].toUpperCase()} - ${price.toInt()}";
                allCouponBookHeaders.add(header);
                var staffEntry = staffData[staffId]!;
                if (!staffEntry.containsKey('couponBooks')) {
                  staffEntry['couponBooks'] = <String, Map<String, double>>{};
                }
                var couponBooks = staffEntry['couponBooks']
                    as Map<String, Map<String, double>>;
                if (!couponBooks.containsKey(header)) {
                  couponBooks[header] = {'QTY': 0.0, 'AMT': 0.0};
                }
                couponBooks[header]!['QTY'] = couponBooks[header]!['QTY']! + 1;
                couponBooks[header]!['AMT'] =
                    couponBooks[header]!['AMT']! + price;
              }
            }
          }
        }

        // Process FOC
        double focBottles = (data["FOC_BOTTLES"] ?? 0).toDouble();
        double mFocBottles = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
        if (focBottles > 0 || mFocBottles > 0) {
          var staffEntry = staffData[staffId]!;
          if (!staffEntry.containsKey('foc')) {
            staffEntry['foc'] = {'OTHER FOC': 0.0, 'M-FOC': 0.0};
          }
          var focMap = staffEntry['foc'] as Map<String, double>;
          focMap['OTHER FOC'] = (focMap['OTHER FOC'] ?? 0) + focBottles;
          focMap['M-FOC'] = (focMap['M-FOC'] ?? 0) + mFocBottles;
        }

        // Process Bottle Deposit
        if (data["FIVE_GALLON_BOTTLE"] is Map<String, dynamic>) {
          final bottleData =
              Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
          final agreementType = (data["AGREEMENT_TYPE"] ?? "").toString();
          if (agreementType == "NEW" || agreementType == "EXTRA") {
            double deposit = (bottleData["DEPOSIT"] ?? 0).toDouble();
            double depositPrice = (bottleData["DEPOSIT_PRICE"] ?? 0).toDouble();
            if (deposit > 0) {
              var staffEntry = staffData[staffId]!;
              double currentQty = (staffEntry['depositQty'] as double?) ?? 0;
              double currentAmnt =
                  (staffEntry['depositAmount'] as double?) ?? 0;
              staffEntry['depositQty'] = currentQty + deposit;
              staffEntry['depositAmount'] =
                  currentAmnt + (deposit * depositPrice);
            }
          }
        }

        // Process Other Products
        if (data.containsKey("PRODUCTS") && data['PRODUCTS'] is Map) {
          final productsMap = Map<String, dynamic>.from(data['PRODUCTS']);
          productsMap.forEach((key, value) {
            if (value is Map) {
              final product = Map<String, dynamic>.from(value);
              final name = (product["NAME"] ?? "").toString();
              final category = (product["CATEGORY"] ?? "").toString();
              final agreement = (product["AGREEMENT_TYPE"] ?? "").toString();

              if (!(agreement == "NEW" ||
                  agreement == "EXTRA" ||
                  agreement == "NIL")) {
                // Skip
              } else {
                double qty = (product["QUANTITY"] ?? 0).toDouble();
                double vatAmount =
                    (product["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();

                var staffEntry = staffData[staffId]!;
                staffEntry['totalSalesAmount'] =
                    (staffEntry['totalSalesAmount'] as double) + vatAmount;

                String nameUpper = name.toUpperCase();
                String categoryUpper = category.toUpperCase();

                String prodName = name.trim().toUpperCase();
                if (prodName.isNotEmpty && qty > 0) {
                  allProducts.add(prodName);
                  if (!staffEntry.containsKey('products')) {
                    staffEntry['products'] = <String, Map<String, double>>{};
                  }
                  var prods = staffEntry['products']
                      as Map<String, Map<String, double>>;
                  if (!prods.containsKey(prodName)) {
                    prods[prodName] = {'QTY': 0.0, 'AMT': 0.0};
                  }
                  prods[prodName]!['QTY'] = prods[prodName]!['QTY']! + qty;
                  prods[prodName]!['AMT'] =
                      prods[prodName]!['AMT']! + vatAmount;
                }
              }
            }
          });
        }
      }

      // 3. Prepare for Excel
      // Use List.from to ensure modifiable lists
      List<String> sortedPrices = List.from(allPrices);
      sortedPrices.sort((a, b) => double.parse(b).compareTo(double.parse(a)));

      List<String> sortedCouponHeaders = List.from(allCoupons);
      sortedCouponHeaders.sort();

      List<String> sortedCouponBookHeaders = List.from(allCouponBookHeaders);
      sortedCouponBookHeaders.sort();

      List<String> sortedProductHeaders = List.from(allProducts);
      sortedProductHeaders.sort();

      List<Map<String, dynamic>> dataRows = [];
      Map<String, double> columnTotals = {};

      // Initialize Totals
      columnTotals['total'] = 0;
      for (var price in sortedPrices) {
        columnTotals['${price}_QTY'] = 0;
        columnTotals['${price}_AMT'] = 0;
      }
      for (var cpn in sortedCouponHeaders) {
        columnTotals['${cpn}_QTY'] = 0;
        columnTotals['${cpn}_AMT'] = 0;
      }
      for (var cbk in sortedCouponBookHeaders) {
        columnTotals['${cbk}_QTY'] = 0;
        columnTotals['${cbk}_AMT'] = 0;
      }
      for (var prod in sortedProductHeaders) {
        columnTotals['${prod}_QTY'] = 0;
        columnTotals['${prod}_AMT'] = 0;
      }
      List<String> focHeaders = ['OTHER FOC', 'M-FOC'];
      for (var foc in focHeaders) columnTotals[foc] = 0;

      // Initialize all other totals
      columnTotals['DEPOSIT_QTY'] = 0;
      columnTotals['DEPOSIT_AMNT'] = 0;
      columnTotals['LOSS_QTY'] = 0;
      columnTotals['LOSS_AMNT'] = 0;
      columnTotals['TOTAL_SALES'] = 0;

      for (var staff in staffToProcess) {
        final entry = staffData[staff.staffId];
        if (entry == null) continue;

        Map<String, dynamic> row = {
          'staffName': entry['staffName'],
          'route': entry['route'],
          'total': entry['total'],
        };
        columnTotals['total'] =
            (columnTotals['total']!) + (entry['total'] as double);

        Map<String, double> prices = entry['prices'];
        double total5GallonSalesAmount = 0.0;
        for (var price in sortedPrices) {
          double qty = prices[price] ?? 0;
          double numericPrice = double.tryParse(price) ?? 0.0;
          double amt = qty * numericPrice;
          row['${price}_QTY'] = qty;
          row['${price}_AMT'] = amt;
          columnTotals['${price}_QTY'] = (columnTotals['${price}_QTY']!) + qty;
          columnTotals['${price}_AMT'] = (columnTotals['${price}_AMT']!) + amt;

          total5GallonSalesAmount += amt;
        }

        Map<String, Map<String, double>> coupons =
            (entry['coupons'] as Map<String, Map<String, double>>?) ?? {};
        for (var cpn in sortedCouponHeaders) {
          double qty = coupons[cpn]?['QTY'] ?? 0;
          double amt = coupons[cpn]?['AMT'] ?? 0;
          row['${cpn}_QTY'] = qty;
          row['${cpn}_AMT'] = amt;
          columnTotals['${cpn}_QTY'] = (columnTotals['${cpn}_QTY']!) + qty;
          columnTotals['${cpn}_AMT'] = (columnTotals['${cpn}_AMT']!) + amt;
        }

        Map<String, Map<String, double>> couponBooks =
            (entry['couponBooks'] as Map<String, Map<String, double>>?) ?? {};
        double totalCouponBookAmount = 0;
        for (var cbk in sortedCouponBookHeaders) {
          double qty = couponBooks[cbk]?['QTY'] ?? 0;
          double amt = couponBooks[cbk]?['AMT'] ?? 0;
          row['${cbk}_QTY'] = qty;
          row['${cbk}_AMT'] = amt;
          columnTotals['${cbk}_QTY'] = (columnTotals['${cbk}_QTY']!) + qty;
          columnTotals['${cbk}_AMT'] = (columnTotals['${cbk}_AMT']!) + amt;
          totalCouponBookAmount += amt;
        }

        Map<String, double> focs = (entry['foc'] as Map<String, double>?) ?? {};
        for (var foc in focHeaders) {
          double qty = focs[foc] ?? 0;
          row[foc] = qty;
          columnTotals[foc] = (columnTotals[foc]!) + qty;
        }

        double depositQty = (entry['depositQty'] as double?) ?? 0;
        double depositAmnt = (entry['depositAmount'] as double?) ?? 0;
        double lossQty = (entry['lossChargesQty'] as double?) ?? 0;
        double lossAmnt = (entry['lossChargesAmnt'] as double?) ?? 0;

        Map<String, Map<String, double>> prods =
            (entry['products'] as Map<String, Map<String, double>>?) ?? {};
        double totalProductsAmount = 0.0;
        for (var prod in sortedProductHeaders) {
          double qty = prods[prod]?['QTY'] ?? 0;
          double amt = prods[prod]?['AMT'] ?? 0;
          row['${prod}_QTY'] = qty;
          row['${prod}_AMT'] = amt;
          columnTotals['${prod}_QTY'] = (columnTotals['${prod}_QTY']!) + qty;
          columnTotals['${prod}_AMT'] = (columnTotals['${prod}_AMT']!) + amt;
          totalProductsAmount += amt;
        }

        double finalTotal = total5GallonSalesAmount +
            totalCouponBookAmount +
            depositAmnt +
            lossAmnt +
            totalProductsAmount;

        row['DEPOSIT_QTY'] = depositQty;
        row['DEPOSIT_AMNT'] = depositAmnt;
        columnTotals['DEPOSIT_QTY'] =
            (columnTotals['DEPOSIT_QTY']!) + depositQty;
        columnTotals['DEPOSIT_AMNT'] =
            (columnTotals['DEPOSIT_AMNT']!) + depositAmnt;

        row['LOSS_QTY'] = lossQty;
        row['LOSS_AMNT'] = lossAmnt;
        columnTotals['LOSS_QTY'] = (columnTotals['LOSS_QTY']!) + lossQty;
        columnTotals['LOSS_AMNT'] = (columnTotals['LOSS_AMNT']!) + lossAmnt;

        row['TOTAL_SALES'] = finalTotal;
        columnTotals['TOTAL_SALES'] =
            (columnTotals['TOTAL_SALES']!) + finalTotal;

        dataRows.add(row);
      }
      await CashierHomeScreenExcelService().generateCashierHomeExcel(
          dateText: dateText,
          priceHeaders: sortedPrices,
          couponHeaders: sortedCouponHeaders,
          couponBookHeaders: sortedCouponBookHeaders,
          focHeaders: focHeaders,
          productHeaders: sortedProductHeaders,
          dataRows: dataRows,
          columnTotals: columnTotals);
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print('Error generating Excel: $e');
    } finally {
      session.end();
      isExcelLoading = false;
      notifyListeners();
    }
  }

  void clearSearchFilter() {
    selectedSearchFilter = '';
    notifyListeners();
  }

  /// region sale report pdf & excel
  bool isRegionSalesReportPdfLoading = false;
  bool isRegionSalesReportExcelLoading = false;

  Future<void> downloadRegionSalesReportPDF(BuildContext context,
      {required String regionId, String? selectedRoute}) async {
    isRegionSalesReportPdfLoading = true;
    notifyListeners();
    try {
      final data =
          await _prepareRegionSalesReportData(context, regionId, selectedRoute);
      if (data != null) {
        await RegionSalesReportPdfService().generateRegionSalesReportPDF(
          dateText: data['dateText'],
          priceHeaders: data['priceHeaders'],
          couponHeaders: data['couponHeaders'],
          couponBookHeaders: data['couponBookHeaders'],
          focHeaders: data['focHeaders'],
          dataRows: data['dataRows'],
          executiveRows:
              List<Map<String, dynamic>>.from(data['executiveRows'] ?? []),
          columnTotals: data['columnTotals'],
        );
      }
    } catch (e) {
      print('Error downloading Region Sales PDF: $e');
    } finally {
      isRegionSalesReportPdfLoading = false;
      notifyListeners();
    }
  }

  Future<void> downloadRegionSalesReportExcel(BuildContext context,
      {required String regionId, String? selectedRoute}) async {
    isRegionSalesReportExcelLoading = true;
    notifyListeners();
    try {
      final data =
          await _prepareRegionSalesReportData(context, regionId, selectedRoute);
      if (data != null) {
        await RegionSalesReportExcelService().generateRegionSalesReportExcel(
          dateText: data['dateText'],
          priceHeaders: data['priceHeaders'],
          couponHeaders: data['couponHeaders'],
          couponBookHeaders: data['couponBookHeaders'],
          focHeaders: data['focHeaders'],
          productHeaders: data['productHeaders'],
          dataRows: data['dataRows'],
          executiveRows:
              List<Map<String, dynamic>>.from(data['executiveRows'] ?? []),
          columnTotals: data['columnTotals'],
        );
      }
    } catch (e) {
      print('Error downloading Region Sales PDF: $e');
    } finally {
      isRegionSalesReportExcelLoading = false;
      notifyListeners();
    }
  }

  // Future<Map<String, dynamic>?> _prepareRegionSalesReportData(
  //     BuildContext context, String regionId, String? selectedRoute) async {
  //   try {
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     String? cashierId = prefs.getString("userId");
  //
  //     final headDashPro = Provider.of<HeadCashierDashboardScreenProvider>(
  //         context,
  //         listen: false);
  //     DateTime start =
  //         headDashPro.startDateForRegionSalesReport ?? DateTime.now();
  //     DateTime end = headDashPro.endDateForRegionSalesReport ?? DateTime.now();
  //
  //     // Ensure range is full day
  //     start = DateTime(start.year, start.month, start.day, 0, 0, 0);
  //     end = DateTime(end.year, end.month, end.day, 23, 59, 59, 999);
  //
  //     final dateText =
  //         "${DateFormat('dd/MM/yyyy').format(start)} - ${DateFormat('dd/MM/yyyy').format(end)}";
  //
  //     // 1. Query Data
  //     var billsQuery = db
  //         .collection('BILLS')
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("SETTLED_BY", isEqualTo: cashierId)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: start)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: end);
  //
  //     var lostQuery = db
  //         .collection('SERVICE_AGREEMENTS')
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("SETTLED_BY", isEqualTo: cashierId)
  //         .where("AGREEMENT_TYPE", isEqualTo: "LOST")
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: start)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: end);
  //
  //     if (selectedRoute != null && selectedRoute.isNotEmpty) {
  //       billsQuery = billsQuery.where("ROUTE_NUMBER", isEqualTo: selectedRoute);
  //       lostQuery = lostQuery.where("ROUTE_NUMBER", isEqualTo: selectedRoute);
  //     }
  //
  //     final results = await Future.wait([
  //       billsQuery.get(),
  //       lostQuery.get(),
  //     ]);
  //
  //     QuerySnapshot<Map<String, dynamic>> billsSnapshot =
  //         results[0] as QuerySnapshot<Map<String, dynamic>>;
  //     QuerySnapshot<Map<String, dynamic>> lostSnapshot =
  //         results[1] as QuerySnapshot<Map<String, dynamic>>;
  //
  //     Map<String, Map<String, dynamic>> routeData = {};
  //     Set<String> allPrices = {};
  //     Set<String> allCoupons = {};
  //     Set<String> allCouponBookHeaders = {};
  //
  //     void ensureRoute(String route) {
  //       if (!routeData.containsKey(route)) {
  //         routeData[route] = {
  //           'routeNumber': route,
  //           'prices': <String, double>{},
  //           'total': 0.0,
  //           'lossChargesQty': 0.0,
  //           'lossChargesAmnt': 0.0,
  //           'coolerQty': 0.0,
  //           'coolerAmnt': 0.0,
  //           'pumpAmnt': 0.0,
  //           'dispenserAmnt': 0.0,
  //           'petBottleTissueQty': 0.0,
  //           'totalSalesAmount': 0.0,
  //           'depositQty': 0.0,
  //           'depositAmount': 0.0,
  //           'coupons': <String, double>{},
  //           'couponBooks': <String, double>{},
  //           'foc': {
  //             'OTHER FOC': 0.0,
  //             'M-FOC': 0.0,
  //           },
  //         };
  //       }
  //     }
  //
  //     // Pre-populate routes
  //     if (selectedRoute == null || selectedRoute.isEmpty) {
  //       for (var route in headDashPro.routeList) {
  //         ensureRoute(route);
  //       }
  //     } else {
  //       ensureRoute(selectedRoute);
  //     }
  //
  //     // 2. Process Lost Agreements
  //     for (var doc in lostSnapshot.docs) {
  //       final data = doc.data();
  //       final String route = (data['ROUTE_NUMBER'] ?? 'N/A').toString();
  //       ensureRoute(route);
  //
  //       double depositCount = 0;
  //       if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //         final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //         depositCount = (fg["DEPOSIT"] ?? 0).toDouble();
  //       }
  //       double amount = (data["TOTAL_PRICE"] ?? 0).toDouble();
  //
  //       var entry = routeData[route]!;
  //       entry['lossChargesQty'] += depositCount;
  //       entry['lossChargesAmnt'] += amount;
  //       entry['totalSalesAmount'] += amount;
  //     }
  //
  //     // 3. Process Bills
  //     for (var doc in billsSnapshot.docs) {
  //       final data = doc.data();
  //       final String route = (data['ROUTE_NUMBER'] ?? 'N/A').toString();
  //       ensureRoute(route);
  //       var entry = routeData[route]!;
  //
  //       double filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
  //       double coupon = (data["COUPON_COUNT"] ?? 0).toDouble();
  //       double netFilled = filled - coupon;
  //
  //       if (netFilled > 0) {
  //         final double price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
  //         String priceKey =
  //             price % 1 == 0 ? price.toInt().toString() : price.toString();
  //         allPrices.add(priceKey);
  //         var prices = entry['prices'] as Map<String, double>;
  //         prices[priceKey] = (prices[priceKey] ?? 0) + netFilled;
  //         entry['total'] += netFilled;
  //         entry['totalSalesAmount'] += (netFilled * price);
  //       }
  //
  //       if (data.containsKey("COUPON_DETAILS") &&
  //           data["COUPON_DETAILS"] is List) {
  //         final List details = data["COUPON_DETAILS"];
  //         for (var cDoc in details) {
  //           if (cDoc is! Map) continue;
  //           final name = (cDoc["coupon_name"] ?? "").toString().trim();
  //           final qty = (cDoc["redeemed_count"] ?? 0).toDouble();
  //           if (name.isNotEmpty && qty > 0) {
  //             allCoupons.add(name);
  //             var coupons = entry['coupons'] as Map<String, double>;
  //             coupons[name] = (coupons[name] ?? 0) + qty;
  //           }
  //         }
  //       } else if (data.containsKey("COUPON_DATA") &&
  //           data["COUPON_DATA"] is Map) {
  //         final cMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
  //         for (var cEntry in cMap.entries) {
  //           final cData = Map<String, dynamic>.from(cEntry.value);
  //           final name = (cData["NAME"] ?? "").toString().trim();
  //           final qty = (cData["QUANTITY"] ?? 0).toDouble();
  //           if (name.isNotEmpty && qty > 0) {
  //             allCoupons.add(name);
  //             var coupons = entry['coupons'] as Map<String, double>;
  //             coupons[name] = (coupons[name] ?? 0) + qty;
  //           }
  //         }
  //       } else if (coupon > 0) {
  //         String name = (data["COUPON_NAME"] ?? "Coupon").toString().trim();
  //         allCoupons.add(name);
  //         var coupons = entry['coupons'] as Map<String, double>;
  //         coupons[name] = (coupons[name] ?? 0) + coupon;
  //       }
  //
  //       if (data['COUPON_DATA'] != null && data['COUPON_DATA'] is Map) {
  //         final cbMap = data['COUPON_DATA'] as Map<String, dynamic>;
  //         for (var cbEntry in cbMap.entries) {
  //           final cbItem = cbEntry.value;
  //           if (cbItem is Map<String, dynamic>) {
  //             String name = (cbItem['NAME'] ?? "").toString().trim();
  //             double price = ((cbItem['PRICE'] ??
  //                     cbItem['OFFER_PRICE'] ??
  //                     cbItem['OFFER'] ??
  //                     0) as num)
  //                 .toDouble();
  //             if (name.isNotEmpty && price > 0) {
  //               String header = "${name[0].toUpperCase()} - ${price.toInt()}";
  //               allCouponBookHeaders.add(header);
  //               var cbs = entry['couponBooks'] as Map<String, double>;
  //               cbs[header] = (cbs[header] ?? 0) + 1;
  //             }
  //           }
  //         }
  //       }
  //
  //       double foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
  //       double mFoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
  //       if (foc > 0 || mFoc > 0) {
  //         var focMap = entry['foc'] as Map<String, double>;
  //         focMap['OTHER FOC'] = (focMap['OTHER FOC'] ?? 0) + foc;
  //         focMap['M-FOC'] = (focMap['M-FOC'] ?? 0) + mFoc;
  //       }
  //
  //       if (data["FIVE_GALLON_BOTTLE"] is Map<String, dynamic>) {
  //         final bData = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //         final agType = (data["AGREEMENT_TYPE"] ?? "").toString();
  //         if (agType == "NEW" || agType == "EXTRA") {
  //           double dep = (bData["DEPOSIT"] ?? 0).toDouble();
  //           double dPrice = (bData["DEPOSIT_PRICE"] ?? 0).toDouble();
  //           if (dep > 0) {
  //             entry['depositQty'] += dep;
  //             entry['depositAmount'] += (dep * dPrice);
  //           }
  //         }
  //       }
  //
  //       if (data.containsKey("PRODUCTS") && data['PRODUCTS'] is Map) {
  //         final pMap = Map<String, dynamic>.from(data['PRODUCTS']);
  //         pMap.forEach((k, v) {
  //           if (v is Map) {
  //             final prod = Map<String, dynamic>.from(v);
  //             final ag = prod["AGREEMENT_TYPE"].toString().toUpperCase();
  //             if (ag == "NEW" || ag == "EXTRA" || ag == "NIL") {
  //               final name = prod["NAME"].toString().toUpperCase();
  //               final cat = prod["CATEGORY"].toString().toUpperCase();
  //               double q = (prod["QUANTITY"] ?? 0).toDouble();
  //               double vat = (prod["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
  //               entry['totalSalesAmount'] += vat;
  //
  //               if (name.contains("MANUAL PUMP")) {
  //                 entry['pumpAmnt'] += vat;
  //               } else if (name.contains("MINI WATER DISPENSER")) {
  //                 entry['dispenserAmnt'] += vat;
  //               } else if (cat.contains("PETBOTTLES") ||
  //                   cat.contains("TISSUE")) {
  //                 entry['petBottleTissueQty'] += q;
  //               } else if (name.contains("HOT & COOL DISPENSER")) {
  //                 entry['coolerQty'] += q;
  //                 entry['coolerAmnt'] += vat;
  //               }
  //             }
  //           }
  //         });
  //       }
  //     }
  //
  //     // 4. Final Aggregation
  //     List<String> sortedPrices = allPrices.toList()
  //       ..sort((a, b) => double.parse(b).compareTo(double.parse(a)));
  //     List<String> sortedCoupons = allCoupons.toList()..sort();
  //     List<String> sortedCouponBooks = allCouponBookHeaders.toList()..sort();
  //     List<String> focHeaders = ['OTHER FOC', 'M-FOC'];
  //
  //     List<Map<String, dynamic>> finalRows = [];
  //     Map<String, double> colTotals = {
  //       'total': 0,
  //       'DEPOSIT_QTY': 0,
  //       'DEPOSIT_AMNT': 0,
  //       'LOSS_QTY': 0,
  //       'LOSS_AMNT': 0,
  //       'COOLER_QTY': 0,
  //       'COOLER_AMNT': 0,
  //       'PUMP_AMNT': 0,
  //       'DISPENSER_AMNT': 0,
  //       'PET_TISSUE_QTY': 0,
  //       'TOTAL_SALES': 0
  //     };
  //     for (var p in sortedPrices) colTotals[p] = 0;
  //     for (var c in sortedCoupons) colTotals[c] = 0;
  //     for (var cb in sortedCouponBooks) colTotals[cb] = 0;
  //     for (var f in focHeaders) colTotals[f] = 0;
  //
  //     List<String> sortedRoutes = routeData.keys.toList()..sort();
  //
  //     for (var route in sortedRoutes) {
  //       var entry = routeData[route]!;
  //       Map<String, dynamic> row = {
  //         'routeNumber': route,
  //         'total': entry['total']
  //       };
  //       colTotals['total'] = (colTotals['total']!) + entry['total'];
  //
  //       for (var p in sortedPrices) {
  //         double val = entry['prices'][p] ?? 0;
  //         row[p] = val;
  //         colTotals[p] = (colTotals[p]!) + val;
  //       }
  //       for (var c in sortedCoupons) {
  //         double val = entry['coupons'][c] ?? 0;
  //         row[c] = val;
  //         colTotals[c] = (colTotals[c]!) + val;
  //       }
  //       double cbAmt = 0;
  //       for (var cb in sortedCouponBooks) {
  //         double val = entry['couponBooks'][cb] ?? 0;
  //         row[cb] = val;
  //         colTotals[cb] = (colTotals[cb]!) + val;
  //         try {
  //           var parts = cb.split(' - ');
  //           if (parts.length > 1) cbAmt += (val * double.parse(parts.last));
  //         } catch (_) {}
  //       }
  //       for (var f in focHeaders) {
  //         double val = entry['foc'][f] ?? 0;
  //         row[f] = val;
  //         colTotals[f] = (colTotals[f]!) + val;
  //       }
  //
  //       row['DEPOSIT_QTY'] = entry['depositQty'];
  //       row['DEPOSIT_AMNT'] = entry['depositAmount'];
  //       row['LOSS_QTY'] = entry['lossChargesQty'];
  //       row['LOSS_AMNT'] = entry['lossChargesAmnt'];
  //       row['COOLER_QTY'] = entry['coolerQty'];
  //       row['COOLER_AMNT'] = entry['coolerAmnt'];
  //       row['PUMP_AMNT'] = entry['pumpAmnt'];
  //       row['DISPENSER_AMNT'] = entry['dispenserAmnt'];
  //       row['PET_TISSUE_QTY'] = entry['petBottleTissueQty'];
  //
  //       colTotals['DEPOSIT_QTY'] =
  //           (colTotals['DEPOSIT_QTY']!) + entry['depositQty'];
  //       colTotals['DEPOSIT_AMNT'] =
  //           (colTotals['DEPOSIT_AMNT']!) + entry['depositAmount'];
  //       colTotals['LOSS_QTY'] =
  //           (colTotals['LOSS_QTY']!) + entry['lossChargesQty'];
  //       colTotals['LOSS_AMNT'] =
  //           (colTotals['LOSS_AMNT']!) + entry['lossChargesAmnt'];
  //       colTotals['COOLER_QTY'] =
  //           (colTotals['COOLER_QTY']!) + entry['coolerQty'];
  //       colTotals['COOLER_AMNT'] =
  //           (colTotals['COOLER_AMNT']!) + entry['coolerAmnt'];
  //       colTotals['PUMP_AMNT'] = (colTotals['PUMP_AMNT']!) + entry['pumpAmnt'];
  //       colTotals['DISPENSER_AMNT'] =
  //           (colTotals['DISPENSER_AMNT']!) + entry['dispenserAmnt'];
  //       colTotals['PET_TISSUE_QTY'] =
  //           (colTotals['PET_TISSUE_QTY']!) + entry['petBottleTissueQty'];
  //
  //       double finalTotal =
  //           entry['totalSalesAmount'] + entry['depositAmount'] + cbAmt;
  //       row['TOTAL_SALES'] = finalTotal;
  //       colTotals['TOTAL_SALES'] = (colTotals['TOTAL_SALES']!) + finalTotal;
  //
  //       finalRows.add(row);
  //     }
  //
  //     return {
  //       'dateText': dateText,
  //       'priceHeaders': sortedPrices,
  //       'couponHeaders': sortedCoupons,
  //       'couponBookHeaders': sortedCouponBooks,

  ///
  // Future<Map<String, dynamic>?> _prepareRegionSalesReportData(
  //     BuildContext context, String regionId, String? selectedRoute) async {
  //   try {
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     String? cashierId = prefs.getString("userId");
  //
  //     if (cashierId == null || cashierId.isEmpty) {
  //       debugPrint("Error: Missing cashierId (userId) in SharedPreferences");
  //       return null;
  //     }
  //
  //     final headDashPro = Provider.of<HeadCashierDashboardScreenProvider>(
  //         context,
  //         listen: false);
  //
  //     DateTime start =
  //         headDashPro.startDateForRegionSalesReport ?? DateTime.now();
  //     DateTime end = headDashPro.endDateForRegionSalesReport ?? DateTime.now();
  //
  //     String fmtDate(DateTime d) =>
  //         "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";
  //
  //     final String routesQueryString = headDashPro.routeList.join(",");
  //
  //     final uri = Uri.parse("$backendUrl/api/region-sales-report")
  //         .replace(queryParameters: {
  //       "regionId": regionId,
  //       "cashierId": cashierId,
  //       "startDate": fmtDate(start),
  //       "endDate": fmtDate(end),
  //       if (selectedRoute != null && selectedRoute.isNotEmpty && selectedRoute != "All")
  //         "selectedRoute": selectedRoute,
  //       if (selectedSalesExecutiveId.isNotEmpty && selectedSalesExecutiveId != "All")
  //         "selectedSalesExecutiveId": selectedSalesExecutiveId,
  //       if (routesQueryString.isNotEmpty)
  //         "routeList": routesQueryString,
  //     });
  //
  //     debugPrint("Calling API: GET $uri");
  //
  //     final response = await http.get(uri).timeout(const Duration(seconds: 60));
  //
  //     debugPrint(
  //         "region-sales-report response status: ${response.statusCode}");
  //
  //     if (response.statusCode == 200) {
  //       final decoded = jsonDecode(response.body) as Map<String, dynamic>;
  //
  //       if (decoded["success"] == true) {
  //         final data = decoded["data"] as Map<String, dynamic>? ?? {};
  //
  //         final String dateText = data['dateText']?.toString() ?? '';
  //         final List<String> priceHeaders = List<String>.from(data['priceHeaders'] ?? []);
  //         final List<String> couponHeaders = List<String>.from(data['couponHeaders'] ?? []);
  //         final List<String> couponBookHeaders = List<String>.from(data['couponBookHeaders'] ?? []);
  //         final List<String> focHeaders = List<String>.from(data['focHeaders'] ?? []);
  //         final List<String> productHeaders = List<String>.from(data['productHeaders'] ?? []);
  //
  //         final List<dynamic> rawRows = data['dataRows'] ?? [];
  //         final List<Map<String, dynamic>> dataRows = rawRows
  //             .map((item) => Map<String, dynamic>.from(item as Map))
  //             .toList();
  //
  //         final List<dynamic> rawExecRows = data['executiveRows'] ?? [];
  //         final List<Map<String, dynamic>> executiveRows = rawExecRows
  //             .map((item) => Map<String, dynamic>.from(item as Map))
  //             .toList();
  //
  //         final Map<String, dynamic> rawColTotals = data['columnTotals'] ?? {};
  //         final Map<String, double> columnTotals = rawColTotals.map((key, value) {
  //           return MapEntry(key, (value as num).toDouble());
  //         });
  //
  //         return {
  //           'dateText': dateText,
  //           'priceHeaders': priceHeaders,
  //           'couponHeaders': couponHeaders,
  //           'couponBookHeaders': couponBookHeaders,
  //           'focHeaders': focHeaders,
  //           'productHeaders': productHeaders,
  //           'dataRows': dataRows,
  //           'executiveRows': executiveRows,
  //           'columnTotals': columnTotals,
  //         };
  //       } else {
  //         debugPrint(
  //             "API Error: Success was false. Message: ${decoded["message"] ?? "unknown error"}");
  //       }
  //     } else {
  //       debugPrint(
  //           "API Error: Failed with status ${response.statusCode} - ${response.body}");
  //     }
  //   } on http.ClientException catch (e) {
  //     debugPrint("Network ClientException in _prepareRegionSalesReportData: $e");
  //   } on FormatException catch (e) {
  //     debugPrint("JSON FormatException in _prepareRegionSalesReportData: $e");
  //   } catch (e, stack) {
  //     debugPrint("Unexpected Exception in _prepareRegionSalesReportData: $e");
  //     debugPrint("$stack");
  //   }
  //   return null;
  // }

  /// backend

  Future<Map<String, dynamic>?> _prepareRegionSalesReportData(
      BuildContext context, String regionId, String? selectedRoute) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? cashierId = prefs.getString("userId");

      if (cashierId == null || cashierId.isEmpty) {
        debugPrint("Error: Missing cashierId (userId) in SharedPreferences");
        return null;
      }

      final headDashPro = Provider.of<HeadCashierDashboardScreenProvider>(
          context,
          listen: false);

      DateTime start =
          headDashPro.startDateForRegionSalesReport ?? DateTime.now();
      DateTime end = headDashPro.endDateForRegionSalesReport ?? DateTime.now();

      String fmtDate(DateTime d) =>
          "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";

      final String routesQueryString = headDashPro.routeList.join(",");

      final uri = Uri.parse("$backendUrl/api/region-sales-report")
          .replace(queryParameters: {
        "regionId": regionId,
        "cashierId": cashierId,
        "startDate": fmtDate(start),
        "endDate": fmtDate(end),
        if (selectedRoute != null &&
            selectedRoute.isNotEmpty &&
            selectedRoute != "All")
          "selectedRoute": selectedRoute,
        if (selectedSalesExecutiveId.isNotEmpty &&
            selectedSalesExecutiveId != "All")
          "selectedSalesExecutiveId": selectedSalesExecutiveId,
        if (routesQueryString.isNotEmpty) "routeList": routesQueryString,
      });

      debugPrint("Calling API: GET $uri");

      final response = await http.get(uri).timeout(const Duration(seconds: 60));

      debugPrint("region-sales-report response status: ${response.statusCode}");

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;

        if (decoded["success"] == true) {
          final data = decoded["data"] as Map<String, dynamic>? ?? {};

          final String dateText = data['dateText']?.toString() ?? '';
          final List<String> priceHeaders =
              List<String>.from(data['priceHeaders'] ?? []);
          final List<String> couponHeaders =
              List<String>.from(data['couponHeaders'] ?? []);
          final List<String> couponBookHeaders =
              List<String>.from(data['couponBookHeaders'] ?? []);
          final List<String> focHeaders =
              List<String>.from(data['focHeaders'] ?? []);
          final List<String> productHeaders =
              List<String>.from(data['productHeaders'] ?? []);

          final List<dynamic> rawRows = data['dataRows'] ?? [];
          final List<Map<String, dynamic>> dataRows = rawRows
              .map((item) => Map<String, dynamic>.from(item as Map))
              .toList();

          final List<dynamic> rawExecRows = data['executiveRows'] ?? [];
          final List<Map<String, dynamic>> executiveRows = rawExecRows
              .map((item) => Map<String, dynamic>.from(item as Map))
              .toList();

          final Map<String, dynamic> rawColTotals = data['columnTotals'] ?? {};
          final Map<String, double> columnTotals =
              rawColTotals.map((key, value) {
            return MapEntry(key, (value as num).toDouble());
          });

          return {
            'dateText': dateText,
            'priceHeaders': priceHeaders,
            'couponHeaders': couponHeaders,
            'couponBookHeaders': couponBookHeaders,
            'focHeaders': focHeaders,
            'productHeaders': productHeaders,
            'dataRows': dataRows,
            'executiveRows': executiveRows,
            'columnTotals': columnTotals,
          };
        } else {
          debugPrint(
              "API Error: Success was false. Message: ${decoded["message"] ?? "unknown error"}");
        }
      } else {
        debugPrint(
            "API Error: Failed with status ${response.statusCode} - ${response.body}");
      }
    } on http.ClientException catch (e) {
      debugPrint(
          "Network ClientException in _prepareRegionSalesReportData: $e");
    } on FormatException catch (e) {
      debugPrint("JSON FormatException in _prepareRegionSalesReportData: $e");
    } catch (e, stack) {
      debugPrint("Unexpected Exception in _prepareRegionSalesReportData: $e");
      debugPrint("$stack");
    }
    return null;
  }

  List<Map<String, dynamic>> salesmanList = [];
  bool isLoadingSalesmen = false;

  Future<void> fetchSalesExecutives(String regionId, String query) async {
    try {
      isLoadingSalesmen = true;
      notifyListeners();

      final querySnapshot = await db
          .collection("CREDIT_SETTLEMENT")
          .where("REGION_ID", isEqualTo: regionId)
          .get();

      Map<String, Map<String, dynamic>> uniqueSalesmen = {};

      for (var doc in querySnapshot.docs) {
        final data = doc.data();
        final salesmanId = data['STAFF_ID'] ?? '';
        final salesmanName = data['STAFF_NAME'] ?? '';
        final staffJobRole = data['STAFF_JOB_ROLE'] ?? "";
        final routeRaw = data['ROUTE_NUMBER'];
        final route = (routeRaw is List && routeRaw.isNotEmpty)
            ? routeRaw.first.toString()
            : routeRaw?.toString() ?? '';

        if (salesmanName.toLowerCase().contains(query.toLowerCase())) {
          if (!uniqueSalesmen.containsKey(salesmanId)) {
            uniqueSalesmen[salesmanId] = {
              'id': salesmanId,
              'name': salesmanName,
              'route': route,
              'creditAmount': 0.0,
              'jobRole': staffJobRole,
            };
          }
        }
      }

      selectedSalesmanId = uniqueSalesmen.values.first['id'];
      salesmanList = uniqueSalesmen.values.toList();
      print("Salesman List: $salesmanList");
      // calculateSalesmanCredits();
      notifyListeners();
    } catch (e) {
      print('Error fetching sales executives: $e');
      salesmanList.clear();
    } finally {
      isLoadingSalesmen = false;
      notifyListeners();
    }
  }

  void calculatePendingAmount() {
    pendingAmount =
        selectedSalesmanCredit - (double.parse(recivedAmountController.text));
    notifyListeners();
  }

  Future<void> calculateSalesmanCredits(
    String userId,
    String routeNumber,
    String jobRole,
    String regionId,
  ) async {
    try {
      print(userId);
      print("adasdasdasdasdasdasdads");
      List results;

      // if (jobRole == "Sales Executive") {
      results = await Future.wait([
        db
            .collection("CASHIER_SETTLEMENT")
            .where('STAFF_ID', isEqualTo: userId)
            .aggregate(sum('PENDING_AMOUNT'))
            .get(),
        db
            .collection("CREDIT_SETTLEMENT")
            .where('STAFF_ID', isEqualTo: userId)
            .aggregate(sum('RECEIVED_AMOUNT'))
            .get(),
        db
            .collection("CASHIER_SETTLEMENT")
            .where('STAFF_ID', isEqualTo: userId)
            .aggregate(sum('SHORTAGE_TAKEN_FROM_EXCESS'))
            .get(),
      ]);

      final totalCreditQuery = results[0];
      final totalSettledQuery = results[1];
      final totalShortageTakenQuery = results[2];
      // Use tryParse-like approach for safety
      double totalCreditAmount =
          (totalCreditQuery.getSum('PENDING_AMOUNT') ?? 0).toDouble();
      double totalSettleAmount =
          (totalSettledQuery.getSum('RECEIVED_AMOUNT') ?? 0).toDouble();
      double totalShortageTaken =
          (totalShortageTakenQuery.getSum('SHORTAGE_TAKEN_FROM_EXCESS') ?? 0)
              .toDouble();
      print('Total Credit Amount: $totalCreditAmount');
      print('Total Settle Amount: $totalSettleAmount');

      selectedSalesmanCredit =
          totalCreditAmount - (totalSettleAmount + totalShortageTaken);
      print('Selected Salesman Credit: $selectedSalesmanCredit');

      notifyListeners();
    } catch (e, stack) {
      print("Error in calculateSalesmanCredits: $e");
      print(stack);
    }
  }

  Future<void> addCreditsettlementReport(String staffJobRole) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      print(selectedSalesmanId);
      // Ensure selectedSalesmanId exists in salesmanList
      final salesman = salesmanList.firstWhere(
        (element) => element['id'] == selectedSalesmanId,
        orElse: () => {}, // Handle case where salesman is not found
      );

      if (salesman == null) {
        print('Error: Salesman not found in the list.');
        return;
      }
      String salesmanRouteString = '';
      var routeData = salesmanList.firstWhere(
          (element) => element['id'] == selectedSalesmanId)['route'];
      if (routeData is List<dynamic>) {
        salesmanRouteString = routeData.join(', ');
      } else if (routeData is String) {
        salesmanRouteString = routeData;
      }

      final settlement = CreditSettlementModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        salesmanId: selectedSalesmanId,
        settlementDate: DateTime.now(),
        totalCredit: selectedSalesmanCredit,
        receivedAmount: double.parse(recivedAmountController.text),
        pendingAmount: pendingAmount,
        addedByDate: DateTime.now(),
        addedByName: prefs.getString('userName') ?? '',
        employeeId: prefs.getString('employeeId') ?? '',
        cashierId: prefs.getString('userId') ?? '',
        cashierPhone: prefs.getString('phoneNumber') ?? '',
        region: prefs.getString('region') ?? '',
        regionId: prefs.getString('regionId') ?? '',
        salesmanName: salesmanList.firstWhere(
            (element) => element['id'] == selectedSalesmanId)['name'],
        salesmanRoute: salesmanRouteString,
        staffType: '',
        excessAmount: 0.0,
      );

      await db.collection('CREDIT_SETTLEMENT').doc(settlement.id).set({
        ...settlement.toJson(),
        "ROUTE_NUMBER": salesmanList.firstWhere(
          (element) => element['id'] == selectedSalesmanId,
        )['route'],
        "STAFF_JOB_ROLE": staffJobRole,
        "IS_CREDIT_SETTLED": "YES",
      });

      // Update credit settlement status in bills
      await updateCreditSettlementStatus(
        prefs.getString('regionId') ?? '',
        selectedSalesmanId,
      );

      // Clear controllers after successful addition
      recivedAmountController.clear();
      selectedSalesmanId = '';
      selectedStaffJobRole = '';
      selectedSalesmanCredit = 0.0;
      pendingAmount = 0.0;

      notifyListeners();
    } catch (e) {
      print('Error adding credit settlement: $e');
    }
  }

  Future<void> addCreditsettlementReportForSe(
      String Route, String staffName, String staffJobRole) async {
    try {
      print('route........' + Route);
      final prefs = await SharedPreferences.getInstance();
      print('Selected Salesman ID: $selectedSalesmanId');

      Map<String, dynamic>? selectedSalesman;

      if (salesmanList.isNotEmpty) {
        try {
          selectedSalesman = salesmanList.firstWhere(
            (element) => element['id'] == selectedSalesmanId,
            orElse: () => <String, dynamic>{},
          );
        } catch (e) {
          print('Error finding salesman: $e');
          selectedSalesman = <String, dynamic>{};
        }
      }

      // If no salesman found or salesmanList is empty, try to get details from other sources
      String salesmanName = "";
      String salesmanRoute = "";

      if (selectedSalesman != null && selectedSalesman.isNotEmpty) {
        salesmanName = selectedSalesman['name'] ?? '';

        if (selectedSalesman.containsKey('route') &&
            selectedSalesman['route'] is List) {
          salesmanRoute =
              (selectedSalesman['route'] as List<dynamic>).join(', ');
        }
      } else {
        try {
          final salesmanDoc =
              await db.collection('STAFF').doc(selectedSalesmanId).get();
          if (salesmanDoc.exists) {
            final data = salesmanDoc.data() as Map<String, dynamic>;
            salesmanName = data['name'] ?? '';

            if (data.containsKey('route') && data['route'] is List) {
              salesmanRoute = (data['route'] as List<dynamic>).join(', ');
            }
          }
        } catch (e) {
          print('Error fetching salesman details: $e');
        }
      }
      final double receivedAmount =
          double.tryParse(recivedAmountController.text.trim()) ?? 0.0;

      final settlement = CreditSettlementModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        salesmanId: selectedSalesmanId,
        settlementDate: DateTime.now(),
        totalCredit: selectedSalesmanCredit,
        receivedAmount: receivedAmount,
        pendingAmount: pendingAmount,
        addedByDate: DateTime.now(),
        addedByName: prefs.getString('userName') ?? '',
        employeeId: prefs.getString('employeeId') ?? '',
        cashierId: prefs.getString('userId') ?? '',
        cashierPhone: prefs.getString('phoneNumber') ?? '',
        region: prefs.getString('region') ?? '',
        regionId: prefs.getString('regionId') ?? '',
        salesmanName: staffName,
        salesmanRoute: Route,
        staffType: '',
        excessAmount: 0.0,
      );

      // await db
      //     .collection('CREDIT_SETTLEMENT')
      //     .doc(settlement.id)
      //     .set(settlement.toJson());

      print('${settlement.id} Sttilment IDDD ');
      await db.collection('CREDIT_SETTLEMENT').doc(settlement.id).set({
        ...settlement.toJson(),
        "ROUTE_NUMBER": FieldValue.arrayUnion([Route]),
        "ROUTE_NO": int.tryParse(Route.toString()) ?? 0,

        /// Both cases added new field for fetch data (ROUTE_NUMBER have issue its some times List/String)
        "STAFF_JOB_ROLE": staffJobRole,
      });

      await updateCreditSettlementStatus(
        prefs.getString('regionId') ?? '',
        selectedSalesmanId,
      );

      recivedAmountController.clear();
      selectedSalesmanId = '';
      selectedStaffJobRole = '';
      selectedSalesmanCredit = 0.0;
      pendingAmount = 0.0;

      notifyListeners();
    } catch (e) {
      print('Error adding credit settlement: $e');
    }
  }

  Future<void> updateCreditSettlementStatus(
      String regionId, String salesmanId) async {
    try {
      final querySnapshot = await db
          .collection('BILLS')
          .where("REGION_ID", isEqualTo: regionId)
          .where('ADDED_BY_ID', isEqualTo: salesmanId)
          .where("CREDIT_SETTLEMENT_STATUS", isEqualTo: "Pending")
          .get();

      final batch = db.batch();
      for (var doc in querySnapshot.docs) {
        batch.update(doc.reference, {'CREDIT_SETTLEMENT_STATUS': 'Completed'});
      }
      await batch.commit();
    } catch (e) {
      print('Error updating credit settlement status: $e');
    }
  }

  Future<void> addSettilmentDetails(String Route, String staffName,
      String staffJobRole, String staffID) async {
    try {
      print('route........' + Route);
      final prefs = await SharedPreferences.getInstance();
      print('Selected Salesman ID: $staffID');

      Map<String, dynamic>? selectedSalesman;

      if (salesmanList.isNotEmpty) {
        try {
          selectedSalesman = salesmanList.firstWhere(
            (element) => element['id'] == staffID,
            orElse: () => <String, dynamic>{},
          );
        } catch (e) {
          print('Error finding salesman: $e');
          selectedSalesman = <String, dynamic>{};
        }
      }

      // If no salesman found or salesmanList is empty, try to get details from other sources
      String salesmanName = "";
      String salesmanRoute = "";

      if (selectedSalesman != null && selectedSalesman.isNotEmpty) {
        salesmanName = selectedSalesman['name'] ?? '';

        if (selectedSalesman.containsKey('route') &&
            selectedSalesman['route'] is List) {
          salesmanRoute =
              (selectedSalesman['route'] as List<dynamic>).join(', ');
        }
      } else {
        try {
          final salesmanDoc = await db.collection('STAFF').doc(staffID).get();
          if (salesmanDoc.exists) {
            final data = salesmanDoc.data() as Map<String, dynamic>;
            salesmanName = data['name'] ?? '';

            if (data.containsKey('route') && data['route'] is List) {
              salesmanRoute = (data['route'] as List<dynamic>).join(', ');
            }
          }
        } catch (e) {
          print('Error fetching salesman details: $e');
        }
      }
      final double receivedAmount = checkIsCreditSettlement().abs();
      final double pendingAmount =
          totalCreditAmountForStaff.abs() - receivedAmount;

      final settlement = CreditSettlementModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        salesmanId: staffID,
        settlementDate: DateTime.now(),
        totalCredit: totalCreditAmountForStaff.abs(),
        receivedAmount: receivedAmount,
        pendingAmount: pendingAmount,
        addedByDate: DateTime.now(),
        addedByName: prefs.getString('userName') ?? '',
        employeeId: prefs.getString('employeeId') ?? '',
        cashierId: prefs.getString('userId') ?? '',
        cashierPhone: prefs.getString('phoneNumber') ?? '',
        region: prefs.getString('region') ?? '',
        regionId: prefs.getString('regionId') ?? '',
        salesmanName: staffName,
        salesmanRoute: Route,
        staffType: '',
        excessAmount: 0.0,
      );

      // await db
      //     .collection('CREDIT_SETTLEMENT')
      //     .doc(settlement.id)
      //     .set(settlement.toJson());

      await db.collection('CREDIT_SETTLEMENT').doc(settlement.id).set({
        ...settlement.toJson(),
        "ROUTE_NUMBER": FieldValue.arrayUnion([Route]),
        "STAFF_JOB_ROLE": staffJobRole,
      });

      await updateCreditSettlementStatus(
        prefs.getString('regionId') ?? '',
        selectedSalesmanId,
      );

      recivedAmountController.clear();
      selectedSalesmanId = '';
      selectedStaffJobRole = '';
      selectedSalesmanCredit = 0.0;

      notifyListeners();
    } catch (e) {
      print('Error adding credit settlement: $e');
    }
  }

  String selectedRouteNo = "Select Route";

  List<String> routeByRegionList = [];

  void setSelectedRouteNo(String? routeNo) {
    selectedRouteNo = routeNo ?? "Select Route";
    filterSettlements();
    notifyListeners();
  }

  Future<void> setToRouteList() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String userRegion = prefs.getString('regionId').toString();
    routeByRegionList = await getRouteNumbersByRegion(userRegion);

    notifyListeners();
  }

  Future<List<String>> getRouteNumbersByRegion(String regionName) async {
    try {
      final QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo: regionName)
          .get();

      print("Found ${querySnapshot.docs.length} routes for region $regionName");

      List<String> routes = [];
      for (var doc in querySnapshot.docs) {
        String routeNo = doc['ROUTE_NO'] ?? "";
        routes.add(routeNo);
      }
      return routes;
    } catch (e) {
      print("Error fetching routes by region: $e");
      return [];
    }
  }

  List<CreditSettlementModel> creditSettlements = [];

  TextEditingController creditSearchController = TextEditingController();
  DateTime? filterStartDate;
  DateTime? filterEndDate;
  List<CreditSettlementModel> filteredSettlements = [];

  void filterSettlements() {
    final searchText = creditSearchController.text.toLowerCase().trim();

    filteredSettlements = creditSettlements.where((e) {
      final cashierName = e.addedByName?.toLowerCase() ?? '';
      final salesmanName = e.salesmanName?.toLowerCase() ?? '';
      final routeNo = e.salesmanRoute?.toLowerCase() ?? '';
      final salesmanId = e.salesmanId?.toLowerCase() ?? '';
      final date = e.addedByDate;

      // Search by cashier name, salesman name, route, or salesman ID
      final matchesName = searchText.isEmpty ||
          cashierName.contains(searchText) ||
          salesmanName.contains(searchText) ||
          routeNo.contains(searchText) ||
          salesmanId.contains(searchText);

      // Route dropdown filter
      final matchesRoute = selectedRouteNo == "Select Route" ||
          selectedRouteNo.isEmpty ||
          e.salesmanRoute == selectedRouteNo;

      DateTime dateOnly = DateTime(date.year, date.month, date.day);

      DateTime? startDate = filterStartDate != null
          ? DateTime(filterStartDate!.year, filterStartDate!.month,
              filterStartDate!.day)
          : null;

      DateTime? endDate = filterEndDate != null
          ? DateTime(
              filterEndDate!.year, filterEndDate!.month, filterEndDate!.day)
          : null;
      final matchesDate =
          (startDate == null || !dateOnly.isBefore(startDate)) &&
              (endDate == null || !dateOnly.isAfter(endDate));
      return matchesName && matchesRoute && matchesDate;
    }).toList();

    getCreditSettlementCardTotals();
    notifyListeners();
  }

  void setDateFilter(DateTime? start, DateTime? end) async {
    final prefs = await SharedPreferences.getInstance();
    final region = prefs.getString('regionId') ?? '';
    filterStartDate = start;
    filterEndDate = end;
    getCreditSettlementReport(region);
    filterSettlements();
  }

  void setDateFilterBM(DateTime? start, DateTime? end) async {
    final prefs = await SharedPreferences.getInstance();
    final region = prefs.getString('regionId') ?? '';
    filterStartDate = start;
    filterEndDate = end;
    getCreditSettlementReport(region, role: 'BM');
    filterSettlements();
  }

  void clearCouponReportFilter() {
    startCashierTransferDate = DateTime.now();
    endCashierTransferDate = DateTime.now();
    selectedReportTab = 'All';
    selectedReportCoupon = 'All';
    selectedReportStaff = 'All';
    notifyListeners();
  }

  void clearFilters() {
    creditSearchController.clear();
    // filterStartDate = null;
    // filterEndDate = null;

    final today = DateTime.now();
    filterStartDate = DateTime(today.year, today.month, today.day);
    filterEndDate = DateTime(today.year, today.month, today.day);
    filterSettlements();
    getCreditSettlementCardTotals(
      fromDate: filterStartDate,
      toDate: filterEndDate,
    ); // Add this line after clearing
  }

  void clearFiltersBM(String regionId) {
    creditSearchController.clear();
    // filterStartDate = null;
    // filterEndDate = null;

    final today = DateTime.now();
    filterStartDate = DateTime(today.year, today.month, today.day);
    filterEndDate = DateTime(today.year, today.month, today.day);
    filterSettlements();
    getCreditSettlementCardTotalsBM(
      fromDate: filterStartDate,
      toDate: filterEndDate,
      regionId: regionId,
    ); // Add this line after clearing
  }

  void setDefaultTodayDateCredit() {
    final today = DateTime.now();
    filterStartDate = DateTime(today.year, today.month, today.day);
    filterEndDate = DateTime(today.year, today.month, today.day);
  }

  // Future<void> getCreditSettlementReport(String regionId) async {
  //   try {
  //     isLoadingSettlements = true;
  //     notifyListeners();
  //
  //     final snapshot = await db
  //         .collection('CREDIT_SETTLEMENT')
  //         .where('REGION_ID', isEqualTo: regionId)
  //         .where('TYPE', isEqualTo: "SETTLED")
  //         .orderBy('SETTLEMENT_DATE', descending: true)
  //         .get();
  //
  //     creditSettlements = snapshot.docs.map((doc) {
  //       final data = doc.data() as Map<String, dynamic>;
  //       return CreditSettlementModel(
  //         id: doc.id,
  //         salesmanId: data['STAFF_ID'] ?? '',
  //         settlementDate: data['SETTLEMENT_DATE'] != null
  //             ? (data['SETTLEMENT_DATE'] as Timestamp).toDate()
  //             : DateTime.now(),
  //         totalCredit: (data['TOTAL_CREDIT'] ?? 0.0).toDouble(),
  //         receivedAmount: (data['RECEIVED_AMOUNT'] ?? 0.0).toDouble(),
  //         pendingAmount: (data['PENDING_AMOUNT'] ?? 0.0).toDouble(),
  //         addedByDate: data['ADDED_BY_DATE'] != null
  //             ? (data['ADDED_BY_DATE'] as Timestamp).toDate()
  //             : DateTime.now(),
  //         addedByName: data['ADDED_BY_NAME'] ?? '',
  //         employeeId: data['EMPLOYEE_ID'] ?? '',
  //         cashierId: data['CASHIER_ID'] ?? '',
  //         cashierPhone: data['CASHIER_PHONE'] ?? '',
  //         region: data['REGION'] ?? '',
  //         regionId: data['REGION_ID'] ?? '',
  //         salesmanName: data['STAFF_NAME'] ?? '',
  //         salesmanRoute: data['STAFF_ROUTE'] ?? '',
  //         staffType: data['STAFF_JOB_ROLE'] ?? '',
  //         excessAmount: (data['EXCESS_AMOUNT'] as num?)?.toDouble() ?? 0.0,
  //       );
  //     }).toList();
  //
  //     filteredSettlements = List.from(creditSettlements);
  //     calculateTotals();
  //
  //     notifyListeners();
  //   } catch (e) {
  //     print('Error fetching credit settlements: $e');
  //     creditSettlements = [];
  //     filteredSettlements = [];
  //   } finally {
  //     isLoadingSettlements = false;
  //     notifyListeners();
  //   }
  // }
  Future<void> getCreditSettlementReport(String regionId,
      {String? role}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCreditSettlementReport',
      customTag: role,
    );
    try {
      session.trackQuery(
          'CREDIT_SETTLEMENT', 'regionId: $regionId, role: $role');
      isLoadingSettlements = true;
      notifyListeners();
      print("====== START: getCreditSettlementReport ======");
      print("Role: $role | Region ID: $regionId");
      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

      List<QueryDocumentSnapshot> allDocs = [];

      if (filterStartDate != null && filterEndDate != null) {
        DateTime start = DateTime(filterStartDate!.year, filterStartDate!.month,
            filterStartDate!.day);
        DateTime end = DateTime(filterEndDate!.year, filterEndDate!.month,
            filterEndDate!.day, 23, 59, 59);

        String startStr = formatter.format(start);
        String endStr = formatter.format(end);

        print("Querying from: $startStr to $endStr");

        // Query 1: ADDED_BY_DATE stored as String
        Query stringQuery = db
            .collection('CREDIT_SETTLEMENT')
            .where('TYPE', isEqualTo: "SETTLED")
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

        // Query 2: ADDED_BY_DATE stored as Timestamp
        Query timestampQuery = db
            .collection('CREDIT_SETTLEMENT')
            .where('TYPE', isEqualTo: "SETTLED")
            .where('ADDED_BY_DATE',
                isGreaterThanOrEqualTo: Timestamp.fromDate(start))
            .where('ADDED_BY_DATE',
                isLessThanOrEqualTo: Timestamp.fromDate(end));

        if (regionId.isNotEmpty) {
          stringQuery = stringQuery.where('REGION_ID', isEqualTo: regionId);
          timestampQuery =
              timestampQuery.where('REGION_ID', isEqualTo: regionId);
        }

        final results = await Future.wait([
          stringQuery.get(),
          timestampQuery.get(),
        ]);

        allDocs = [...results[0].docs, ...results[1].docs];
        print(
            "String-type docs: ${results[0].docs.length}, Timestamp-type docs: ${results[1].docs.length}");
      } else {
        print("No date filter applied - fetching all");
        Query query = db
            .collection('CREDIT_SETTLEMENT')
            .where('TYPE', isEqualTo: "SETTLED");
        if (regionId.isNotEmpty) {
          query = query.where('REGION_ID', isEqualTo: regionId);
        }
        final snapshot = await query.get();
        allDocs = snapshot.docs;
      }

      print("Total docs fetched: ${allDocs.length}");

      creditSettlements = allDocs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;

        // Handle ADDED_BY_DATE being either a String or a Timestamp
        DateTime parsedAddedByDate;
        final rawDate = data['ADDED_BY_DATE'];
        if (rawDate is Timestamp) {
          parsedAddedByDate = rawDate.toDate();
        } else if (rawDate is String && rawDate.isNotEmpty) {
          try {
            parsedAddedByDate = formatter.parse(rawDate);
          } catch (_) {
            parsedAddedByDate = DateTime.now();
          }
        } else {
          parsedAddedByDate = DateTime.now();
        }

        return CreditSettlementModel(
          id: doc.id,
          salesmanId: data['STAFF_ID'] ?? '',
          settlementDate: data['SETTLEMENT_DATE'] != null
              ? (data['SETTLEMENT_DATE'] as Timestamp).toDate()
              : DateTime.now(),
          totalCredit: (data['TOTAL_CREDIT'] ?? 0.0).toDouble(),
          receivedAmount: (data['RECEIVED_AMOUNT'] ?? 0.0).toDouble(),
          pendingAmount: (data['PENDING_AMOUNT'] ?? 0.0).toDouble(),
          addedByDate: parsedAddedByDate,
          addedByName: data['ADDED_BY_NAME'] ?? '',
          employeeId: data['EMPLOYEE_ID'] ?? '',
          cashierId: data['CASHIER_ID'] ?? '',
          cashierPhone: data['CASHIER_PHONE'] ?? '',
          region: data['REGION'] ?? '',
          regionId: data['REGION_ID'] ?? '',
          salesmanName: data['STAFF_NAME'] ?? '',
          salesmanRoute: data['STAFF_ROUTE'] ?? '',
          staffType: data['STAFF_JOB_ROLE'] ?? '',
          excessAmount: (data['EXCESS_AMOUNT'] as num?)?.toDouble() ?? 0.0,
        );
      }).toList();

      // Sort client-side since we merged two queries (each already sorted, but merge breaks order)
      creditSettlements.sort((a, b) => b.addedByDate.compareTo(a.addedByDate));

      filteredSettlements = List.from(creditSettlements);

      if (role == "BM") {
        getCreditSettlementCardTotalsBM(
          fromDate: filterStartDate,
          toDate: filterEndDate,
          regionId: regionId,
        );
      } else {
        getCreditSettlementCardTotals(
          fromDate: filterStartDate,
          toDate: filterEndDate,
        );
      }

      notifyListeners();
    } catch (e, stack) {
      session.trackError(e.toString(), stack);
      print('Error fetching credit settlements: $e');
      print('Stack: $stack');
      creditSettlements = [];
      filteredSettlements = [];
    } finally {
      session.end();
      isLoadingSettlements = false;
      notifyListeners();
    }
  }

  /// For selected Staff
  Future<void> getSelectedStaffCreditSettlementReport(String staffId) async {
    try {
      isLoadingSettlements = true;
      notifyListeners();

      final snapshot = await db
          .collection('CREDIT_SETTLEMENT')
          .where('STAFF_ID', isEqualTo: staffId)
          .where('TYPE', isEqualTo: "SETTLED")
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();

      creditSettlements = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        print(data['STAFF_ID'].toString() + ' FLKMRKFRMJKF ' + staffId);
        return CreditSettlementModel(
          id: doc.id,
          salesmanId: data['STAFF_ID'] ?? staffId,
          settlementDate: data['SETTLEMENT_DATE'] != null
              ? (data['SETTLEMENT_DATE'] as Timestamp).toDate()
              : DateTime.now(),
          totalCredit: (data['TOTAL_CREDIT'] ?? 0.0).toDouble(),
          receivedAmount: (data['RECEIVED_AMOUNT'] ?? 0.0).toDouble(),
          pendingAmount: (data['PENDING_AMOUNT'] ?? 0.0).toDouble(),
          addedByDate: data['ADDED_BY_DATE'] != null
              ? (data['ADDED_BY_DATE'] as Timestamp).toDate()
              : DateTime.now(),
          addedByName: data['ADDED_BY_NAME'] ?? '',
          employeeId: data['EMPLOYEE_ID'] ?? '',
          cashierId: data['CASHIER_ID'] ?? '',
          cashierPhone: data['CASHIER_PHONE'] ?? '',
          region: data['REGION'] ?? '',
          regionId: data['REGION_ID'] ?? '',
          salesmanName: data['STAFF_NAME'] ?? '',
          salesmanRoute: data['STAFF_ROUTE'] ?? '',
          staffType: data['STAFF_JOB_ROLE'] ?? '',
          excessAmount: (data['EXCESS_AMOUNT'] as num?)?.toDouble() ?? 0.0,
        );
      }).toList();

      filteredSettlements = List.from(creditSettlements);
      getCreditSettlementCardTotals();

      notifyListeners();
    } catch (e) {
      print('Error fetching credit settlements: $e');
      creditSettlements = [];
      filteredSettlements = [];
    } finally {
      isLoadingSettlements = false;
      notifyListeners();
    }
  }

  Future<void> loadStaffCreditInfo(String staffId) async {
    print("Loading staff info for: $staffId");
    try {
      // Fetch the staff information from Firestore
      final staffDoc = await db.collection('STAFF_DETAILS').doc(staffId).get();

      if (staffDoc.exists && staffDoc.data() != null) {
        final staffData = staffDoc.data() as Map<String, dynamic>;

        // Set the selected staff information
        selectedSalesmanId = staffId;

        // Safely fetch route number (first element if available)
        final staffRoutes = (staffData['STAFF_ROUTE'] as List<dynamic>? ?? []);
        String routeNumber =
            staffRoutes.isNotEmpty ? staffRoutes.first.toString() : '';

        String regionId = staffData['STAFF_REGION_ID']?.toString() ?? '';
        String staffJobRole = staffData['STAFF_JOB_ROLE']?.toString() ?? '';

        // Put the staff in salesmanList for use in addCreditsettlementReport
        salesmanList = [
          {
            'id': staffId,
            'name': staffData['NAME']?.toString() ?? '',
            'route': routeNumber,
            'creditAmount': 0.0,
            'jobRole': staffJobRole,
            // Add other necessary fields here if required
          }
        ];

        // Debug prints
        print("Region ID: $regionId");
        print("Staff Job Roledasdasd: $staffJobRole");

        // Calculate the staff's credit
        await calculateSalesmanCredits(
            staffId, routeNumber, staffJobRole, regionId);
      } else {
        print('Staff not found with ID: $staffId');
        selectedSalesmanCredit = 0.0;
      }

      notifyListeners();
    } catch (e, stack) {
      print('Error loading staff credit info: $e');
      print(stack);
      selectedSalesmanCredit = 0.0;
      notifyListeners();
    }
  }

  double totalCreditAmount = 0.0;
  double totalReceivedAmount = 0.0;
  double totalPendingAmount = 0.0;

  void calculateTotals() {
    totalCreditAmount = 0.0;
    totalReceivedAmount = 0.0;
    totalPendingAmount = 0.0;

    for (var settlement in filteredSettlements) {
      totalCreditAmount += settlement.totalCredit;
      totalReceivedAmount += settlement.receivedAmount;
      totalPendingAmount += settlement.pendingAmount;
    }
    notifyListeners();
  }

  double todayCreditAmountOneDayBack = 0.0;
  Future<void> getCreditSettlementCardTotals({
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cashierId = prefs.getString('userId') ?? "Unknown";
      print("cashiezxzxzxzrIasdsd....................." + cashierId);

      totalCreditAmountForStaff = 0;
      excessAmountSub = 0;

      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

      // Card 1 & Today Credit — CREDIT_SETTLEMENT, CASHIER_ID filter
      Query creditQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId);

      // Card 2 (Amount Paid) — IS_CREDIT_SETTLED = YES, RECEIVED_AMOUNT
      Query settledQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId)
          .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

      // === NEW: Today Credit — one day before selected start date ===
      Query todayCreditQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId);

      // NEW query — CASHIER_SETTLEMENT, same cashierId
      Query cashierSettlementQuery = db
          .collection("CASHIER_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId);

      // Card 3 Balance — previous day fetch (same logic as todayCreditQuery)
      Query balanceCreditQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId);

      Query balanceSettledQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId)
          .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

      Query balanceCashierQuery = db
          .collection("CASHIER_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId);

      if (fromDate != null && toDate != null) {
        DateTime start = DateTime(fromDate.year, fromDate.month, fromDate.day);
        DateTime end =
            DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);

        // === NEW: previous day = start - 1, end at 23:59:59 ===
        DateTime prevDayEnd =
            DateTime(start.year, start.month, start.day - 1, 23, 59, 59);
        String prevDayEndStr = formatter.format(prevDayEnd);
        print("Today Credit fetching up to: $prevDayEndStr");

        String startStr = formatter.format(start);
        String endStr = formatter.format(end);

        print("Querying from: $startStr to $endStr");

        // Card 1 — string date filter (same as before)
        creditQuery = creditQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

        // Card 2 — Timestamp date filter (new db ADDED_BY_DATE is Timestamp)
        settledQuery = settledQuery
            .where('ADDED_BY_DATE',
                isGreaterThanOrEqualTo: Timestamp.fromDate(start))
            .where('ADDED_BY_DATE',
                isLessThanOrEqualTo: Timestamp.fromDate(end));

        todayCreditQuery = todayCreditQuery.where('ADDED_BY_DATE',
            isLessThanOrEqualTo: prevDayEndStr);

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
          // today date — balance fetch all, no date filter
          print("Balance: today date, fetch all");
          balanceCreditQuery = db
              .collection("CREDIT_SETTLEMENT")
              .where('CASHIER_ID', isEqualTo: cashierId);

          balanceSettledQuery = db
              .collection("CREDIT_SETTLEMENT")
              .where('CASHIER_ID', isEqualTo: cashierId)
              .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

          balanceCashierQuery = db
              .collection("CASHIER_SETTLEMENT")
              .where('CASHIER_ID', isEqualTo: cashierId);
        } else {
          print("Balance: else fetch alll.");
          // other date — balance filter apply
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
        print('elseeeeeeeeeeeeeeeeeeeeeeeeeeee');
        print("No date filter applied - fetching all");
      }

      final results = await Future.wait([
        creditQuery.aggregate(sum('CREDIT_AMOUNT')).get(), // Card 1
        settledQuery.aggregate(sum('RECEIVED_AMOUNT')).get(), // Card 2
        todayCreditQuery
            .aggregate(sum('CREDIT_AMOUNT'))
            .get(), // for one day back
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
          totalTodayCreditQuery.getSum('CREDIT_AMOUNT') ?? 0; // NEW
      double cashierSettlementAmt =
          totalCashierSettlementQuery.getSum('CREDIT_SETTLEMENT_AMOUNT') ??
              0; // NEW

      double balanceCreditAmt =
          balanceCreditResult.getSum('CREDIT_AMOUNT') ?? 0;
      double balanceSettledAmt =
          balanceSettledResult.getSum('RECEIVED_AMOUNT') ?? 0;
      double balanceCashierAmt =
          balanceCashierResult.getSum('CREDIT_SETTLEMENT_AMOUNT') ?? 0;

      print(totalSettleAmount.toString() + ' sdfasfasfsfsddfsdfds ');
      print(fetchedCreditAmt.toString() + ' edfssdfsd ');

      // Card -  Total Credit Amount
      totalCreditAmount = fetchedCreditAmt;

      // Card -  Amount Paid
      totalReceivedAmount = totalSettleAmount + cashierSettlementAmt;

      // Card 3 - Total Credit Balance
      totalPendingAmount =
          (balanceCreditAmt - balanceSettledAmt - balanceCashierAmt)
              .clamp(0, double.infinity);

      print('fetchedCreditAmt: $fetchedCreditAmt');
      print('totalSettleAmount: $totalSettleAmount');
      print('cashierSettlementAmt: $cashierSettlementAmt');
      print(
          'calculation: $fetchedCreditAmt - $totalSettleAmount - $cashierSettlementAmt = ${fetchedCreditAmt - totalSettleAmount - cashierSettlementAmt}');

      print('fetchedCreditAmtNewwww: $balanceCreditAmt');
      print('totalSettleAmountnewwwwwwwwwwwwww: $balanceSettledAmt');
      print('cashierSettlementAmtnewwwwwwww: $balanceCashierAmt');

      /// for one day back - Today credit
      todayCreditAmountOneDayBack = fetchedTodayCredit;

      print(totalCreditAmountForStaff.toString() + ' FIJRNFJRRNF ');
      notifyListeners();
    } catch (e, stack) {
      print('Error in getCardTotals: $e');
      print('STACK: $stack');
      totalCreditAmount = 0.0;
      totalReceivedAmount = 0.0;
      totalPendingAmount = 0.0;
      totalCreditAmountForStaff = 0;
      excessAmountSub = 0;
      todayCreditAmountOneDayBack = 0;
      dbExcessAmount = 0;
      notifyListeners();
    }
  }

  Future<void> getCreditSettlementCardTotalsBM({
    DateTime? fromDate,
    DateTime? toDate,
    String? regionId,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // print("cregionfsdfsdfsdf...................." + regionId);

      totalCreditAmountForStaff = 0;
      excessAmountSub = 0;

      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

      // Card 1 & Today Credit — CREDIT_SETTLEMENT, CASHIER_ID filter
      Query creditQuery = db.collection("CREDIT_SETTLEMENT");

      // Card 2 (Amount Paid) — IS_CREDIT_SETTLED = YES, RECEIVED_AMOUNT
      Query settledQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

      // === NEW: Today Credit — one day before selected start date ===
      Query todayCreditQuery = db.collection("CREDIT_SETTLEMENT");

      // NEW query — CASHIER_SETTLEMENT, same cashierId
      Query cashierSettlementQuery = db.collection("CASHIER_SETTLEMENT");

      // Card 3 Balance — previous day fetch (same logic as todayCreditQuery)
      Query balanceCreditQuery = db.collection("CREDIT_SETTLEMENT");

      Query balanceSettledQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

      Query balanceCashierQuery = db.collection("CASHIER_SETTLEMENT");

      if (regionId != null && regionId.isNotEmpty) {
        creditQuery = creditQuery.where('REGION_ID', isEqualTo: regionId);
        settledQuery = settledQuery.where('REGION_ID', isEqualTo: regionId);
        todayCreditQuery =
            todayCreditQuery.where('REGION_ID', isEqualTo: regionId);
        cashierSettlementQuery =
            cashierSettlementQuery.where('REGION_ID', isEqualTo: regionId);
        balanceCreditQuery =
            balanceCreditQuery.where('REGION_ID', isEqualTo: regionId);
        balanceSettledQuery =
            balanceSettledQuery.where('REGION_ID', isEqualTo: regionId);
        balanceCashierQuery =
            balanceCashierQuery.where('REGION_ID', isEqualTo: regionId);
      }

      if (fromDate != null && toDate != null) {
        DateTime start = DateTime(fromDate.year, fromDate.month, fromDate.day);
        DateTime end =
            DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);

        // === NEW: previous day = start - 1, end at 23:59:59 ===
        DateTime prevDayEnd =
            DateTime(start.year, start.month, start.day - 1, 23, 59, 59);
        String prevDayEndStr = formatter.format(prevDayEnd);
        print("Today Credit fetching up to: $prevDayEndStr");

        String startStr = formatter.format(start);
        String endStr = formatter.format(end);

        print("Querying from: $startStr to $endStr");

        // Card 1 — string date filter (same as before)
        creditQuery = creditQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

        // Card 2 — Timestamp date filter (new db ADDED_BY_DATE is Timestamp)
        settledQuery = settledQuery
            .where('ADDED_BY_DATE',
                isGreaterThanOrEqualTo: Timestamp.fromDate(start))
            .where('ADDED_BY_DATE',
                isLessThanOrEqualTo: Timestamp.fromDate(end));

        todayCreditQuery = todayCreditQuery.where('ADDED_BY_DATE',
            isLessThanOrEqualTo: prevDayEndStr);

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
          // today date — balance fetch all, no date filter
          print("Balance: today date, fetch all");
          balanceCreditQuery = db.collection("CREDIT_SETTLEMENT");

          balanceSettledQuery = db
              .collection("CREDIT_SETTLEMENT")
              .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

          balanceCashierQuery = db.collection("CASHIER_SETTLEMENT");

          if (regionId != null && regionId.isNotEmpty) {
            balanceCreditQuery =
                balanceCreditQuery.where('REGION_ID', isEqualTo: regionId);
            balanceSettledQuery =
                balanceSettledQuery.where('REGION_ID', isEqualTo: regionId);
            balanceCashierQuery =
                balanceCashierQuery.where('REGION_ID', isEqualTo: regionId);
          }
        } else {
          print("Balance: else fetch alll.");
          // other date — balance filter apply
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
        print('elseeeeeeeeeeeeeeeeeeeeeeeeeeee');
        print("No date filter applied - fetching all");
      }

      final results = await Future.wait([
        creditQuery.aggregate(sum('CREDIT_AMOUNT')).get(), // Card 1
        settledQuery.aggregate(sum('RECEIVED_AMOUNT')).get(), // Card 2
        todayCreditQuery
            .aggregate(sum('CREDIT_AMOUNT'))
            .get(), // for one day back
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
          totalTodayCreditQuery.getSum('CREDIT_AMOUNT') ?? 0; // NEW
      double cashierSettlementAmt =
          totalCashierSettlementQuery.getSum('CREDIT_SETTLEMENT_AMOUNT') ??
              0; // NEW

      double balanceCreditAmt =
          balanceCreditResult.getSum('CREDIT_AMOUNT') ?? 0;
      double balanceSettledAmt =
          balanceSettledResult.getSum('RECEIVED_AMOUNT') ?? 0;
      double balanceCashierAmt =
          balanceCashierResult.getSum('CREDIT_SETTLEMENT_AMOUNT') ?? 0;

      print(totalSettleAmount.toString() + ' sdfasfasfsfsddfsdfds ');
      print(fetchedCreditAmt.toString() + ' edfssdfsd ');

      // Card -  Total Credit Amount
      totalCreditAmount = fetchedCreditAmt;

      // Card -  Amount Paid
      totalReceivedAmount = totalSettleAmount + cashierSettlementAmt;

      // Card 3 - Total Credit Balance
      totalPendingAmount =
          (balanceCreditAmt - balanceSettledAmt - balanceCashierAmt)
              .clamp(0, double.infinity);

      print('fetchedCreditAmt: $fetchedCreditAmt');
      print('totalSettleAmount: $totalSettleAmount');
      print('cashierSettlementAmt: $cashierSettlementAmt');
      print(
          'calculation: $fetchedCreditAmt - $totalSettleAmount - $cashierSettlementAmt = ${fetchedCreditAmt - totalSettleAmount - cashierSettlementAmt}');

      print('fetchedCreditAmtNewwww: $balanceCreditAmt');
      print('totalSettleAmountnewwwwwwwwwwwwww: $balanceSettledAmt');
      print('cashierSettlementAmtnewwwwwwww: $balanceCashierAmt');

      /// for one day back - Today credit
      todayCreditAmountOneDayBack = fetchedTodayCredit;

      print(totalCreditAmountForStaff.toString() + ' FIJRNFJRRNF ');
      notifyListeners();
    } catch (e, stack) {
      print('Error in getCardTotals: $e');
      print('STACK: $stack');
      totalCreditAmount = 0.0;
      totalReceivedAmount = 0.0;
      totalPendingAmount = 0.0;
      totalCreditAmountForStaff = 0;
      excessAmountSub = 0;
      todayCreditAmountOneDayBack = 0;
      dbExcessAmount = 0;
      notifyListeners();
    }
  }

//   Future<void> downloadFilteredSettlementsAsPDF() async {
//   final pdf = pw.Document();
//
//   pdf.addPage(pw.Page(
//     build: (context) {
//       return pw.Column(children: [
//         pw.Text(
//           'Credit Settlement Report',
//           style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
//         ),
//         pw.SizedBox(height: 10),
//         pw.Text(filterStartDate != null
//             ? '${DateFormat('dd/MM/yyyy').format(filterStartDate!)} - ${DateFormat('dd/MM/yyyy').format(filterEndDate!)}'
//             : 'All Dates'),
//         pw.SizedBox(height: 20),
//         pw.Table(
//           border: pw.TableBorder.all(),
//           children: [
//             pw.TableRow(
//               children: [
//                 pw.Text('Date'),
//                 pw.Text('Cashier'),
//                 pw.Text('Route'),
//                 pw.Text('Salesman'),
//                 pw.Text('Credit Amount'),
//                 pw.Text('Amount Paid'),
//                 pw.Text('Balance'),
//               ],
//             ),
//             ...filteredSettlements.map((settlement) => pw.TableRow(
//                   children: [
//                     pw.Text(DateFormat('dd/MM/yyyy').format(settlement.settlementDate)),
//                     pw.Text(settlement.addedByName),
//                     pw.Text(settlement.salesmanRoute),
//                     pw.Text(settlement.salesmanName),
//                     pw.Text('${NumberFormat("#,##0.00").format(settlement.totalCredit)} AED'),
//                     pw.Text('${NumberFormat("#,##0.00").format(settlement.receivedAmount)} AED'),
//                     pw.Text('${NumberFormat("#,##0.00").format(settlement.pendingAmount)} AED'),
//                   ],
//                 )),
//           ],
//         ),
//       ]);
//     },
//   ));
//
//   try {
//     final bytes = await pdf.save();
//     // Save and download logic for web
//     if (kIsWeb) {
//       final blob = html.Blob([bytes], 'application/pdf');
//       final url = html.Url.createObjectUrlFromBlob(blob);
//       final anchor = html.AnchorElement(href: url)
//         ..setAttribute("download", "CreditSettlement.pdf")
//         ..click();
//       html.Url.revokeObjectUrl(url);
//     }
//
//   } catch (e) {
//     print('Error generating PDF: $e');
//   }
// }
  Future<void> downloadFilteredSettlementsAsPDF() async {
    final pdf = pw.Document();

    pdf.addPage(pw.Page(
      build: (context) {
        return pw.Column(children: [
          pw.Text(
            'Credit Settlement Report',
            style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.Text(
              filterStartDate != null
                  ? '${DateFormat('dd/MM/yyyy').format(filterStartDate!)} - ${DateFormat('dd/MM/yyyy').format(filterEndDate!)}'
                  : 'All Dates',
              style: pw.TextStyle(fontSize: 12)),
          pw.SizedBox(height: 15),
          pw.Table(
            border: pw.TableBorder.all(),
            columnWidths: {
              0: pw.FlexColumnWidth(0.8), // Sl No
              1: pw.FlexColumnWidth(1.5), // Date
              2: pw.FlexColumnWidth(1.2), // Time
              3: pw.FlexColumnWidth(1.5), // Cashier
              4: pw.FlexColumnWidth(0.8), // Route
              5: pw.FlexColumnWidth(1.5), // Salesman
              6: pw.FlexColumnWidth(1.8), // Credit Amount
              7: pw.FlexColumnWidth(1.8), // Amount Paid
              8: pw.FlexColumnWidth(1.8), // Credit Balance
            },
            children: [
              pw.TableRow(
                children: [
                  pw.Container(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text('Sl No',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text('Date',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text('Time',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text('Cashier',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text('Route',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text('Salesman',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text('Credit Amount',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text('Amount Paid',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text('Credit Balance',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                ],
              ),
              ...filteredSettlements.asMap().entries.map((entry) {
                int index = entry.key;
                var settlement = entry.value;
                return pw.TableRow(
                  children: [
                    pw.Container(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text('${index + 1}',
                          style: pw.TextStyle(fontSize: 7)), // Sl No
                    ),
                    pw.Container(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text(
                          DateFormat('dd/MM/yyyy')
                              .format(settlement.settlementDate),
                          style: pw.TextStyle(fontSize: 7)), // Date
                    ),
                    pw.Container(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text(
                          DateFormat('hh:mm a')
                              .format(settlement.settlementDate),
                          style: pw.TextStyle(fontSize: 7)), // Time
                    ),
                    pw.Container(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text(settlement.addedByName,
                          style: pw.TextStyle(fontSize: 7)), // Cashier
                    ),
                    pw.Container(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text(settlement.salesmanRoute,
                          style: pw.TextStyle(fontSize: 7)), // Route
                    ),
                    pw.Container(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text(settlement.salesmanName,
                          style: pw.TextStyle(fontSize: 7)), // Salesman
                    ),
                    pw.Container(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text(
                          '${NumberFormat("#,##0.00").format(settlement.totalCredit)} AED',
                          style: pw.TextStyle(fontSize: 7)), // Credit Amount
                    ),
                    pw.Container(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text(
                          '${NumberFormat("#,##0.00").format(settlement.receivedAmount)} AED',
                          style: pw.TextStyle(fontSize: 7)), // Amount Paid
                    ),
                    pw.Container(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text(
                          '${NumberFormat("#,##0.00").format(settlement.pendingAmount)} AED',
                          style: pw.TextStyle(fontSize: 7)), // Credit Balance
                    ),
                  ],
                );
              }).toList(),
            ],
          ),
        ]);
      },
    ));

    try {
      final bytes = await pdf.save();
      // Save and download logic for web
      // if (kIsWeb) {
      //   final blob = html.Blob([bytes], 'application/pdf');
      //   final url = html.Url.createObjectUrlFromBlob(blob);
      //   final anchor = html.AnchorElement(href: url)
      //     ..setAttribute("download", "CreditSettlement.pdf")
      //     ..click();
      //   html.Url.revokeObjectUrl(url);
      // }
    } catch (e) {
      print('Error generating PDF: $e');
    }
  }

  Future<void> downloadFilteredSettlementsAsExcel() async {
    final excel = Excel.createExcel(); // Create without default sheet

    final customSheet = excel['Sheet1'];

    // Title row
    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Credit Settlement Report';

    // Date filter row
    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
        .value = filterStartDate !=
            null
        ? '${DateFormat('dd/MM/yyyy').format(filterStartDate!)} - ${DateFormat('dd/MM/yyyy').format(filterEndDate!)}'
        : 'All Dates';

    // Header row
    final headers = [
      'Date',
      'Cashier',
      'Route',
      'Salesman',
      'Credit Amount',
      'Amount Paid',
      'Balance'
    ];
    for (var i = 0; i < headers.length; i++) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];
    }

    // Data rows
    var row = 4;
    for (var settlement in filteredSettlements) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = DateFormat('dd/MM/yyyy').format(settlement.settlementDate);
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = settlement.addedByName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = settlement.salesmanRoute;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = settlement.salesmanName;
      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
              .value =
          '${NumberFormat("#,##0.00").format(settlement.totalCredit)} AED';
      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
              .value =
          '${NumberFormat("#,##0.00").format(settlement.receivedAmount)} AED';
      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
              .value =
          '${NumberFormat("#,##0.00").format(settlement.pendingAmount)} AED';
      row++;
    }

    try {
      final bytes = excel.save();
      // if (kIsWeb && bytes != null) {
      //   final blob = html.Blob([
      //     bytes
      //   ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
      //   final url = html.Url.createObjectUrlFromBlob(blob);
      //   final anchor = html.AnchorElement(href: url)
      //     ..setAttribute("download", "credit_settlements.xlsx")
      //     ..click();
      //   html.Url.revokeObjectUrl(url);
      // }
    } catch (e) {
      print('Error generating Excel: $e');
    }
  }

  TextEditingController receiveAmountCt = TextEditingController();
  double salesPendingAmount = 0;
  clearSettlementControllers() {
    salesPendingAmount = 0;
    receiveAmountCt.clear();
    // salesPendingAmount=totalSalesByCashAmount;
    notifyListeners();
  }

  void updatePendingAmountAfterFetch() {
    salesPendingAmount = totalSalesByCashAmount;
    notifyListeners();
  }

  // void calculateDailySettlementPendingAmount(double payableAmount, String enterAmount) {
  //   final parsedAmount = double.tryParse(enterAmount.trim());
  //   if (parsedAmount == null || parsedAmount > totalSalesByCashAmount) {
  //     salesPendingAmount = payableAmount;
  //   } else {
  //     salesPendingAmount = payableAmount - parsedAmount;
  //   }
  //
  //   notifyListeners();
  // }
  void calculateDailySettlementPendingAmount(String enterAmount) {
    final parsedAmount = double.tryParse(enterAmount.trim());

    final double receivableAmount =
        (totalSalesByCashAmount + shortageAmount) - depositReturnedAmount.abs();

    // if (parsedAmount == null || parsedAmount > receivableAmount) {
    if (parsedAmount == null) {
      salesPendingAmount = receivableAmount;
    } else {
      final double difference = receivableAmount - parsedAmount;
      salesPendingAmount = difference >= 0 ? difference : 0;
    }

    notifyListeners();
  }

  void calculateExcessAmount(String enterAmount) {
    final parsedAmount = double.tryParse(enterAmount.trim()) ?? 0.0;

    final double cashAmount =
        (totalSalesByCashAmount + couponReceivedCash + shortageAmount) -
            depositReturnedAmount.abs() -
            cashExcessTransferAmount +
            cardExcessTransferAmount;

    final double creditAmount = totalCreditAmountForStaff.abs();
    final double totalReceivable = cashAmount + creditAmount;

    newExcessAmount =
        parsedAmount > totalReceivable ? parsedAmount - totalReceivable : 0.0;

    excessAmountSub = dbExcessAmount + newExcessAmount;
    if (parsedAmount < cashAmount && dbExcessAmount > 0) {
      shortageFromExcess = cashAmount - parsedAmount;
      excessAmountSub = dbExcessAmount - shortageFromExcess;
    } else {
      shortageFromExcess = 0.0;
    }
    notifyListeners();
  }

  double checkIsCreditSettlement() {
    // Safely parse the received amount text
    final double receivedAmount =
        double.tryParse(receiveAmountCt.text.trim()) ?? 0.0;

    // Compute total receivable (cash sales + shortage - returned deposit)
    final double receivableAmount =
        (totalSalesByCashAmount + shortageAmount) - depositReturnedAmount.abs();

    // Calculate the difference
    final double difference = receivableAmount - receivedAmount;
    if (difference.abs() > totalCreditAmountForStaff.abs()) {
      return -totalCreditAmountForStaff.abs();
    }
    return difference;
  }

  double totalCreditAmountForStaff = 0;
  fetchCreditAmount(String staffId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCreditAmount',
    );
    try {
      print("stafId....................." + staffId);
      totalCreditAmountForStaff = 0;
      excessAmountSub = 0;
      session.trackQuery('CREDIT_SETTLEMENT', 'STAFF_ID: $staffId');
      final results = await Future.wait([
        db
            .collection("CREDIT_SETTLEMENT")
            .where('TYPE', isEqualTo: "CREDIT")
            .where('STAFF_ID', isEqualTo: staffId)
            .aggregate(sum('CREDIT_AMOUNT'))
            .get(),
        db
            .collection("CREDIT_SETTLEMENT")
            .where('TYPE', isEqualTo: "SETTLED")
            .where('STAFF_ID', isEqualTo: staffId)
            .aggregate(sum('RECEIVED_AMOUNT'))
            .get(),
        db
            .collection("CASHIER_SETTLEMENT")
            .where('STAFF_ID', isEqualTo: staffId)
            .aggregate(sum('EXCESS_AMOUNT'))
            .get(),
        db
            .collection("CASHIER_SETTLEMENT")
            .where('STAFF_ID', isEqualTo: staffId)
            .aggregate(sum('SHORTAGE_TAKEN_FROM_EXCESS'))
            .get(),
      ]);
      final totalCreditQuery = results[0] as AggregateQuerySnapshot;
      final totalSettledQuery = results[1] as AggregateQuerySnapshot;
      final totalExcessQuery = results[2] as AggregateQuerySnapshot;
      final totalShortageTakenQuery = results[3] as AggregateQuerySnapshot;
      double totalCreditAmount = totalCreditQuery.getSum('CREDIT_AMOUNT') ?? 0;
      double totalSettleAmount =
          totalSettledQuery.getSum('RECEIVED_AMOUNT') ?? 0;
      double totalExcessAmount = totalExcessQuery.getSum('EXCESS_AMOUNT') ?? 0;
      double totalShortageTaken =
          totalShortageTakenQuery.getSum('SHORTAGE_TAKEN_FROM_EXCESS') ?? 0;
      excessAmountSub = totalExcessAmount - totalShortageTaken;
      dbExcessAmount = totalExcessAmount - totalShortageTaken;
      print(excessAmountSub.toString() + ' FJRNFJRRNasdasdasdadaF ');
      totalCreditAmountForStaff = totalCreditAmount - totalSettleAmount;
      print(totalCreditAmountForStaff.toString() + ' FIJRNFJRRNF ');
      notifyListeners();
    } catch (e, stackTrace) {
      session.trackError(e.toString(), stackTrace);
    } finally {
      session.end();
    }
  }

  fetchCreditAmountRouteWise(String routeNo) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCreditAmountRouteWise',
      customTag: routeNo,
    );
    try {
      print("RouteID....................." + routeNo);
      totalCreditAmountForStaff = 0;
      excessAmountSub = 0;
      session.trackQuery('CREDIT_SETTLEMENT', 'routeNo: $routeNo');
      final results = await Future.wait([
        db
            .collection("CREDIT_SETTLEMENT")
            .where('TYPE', isEqualTo: "CREDIT")
            .where('ROUTE_NUMBER', arrayContains: routeNo)
            .aggregate(sum('CREDIT_AMOUNT'))
            .get(),
        db
            .collection("CREDIT_SETTLEMENT")
            .where('TYPE', isEqualTo: "SETTLED")
            .where('ROUTE_NUMBER', arrayContains: routeNo)
            .aggregate(sum('RECEIVED_AMOUNT'))
            .get(),
        db
            .collection("CASHIER_SETTLEMENT")
            .where('ROUTE_NUMBER', arrayContains: routeNo)
            .aggregate(sum('EXCESS_AMOUNT'))
            .get(),
        db
            .collection("CASHIER_SETTLEMENT")
            .where('ROUTE_NUMBER', arrayContains: routeNo)
            .aggregate(sum('SHORTAGE_TAKEN_FROM_EXCESS'))
            .get(),
      ]);
      final totalCreditQuery = results[0] as AggregateQuerySnapshot;
      final totalSettledQuery = results[1] as AggregateQuerySnapshot;
      final totalExcessQuery = results[2] as AggregateQuerySnapshot;
      final totalShortageTakenQuery = results[3] as AggregateQuerySnapshot;
      double totalCreditAmount = totalCreditQuery.getSum('CREDIT_AMOUNT') ?? 0;
      double totalSettleAmount =
          totalSettledQuery.getSum('RECEIVED_AMOUNT') ?? 0;
      double totalExcessAmount = totalExcessQuery.getSum('EXCESS_AMOUNT') ?? 0;
      double totalShortageTaken =
          totalShortageTakenQuery.getSum('SHORTAGE_TAKEN_FROM_EXCESS') ?? 0;
      excessAmountSub = totalExcessAmount - totalShortageTaken;
      dbExcessAmount = totalExcessAmount - totalShortageTaken;
      totalCreditAmountForStaff = totalCreditAmount - totalSettleAmount;
      notifyListeners();
    } catch (e, stackTrace) {
      session.trackError(e.toString(), stackTrace);
    } finally {
      session.end();
    }
  }

  bool isLoadingDailySettlement = false;
  notifyLoader(bool value) {
    isLoadingDailySettlement = value;
    notifyListeners();
  }

  final ValueNotifier<int> selectedIndexNotifier = ValueNotifier<int>(0);
  notifySelectedSearchTab(int index) {
    selectedIndexNotifier.value = index;
    notifyListeners();
  }

  double excessAmountSub = 0.0;
  double shortageFromExcess = 0.0;
  double newExcessAmount = 0.0;
  double dbExcessAmount = 0.0;
  Future<void> addDailySettlement(
    BuildContext context,
    SearchRouteAndSEModel item,
    double salesByCash,
    double salesByCard,
    double penaltyAmount,
    int salesByCashCount,
    int salesByCardCount,
    int penaltyCount,
    double receivedAmount,
    DateTime now,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addDailySettlement',
      customTag: item.searchType,
    );
    try {
      session.trackWrite(
          'CASHIER_SETTLEMENT', 'addDailySettlement for $searchStaffId');
      notifyLoader(true);
      print("Adding daily settlement for staff ID: $searchStaffId");
      final DateTime actualNow = DateTime.now();

      final DateTime settlementDateTime = DateTime(
        now.year,
        now.month,
        now.day,
        actualNow.hour,
        actualNow.minute,
        actualNow.second,
      );
      DateTime firstDate = DateTime(settlementDateTime.year,
          settlementDateTime.month, settlementDateTime.day);
      DateTime endDate = DateTime(settlementDateTime.year,
          settlementDateTime.month, settlementDateTime.day, 23, 59, 59, 999);

      final currentDate = DateFormat('dd/MM/yyyy').format(settlementDateTime);
      final currentTime = DateFormat('hh:mm a').format(settlementDateTime);
      final millisEpoch = settlementDateTime.millisecondsSinceEpoch.toString();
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

      String addedDate = "${settlementDateTime.year}-"
          "${settlementDateTime.month.toString().padLeft(2, '0')}-"
          "${settlementDateTime.day.toString().padLeft(2, '0')} "
          "${settlementDateTime.hour.toString().padLeft(2, '0')}:"
          "${settlementDateTime.minute.toString().padLeft(2, '0')}:"
          "${settlementDateTime.second.toString().padLeft(2, '0')}";

      final prefs = await SharedPreferences.getInstance();
      final cashierName = prefs.getString('userName') ?? "Unknown";
      final cashierId = prefs.getString('userId') ?? "Unknown";
      final cashierPhone = prefs.getString('phoneNumber') ?? "Unknown";

      double receivableAmount = totalSalesByCashAmount +
          (shortageAmount - depositReturnedAmount.abs());

      if (shortageFromExcess > 0) {
        receivedAmount = receivableAmount;
      }
      final baseData = {
        'DOC_ID': searchStaffId,
        'CREDIT_LIMIT': searchStaffCreditLimit,
        'ROUTE_NUMBER': item.routeNumber,
        'ROUTE_NO': (item.routeNumber != null && item.routeNumber.isNotEmpty)
            ? int.tryParse(item.routeNumber.first.toString()) ?? 0
            : 0,
        'REGION': item.region,
        'REGION_ID': item.regionId,
        'SEARCH_TYPE': item.searchType,
        'ADDED_DATE': addedDate,
        'ADDED_BY_DATE': addedDate,
        'DATE': currentDate,
        'ADDED_TIME': currentTime,
        'CASHIER': cashierName,
        'CASHIER_ID': cashierId,
        'RECEIVABLE_AMOUNT': receivableAmount,
        'CASHIER_PHONE': cashierPhone,
        'STAFF_NAME': searchStaffName,
        'STAFF_ID': searchStaffId,
        'STAFF_PHONE': searchStaffPhone,
        'STAFF_JOB_ROLE': searchStaffType,
        'PENALTY': penaltyAmount,
        'PENALTY_COUNT': penaltyCount,
        'COMPANY_ADJUSTMENT': 0.0,
        'CASH_RECEIVED': receivedAmount,
        'PENDING_AMOUNT': salesPendingAmount,
        'CORPORATE_CUSTOMER_AMOUNT': totalSalesByCorporateCustomers,
        'CORPORATE_CUSTOMER_COUNT': totalSalesByCorporateCustomersCount,
        'MAINTENANCE_CHARGE_AMOUNT': 0,
        'MAINTENANCE_CHARGE_COUNT': 0,
        'COUPON_BOOK_SALE_AMOUNT': totalCouponBookSaleAmount,
        'COUPON_BOOK_SALE_COUNT': totalCouponBookSaleCount,
        'CREDIT': 0.0,
        'EXCESS_AMOUNT': newExcessAmount,
        'SHORTAGE_TAKEN_FROM_EXCESS': shortageFromExcess,
        'SALES_BY_CREDIT': totalSalesByCorporateCustomers,
        'SALES_BY_CREDIT_COUNT': totalSalesByCorporateCustomersCount,
        'SALES_BY_OFFLINE_COUPON': 0.0,
        'SALES_BY_OFFLINE_COUPON_COUNT': 0.0,
        'SALES_BY_ONLINE_COUPON': 0.0,
        'SALES_BY_ONLINE_COUPON_COUNT': 0.0,
        'SALES_BY_CASH': salesByCash,
        'SALES_BY_CASH_COUNT': salesByCashCount,
        'SALES_BY_CARD': salesByCard,
        'SALES_BY_ONLINE': totalSalesByOnlineAmount,
        'SALES_BY_ONLINE_COUNT': totalCountByOnline,
        'SALES_BY_CARD_COUNT': salesByCardCount,
        'TOTAL_SALES_AMOUNT': totalSalesAmount,
        'CREATED_AT': addedDate,
        'STATUS': 'Closed',
        'CREDIT_CUSTOMER_COUNT': totalCreditCustomerCount,
        'CREDIT_CUSTOMER_AMOUNT': totalCreditCustomerAmount,
        'CREDIT_SETTLEMENT_WITH_PAYMENT_STATUS': 'NO',
        'DEPOSIT_RETURNED_AMOUNT': depositReturnedAmount.abs(),
        'DEPOSIT_RETURNED_COUNT': depositReturnedCount,
        'SHORTAGE_AMOUNT': shortageAmount,
        'SHORTAGE_COUNT': shortageCount,
        'SALES_BY_COUPON_AMOUNT': totalSalesCouponAmount,
        'SALES_BY_COUPON_COUNT': shortageCount,
      };

      /// If Excess Amount Paid > Receivable Amount , Excess Amount will decrease from credit
      final double creditSettlementDiff =
          checkIsCreditSettlement(); // this returns (receivable - paid)
      if (creditSettlementDiff < 0) {
        baseData['PAYABLE_AMOUNT'] = receivableAmount;
        baseData['PAID_AMOUNT'] = receivedAmount;
        baseData['CREDIT_SETTLEMENT_AMOUNT'] = checkIsCreditSettlement().abs();
        baseData['CREDIT_SETTLEMENT_WITH_PAYMENT_STATUS'] = 'YES';

        await addSettilmentDetails(
            (item.routeNumber.isNotEmpty ? item.routeNumber[0] : ""),
            searchStaffName,
            searchStaffType,
            searchStaffId);
      }

      final docId = DateTime.now().millisecondsSinceEpoch.toString();
      await db.collection('CASHIER_SETTLEMENT').doc(docId).set(baseData);

      if (salesPendingAmount > 0 && excessAmountSub == 0) {
        final creditData = {
          ...baseData,
          'CREDIT_AMOUNT': salesPendingAmount,
          'TYPE': "CREDIT",
        };
        await db
            .collection('CREDIT_SETTLEMENT')
            .doc(millisEpoch)
            .set(creditData);
      }

      await updateStaffBillsWithSettlementInfo(
        staffId: searchStaffId,
        cashierId: cashierId,
        cashierName: cashierName,
        settlementDate: settlementDateTime,
      );
      await fetchSettlementDetails(searchStaffId, settlementDateTime);
      checkSettlementStatus(searchStaffId, firstDate, endDate);
      receiveAmountCt.clear();

      notifyListeners();
      notifyLoader(false);
      finish(context);
      // finish(context);
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ Error adding settlement report: $e");
    } finally {
      session.end();
    }
  }

  Future<void> updateStaffBillsWithSettlementInfo({
    required String staffId,
    required String cashierId,
    required String cashierName,
    required DateTime settlementDate,
  }) async {
    try {
      DateTime firstDate = DateTime(
        settlementDate.year,
        settlementDate.month,
        settlementDate.day,
      );
      DateTime endDate = DateTime(
        settlementDate.year,
        settlementDate.month,
        settlementDate.day,
        23,
        59,
        59,
        999,
      );

      DateTime firstDate1 = DateTime(
        settlementDate.year,
        settlementDate.month,
        settlementDate.day,
      );
      DateTime endDate1 = DateTime(
        settlementDate.year,
        settlementDate.month,
        settlementDate.day,
        23,
        59,
        59,
        999,
      );

      final startOfDay =
          "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";
      final endOfDay =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

      final settlementData = {
        'SETTLED_BY': cashierId,
        'SETTLED_BY_NAME': cashierName,
        'SETTLED_DATE': settlementDate,
      };

      final db = FirebaseFirestore.instance;

      Future<void> safeBatchUpdate(QuerySnapshot snapshot) async {
        final docs = snapshot.docs;
        for (int i = 0; i < docs.length; i += 500) {
          final chunk = docs.sublist(i, (i + 500).clamp(0, docs.length));
          final batch = db.batch();
          for (var doc in chunk) {
            batch.set(doc.reference, settlementData, SetOptions(merge: true));
          }
          await batch.commit();
        }
      }

      final results = await Future.wait([
        db
            .collection('BILLS')
            .where('ADDED_BY_ID', isEqualTo: staffId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDay)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDay)
            .get(),
        db
            .collection('SERVICE_AGREEMENTS')
            .where('ADDED_BY_ID', isEqualTo: staffId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDay)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDay)
            .get(),
        db
            .collection('SHORTAGE_OR_EXCESS')
            .where('ADDED_BY', isEqualTo: staffId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate1)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate1)
            .get(),
      ]);

      await Future.wait(results.map((snapshot) => safeBatchUpdate(snapshot)));

      print('✅ Merged successfully! '
          'Bills: ${results[0].docs.length}, '
          'Agreements: ${results[1].docs.length}, '
          'Shortage: ${results[2].docs.length}');
    } catch (e) {
      print('❌ Error: $e');
    }
  }

  TextEditingController editCreditLimitCt = TextEditingController();
  clearEditCt() {
    editCreditLimitCt.clear();
    notifyListeners();
  }

  editCreditLimit(
    SearchRouteAndSEModel item,
  ) async {
    final now = DateTime.now();
    final currentDate = DateFormat('dd/MM/yyyy').format(now);
    final currentTime = DateFormat('hh:mm a').format(now);
    final millisEpoch = now.millisecondsSinceEpoch.toString();
    final prefs = await SharedPreferences.getInstance();
    final cashierName = prefs.getString('userName') ?? "Unknown";
    final cashierId = prefs.getString('userId') ?? "Unknown";
    final cashierPhone = prefs.getString('phoneNumber') ?? "Unknown";
    final baseData = {
      'DOC_ID': searchStaffId,
      'CURRENT_CREDIT_LIMIT': searchStaffCreditLimit,
      'NEEDED_CREDIT_LIMIT': double.parse(editCreditLimitCt.text),
      'ROUTE_NUMBER': item.routeNumber,
      'REGION': item.region,
      'REGION_ID': item.regionId,
      'SEARCH_TYPE': searchStaffType,
      'ADDED_DATE': currentDate,
      'ADDED_TIME': currentTime,
      'CASHIER': cashierName,
      'CASHIER_ID': cashierId,
      'CASHIER_PHONE': cashierPhone,
      'STAFF_NAME': searchStaffName,
      'STAFF_ID': searchStaffId,
      'STAFF_PHONE': searchStaffPhone,
      'STATUS': 'REQUESTED',
      'CREATED_AT': now,
    };
    await db.collection('CREDIT_REQUESTS').doc(millisEpoch).set(baseData);
  }

  Future<bool> creditLimitRequestSentOrNot(String staffId) async {
    print("staffId" + staffId);
    final snapshot = await db
        .collection('CREDIT_REQUESTS')
        .where('STAFF_ID', isEqualTo: staffId)
        .where('STATUS', isEqualTo: "REQUESTED")
        .get();
    return snapshot.docs.isNotEmpty;
  }

  Future<bool> cashSettledOrNot(
      String staffId, DateTime startDate, DateTime endDate) async {
    // Convert to UTC to match Firestore timestamps
    final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
    String startStr = formatter.format(
        DateTime(startDate.year, startDate.month, startDate.day, 0, 0, 0));
    String endStr = formatter
        .format(DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59));

    print("🔴 cashSettledOrNot staffId: $staffId");
    print("🔴 startDate original: $startDate");
    print("🔴 endDate original: $endDate");
    // print("🔴 utcStart: $utcStart");
    // print("🔴 utcEnd: $utcEnd");

    final snapshot = await db
        .collection('CASHIER_SETTLEMENT')
        .where('STAFF_ID', isEqualTo: staffId)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startStr)
        .where('ADDED_DATE', isLessThanOrEqualTo: endStr)
        .get();

    print("🔴 snapshot docs count: ${snapshot.docs.length}");
    print("🔴 isSettled: ${snapshot.docs.isNotEmpty}");

    return snapshot.docs.isNotEmpty;
  }

  Future<bool> cashSettledOrNotRouteWise(
      String routeNo, DateTime startDate, DateTime endDate) async {
    final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
    String startStr = formatter.format(
        DateTime(startDate.year, startDate.month, startDate.day, 0, 0, 0));
    String endStr = formatter
        .format(DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59));
    final snapshot = await db
        .collection('CASHIER_SETTLEMENT')
        .where('ROUTE_NUMBER', arrayContains: routeNo)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startStr)
        .where('ADDED_DATE', isLessThanOrEqualTo: endStr)
        .get();
    return snapshot.docs.isNotEmpty;
  }

  bool isCashSettled = false;
  void checkSettlementStatus(
      String staffId, DateTime startDate, DateTime endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkSettlementStatus',
    );
    try {
      session.trackQuery('CASHIER_SETTLEMENT', 'STAFF_ID: $staffId');
      isCashSettled = await cashSettledOrNot(
        staffId,
        startDate,
        endDate,
      );
      print("jbahbuhsbuab : " + staffId);
      print("jbkkjnkjnj : $isCashSettled");
      notifyListeners();
    } catch (e, stackTrace) {
      session.trackError(e.toString(), stackTrace);
    } finally {
      session.end();
    }
  }

  List<Map<String, dynamic>> totalSalesProductsHistory = [];
//   Future<void> fetchTotalProductsFromTotalSales(String staffId) async {
//     print(" staffId: $staffId");
//     final Map<String, Map<String, dynamic>> productMap = {};
//     double totalDeposit = 0.0;
//     double totalDepositPrice = 0.0;
//     double totalDsrBottles = 0.0;
//     double totalDsrBottlesAmount = 0.0;
//     double totalFocBottles = 0.0; // ADD THIS
//     double totalMfocBottles = 0.0;
//     totalSalesProductsHistory.clear();
//
//     DateTime startDate = DateTime(selectedCashierDateTime.year,
//         selectedCashierDateTime.month, selectedCashierDateTime.day);
//     DateTime endDate = DateTime(
//         selectedCashierDateTime.year,
//         selectedCashierDateTime.month,
//         selectedCashierDateTime.day,
//         23,
//         59,
//         59,
//         999);
//
//     QuerySnapshot<Map<String, dynamic>> billsSnapshot = await db
//         .collection('BILLS')
//         .where("ADDED_BY_ID", isEqualTo: staffId)
//         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
//         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
//         .get();
//
//     for (var doc in billsSnapshot.docs) {
//       final data = doc.data();
//       final billId = doc.id;
//       print(doc.id);
//       print("dsfjnsdfnhj");
//       final fiveGallonVatAmount =
//           (data["FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
//       final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
//       final coupon = (data["COUPON_COUNT"] ?? 0).toDouble();
//       final foc = (data["FOC_BOTTLES"] ?? 0).toDouble(); // ADD THIS
//       final mfoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
//       final netFilled = filled - coupon;
//
//       final waterPrice = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
//       final waterAmount = netFilled * waterPrice;
//
//       totalDsrBottles += netFilled;
//       // totalDsrBottlesAmount += waterAmount;
//       totalDsrBottlesAmount += fiveGallonVatAmount;
//       totalFocBottles += foc; // ADD THIS
//       totalMfocBottles += mfoc;
//
//       // ---- Ensure WATER exists ----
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
//       // ---- Add WATER details ----
//       // double waterLineAmount = netFilled * waterPrice;
//       //
//       // productMap["Water"]!['count'] += netFilled; // ✅ ADD THIS LINE
//       // productMap["Water"]!['totalAmount'] += waterLineAmount;
//
//       int totalRedeemedCount = 0;
//       if (data["PAYMENT_TYPE"] != null &&
//           (data["PAYMENT_TYPE"] as List).contains("COUPON")) {
//         final List<dynamic> couponDetailsList =
//             (data["COUPON_DETAILS"] as List<dynamic>?) ?? [];
//         for (var couponEntry in couponDetailsList) {
//           final Map<String, dynamic> couponMap =
//           couponEntry as Map<String, dynamic>;
//           final int redeemedCount = (couponMap["redeemed_count"] ?? 0) as int;
//           totalRedeemedCount += redeemedCount;
//         }
//       }
//
//       double adjustedWaterCount = netFilled - totalRedeemedCount.toDouble();
//       double waterLineAmount = adjustedWaterCount * waterPrice;
//
//       productMap["Water"]!['count'] += adjustedWaterCount;
//       productMap["Water"]!['totalAmount'] += waterLineAmount;
//
//       productMap["Water"]!['details'].add({
//         'billId': billId,
//         'date': data["ADDED_BY_DATE"],
//         'quantity': adjustedWaterCount,
//         'unitPrice': waterPrice,
//         'amount': waterLineAmount,
//       });
//
//       // productMap["Water"]!['details'].add({
//       //   'billId': billId,
//       //   'date': data["ADDED_BY_DATE"],
//       //   'quantity': netFilled,
//       //   'unitPrice': waterPrice,
//       //   'amount': waterLineAmount,
//       // });
//
//       // ---- ADD FOC BOTTLES TRACKING ----
//       if (foc > 0) {
//         if (!productMap.containsKey("FOC Bottles")) {
//           productMap["FOC Bottles"] = {
//             'name': "FOC Bottles",
//             'count': 0.0,
//             'totalAmount': 0.0,
//             'category': "FOC",
//             'details': []
//           };
//         }
//
//         productMap["FOC Bottles"]!['count'] += foc;
//         productMap["FOC Bottles"]!['totalAmount'] += 0; // FOC = no amount
//         productMap["FOC Bottles"]!['details'].add({
//           'billId': billId,
//           'date': data["ADDED_BY_DATE"],
//           'quantity': foc,
//           'unitPrice': 0,
//           'amount': 0,
//         });
//       }
//
//       // ---- ADD M-FOC BOTTLES TRACKING ----
//       if (mfoc > 0) {
//         if (!productMap.containsKey("M-FOC Bottles")) {
//           productMap["M-FOC Bottles"] = {
//             'name': "M-FOC Bottles",
//             'count': 0.0,
//             'totalAmount': 0.0,
//             'category': "M-FOC",
//             'details': []
//           };
//         }
//
//         productMap["M-FOC Bottles"]!['count'] += mfoc;
//         productMap["M-FOC Bottles"]!['totalAmount'] += 0; // M-FOC = no amount
//         productMap["M-FOC Bottles"]!['details'].add({
//           'billId': billId,
//           'date': data["ADDED_BY_DATE"],
//           'quantity': mfoc,
//           'unitPrice': 0,
//           'amount': 0,
//         });
//       }
// // OLD single-coupon block → REPLACE with this
//       if (data["PAYMENT_TYPE"] != null &&
//           (data["PAYMENT_TYPE"] as List).contains("COUPON")) {
//         final List<dynamic> couponDetailsList =
//             (data["COUPON_DETAILS"] as List<dynamic>?) ?? [];
//
//         if (couponDetailsList.isEmpty) {
//           print(
//               "DEBUG: BillId: $billId, COUPON in PAYMENT_TYPE but COUPON_DETAILS is empty");
//         }
//
//         for (var couponEntry in couponDetailsList) {
//           final Map<String, dynamic> couponMap =
//               couponEntry as Map<String, dynamic>;
//
//           final int redeemedCount = (couponMap["redeemed_count"] ?? 0) as int;
//           final double unitPrice = (couponMap["leaf_price"] ?? 0).toDouble();
//           final double totalAmount =
//               (couponMap["total_amount"] ?? 0).toDouble();
//           String couponName =
//               (couponMap["coupon_name"] ?? "").toString().trim();
//
//           if (couponName.isEmpty) couponName = "Coupon"; // fallback
//
//           print("DEBUG: BillId: $billId, CouponName: '$couponName', "
//               "RedeemedCount: $redeemedCount, LeafPrice: $unitPrice, Total: $totalAmount");
//
//           if (redeemedCount <= 0) continue;
//
//           // ✅ Add redeemed coupon bottles to Water count
//           productMap["Water"]!['count'] += redeemedCount.toDouble();
//           productMap["Water"]!['totalAmount'] += totalAmount;
//
//           productMap["Water"]!['details'].add({
//             'billId': billId,
//             'date': data["ADDED_BY_DATE"],
//             'quantity': redeemedCount.toDouble(),
//             'unitPrice': unitPrice,
//             'amount': totalAmount,
//             'couponName': couponName,
//           });
//         }
//       } // ----------------------------------------------------------
//       // PRODUCTS
//       // ----------------------------------------------------------
//       if (data['PRODUCTS'] is Map<String, dynamic>) {
//         final productsMapInDoc = Map<String, dynamic>.from(data['PRODUCTS']);
//
//         for (var entry in productsMapInDoc.entries) {
//           final productData = Map<String, dynamic>.from(entry.value);
//
//           final name = (productData["NAME"] ?? "").toString();
//           final quantity = (productData["QUANTITY"] ?? 0).toDouble();
//           final price = (productData["PRICE"] ?? 0).toDouble();
//           final category = (productData["CATEGORY"] ?? "").toString();
//           final agreement = (productData["AGREEMENT_TYPE"] ?? "").toString();
//           final plan = (productData["PLAN"] ?? "").toString();
//           final productVatAmount =
//               (productData["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
//           if (name.isEmpty) continue;
//           if (category == "Accessories" && plan == "Facility") continue;
//           if (!(agreement == "NEW" ||
//               agreement == "EXTRA" ||
//               agreement == "NIL")) continue;
//
//           if (!productMap.containsKey(name)) {
//             productMap[name] = {
//               'name': name,
//               'count': 0.0,
//               'totalAmount': 0.0,
//               'category': category,
//               'details': []
//             };
//           }
//
//           double lineAmount = (category.toLowerCase() == "facility" ||
//                   plan.toLowerCase() == "facility")
//               ? 0
//               // : quantity * price;
//               : productVatAmount;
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
//
//       // ----------------------------------------------------------
//       // FIVE GALLON BOTTLE (Deposit)
//       // ----------------------------------------------------------
//       if (data["FIVE_GALLON_BOTTLE"] is Map<String, dynamic>) {
//         final bottleData =
//             Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//
//         final agreementType = (data["AGREEMENT_TYPE"] ?? "").toString();
//         if (agreementType == "NEW" || agreementType == "EXTRA") {
//           double deposit = (bottleData["DEPOSIT"] ?? 0).toDouble();
//           double depositPrice = (bottleData["DEPOSIT_PRICE"] ?? 0).toDouble();
//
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
//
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
//       // COUPON DATA
//       // ----------------------------------------------------------
//       if (data["COUPON_DATA"] is Map<String, dynamic>) {
//         final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
//
//         for (var entry in couponMap.entries) {
//           final couponData = Map<String, dynamic>.from(entry.value);
//
//           final name = (couponData["NAME"] ?? "").toString();
//           final quantity = (couponData["QUANTITY"] ?? 0).toDouble();
//           final price = (couponData["PRICE"] ?? 0).toDouble();
//           final couponVatAmount =
//               (couponData["COUPON_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
//           if (name.isEmpty) continue;
//
//           if (!productMap.containsKey(name)) {
//             productMap[name] = {
//               'name': name,
//               'count': 0.0,
//               'totalAmount': 0.0,
//               'category': 'Coupon',
//               'details': []
//             };
//           }
//
//           productMap[name]!['count'] += quantity;
//           // productMap[name]!['totalAmount'] += quantity * price;
//           productMap[name]!['totalAmount'] += couponVatAmount;
//           productMap[name]!['details'].add({
//             'billId': billId,
//             'date': data["ADDED_BY_DATE"],
//             'quantity': quantity,
//             'unitPrice': price,
//             // 'amount': quantity * price,
//             'amount': couponVatAmount,
//           });
//         }
//       }
//     }
//
//     // Aggregate details by unit price for each product
//     productMap.forEach((key, item) {
//       List details = item['details'] ?? [];
//       if (details.isEmpty) return;
//
//       item['details'] = aggregateDetailsByUnitPrice(details);
//     });
//
//     // Convert map to list (hide zeros)
//     totalSalesProductsHistory = productMap.values
//         .where((item) =>
//             (item['count'] ?? 0) > 0 || (item['totalAmount'] ?? 0) > 0)
//         .toList();
//
//     // Add summary row at the end
//     totalSalesProductsHistory.add({
//       'name': 'Total',
//       'count': totalSalesProductsHistory.fold(
//           0.0, (a, b) => a + (b['count'] ?? 0.0)),
//       'totalAmount': totalSalesProductsHistory.fold(
//           0.0, (a, b) => a + (b['totalAmount'] ?? 0.0)),
//       'category': 'Total',
//       'details': []
//     });
//
//     notifyListeners();
//   }
  Future<void> fetchTotalProductsFromTotalSales(String staffId) async {
    print("staffId: $staffId");

    final Map<String, Map<String, dynamic>> productMap = {};
    totalSalesProductsHistory.clear();
    totalVatAmount = 0.0;
    DateTime startDate = DateTime(
      selectedCashierDateTime.year,
      selectedCashierDateTime.month,
      selectedCashierDateTime.day,
    );

    DateTime endDate = DateTime(
      selectedCashierDateTime.year,
      selectedCashierDateTime.month,
      selectedCashierDateTime.day,
      23,
      59,
      59,
      999,
    );

    String startOfDay =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";

    String endOfDay =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    QuerySnapshot<Map<String, dynamic>> billsSnapshot = await db
        .collection('BILLS')
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
        .get();

    for (var doc in billsSnapshot.docs) {
      final data = doc.data();
      final billId = doc.id;
      print(doc.id);
      print("doc.id123311212");

      final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
      final coupon = (data["COUPON_COUNT"] ?? 0).toDouble();
      final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
      final mfoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();

      final taxCategory = (data["TAX_CATEGORY"] ?? "").toString();
      final vatAmount = (data["VAT_AMOUNT"] ?? 0).toDouble();
      final netFilled = filled - coupon;
      // if (filled == 0 && netFilled == 0) totalVatAmount += vatAmount;
      if (filled == 0 &&
          netFilled == 0 &&
          (data['PRODUCTS'] == null || (data['PRODUCTS'] as Map).isEmpty)) {
        totalVatAmount += vatAmount;
      }
      print("🔴 totalVatAmount: $totalVatAmount");
      final waterPrice = (data["CUSTOMER_PRICE"] ?? 0).toDouble();

      // ----------------------------------------------------------
      // WATER
      // ----------------------------------------------------------
      if (!productMap.containsKey("Water")) {
        productMap["Water"] = {
          'name': "Water",
          'count': 0.0,
          'totalAmount': 0.0,
          'category': "Water",
          'details': []
        };
      }

      // double waterLineAmount = netFilled * waterPrice;
      double fiveGallonVat =
          (data["FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
      // double waterLineAmount = taxCategory == "EXCLUDING" && fiveGallonVat > 0
      //     ? fiveGallonVat
      //     : netFilled * waterPrice;
      double waterLineAmount = 0;
      if (netFilled > 0) {
        waterLineAmount = taxCategory == "EXCLUDING" && fiveGallonVat > 0
            ? fiveGallonVat
            : netFilled * waterPrice;
      }
      print("🔵 WATER BILL: $billId");
      print("🔵   filled: $filled, coupon: $coupon, netFilled: $netFilled");
      print("🔵   waterPrice: $waterPrice, taxCategory: $taxCategory");
      print("🔵   vatAmount: $vatAmount");
      print("🔵   waterLineAmount: $waterLineAmount");
      productMap["Water"]!['count'] += netFilled;
      productMap["Water"]!['totalAmount'] += waterLineAmount;

      // productMap["Water"]!['details'].add({
      //   'billId': billId,
      //   'date': data["ADDED_BY_DATE"],
      //   'quantity': netFilled,
      //   'unitPrice': waterPrice,
      //   'amount': waterLineAmount,
      // });
      if (netFilled > 0) {
        productMap["Water"]!['details'].add({
          'billId': billId,
          'date': data["ADDED_BY_DATE"],
          'quantity': netFilled,
          'unitPrice': waterPrice,
          'amount': waterLineAmount,
        });
      }
      // ----------------------------------------------------------
      // FOC
      // ----------------------------------------------------------
      if (foc > 0) {
        productMap.putIfAbsent(
            "FOC Bottles",
            () => {
                  'name': "FOC Bottles",
                  'count': 0.0,
                  'totalAmount': 0.0,
                  'category': "FOC",
                  'details': []
                });

        productMap["FOC Bottles"]!['count'] += foc;
        productMap["FOC Bottles"]!['details'].add({
          'billId': billId,
          'date': data["ADDED_BY_DATE"],
          'quantity': foc,
          'unitPrice': 0,
          'amount': 0,
        });
      }

      // ----------------------------------------------------------
      // M-FOC
      // ----------------------------------------------------------
      if (mfoc > 0) {
        productMap.putIfAbsent(
            "M-FOC Bottles",
            () => {
                  'name': "M-FOC Bottles",
                  'count': 0.0,
                  'totalAmount': 0.0,
                  'category': "M-FOC",
                  'details': []
                });

        productMap["M-FOC Bottles"]!['count'] += mfoc;
        productMap["M-FOC Bottles"]!['details'].add({
          'billId': billId,
          'date': data["ADDED_BY_DATE"],
          'quantity': mfoc,
          'unitPrice': 0,
          'amount': 0,
        });
      }

      // ----------------------------------------------------------
      // COUPON REDEEMED (ADD TO WATER)
      // ----------------------------------------------------------
      // COUPON REDEEMED (ADD TO WATER)
// ----------------------------------------------------------
      // COUPON REDEEMED (ADD TO WATER)
      // ----------------------------------------------------------
      if (data["PAYMENT_TYPE"] != null &&
          (data["PAYMENT_TYPE"] as List).contains("COUPON")) {
        final List<dynamic> couponDetailsList =
            (data["COUPON_DETAILS"] as List<dynamic>?) ?? [];

        for (var couponEntry in couponDetailsList) {
          final Map<String, dynamic> couponMap =
              couponEntry as Map<String, dynamic>;

          final int redeemedCount = (couponMap["redeemed_count"] ?? 0) as int;
          final double unitPrice = (couponMap["leaf_price"] ?? 0).toDouble();
          final double totalAmount =
              (couponMap["total_amount"] ?? 0).toDouble();

          // ✅ ADD THESE 2 LINES
          String couponName =
              (couponMap["coupon_name"] ?? "").toString().trim();
          if (couponName.isEmpty) couponName = "Coupon";

          if (redeemedCount <= 0) continue;

          productMap["Water"]!['count'] += redeemedCount.toDouble();
          productMap["Water"]!['totalAmount'] += totalAmount;

          productMap["Water"]!['details'].add({
            'billId': billId,
            'date': data["ADDED_BY_DATE"],
            'quantity': redeemedCount.toDouble(),
            'unitPrice': unitPrice,
            'amount': totalAmount,
            'couponName': couponName, // ✅ ADD THIS
          });
        }
      }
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
      // COUPON BOOK SOLD (COUPON_DATA)  ← MOVED INSIDE THE LOOP
      // ----------------------------------------------------------
      if (data["COUPON_BOOK"] == "YES" && data["COUPON_DATA"] is Map) {
        final couponDataMap =
            Map<String, dynamic>.from(data["COUPON_DATA"] as Map);

        for (var entry in couponDataMap.entries) {
          final couponEntry = Map<String, dynamic>.from(entry.value as Map);

          final String couponName =
              (couponEntry["NAME"] ?? "Coupon Book").toString();
          final int quantity = (couponEntry["QUANTITY"] ?? 0) as int;
          final double price = (couponEntry["PRICE"] ?? 0).toDouble();
          final double vatAmount =
              (couponEntry["COUPON_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();

          if (quantity <= 0) continue;

          final double lineAmount =
              vatAmount > 0 ? vatAmount : price * quantity;

          productMap.putIfAbsent(
              couponName,
              () => {
                    'name': couponName,
                    'count': 0.0,
                    'totalAmount': 0.0,
                    'category': "Coupon",
                    'details': []
                  });

          productMap[couponName]!['count'] += quantity.toDouble();
          productMap[couponName]!['totalAmount'] += lineAmount;

          productMap[couponName]!['details'].add({
            'billId': billId,
            'date': data["ADDED_BY_DATE"],
            'quantity': quantity.toDouble(),
            'unitPrice': price,
            'amount': lineAmount,
          });
        }
      }

      // ----------------------------------------------------------
      // PRODUCTS
      // ----------------------------------------------------------
      if (data['PRODUCTS'] is Map<String, dynamic>) {
        final productsMap = Map<String, dynamic>.from(data['PRODUCTS']);

        for (var entry in productsMap.entries) {
          final productData = Map<String, dynamic>.from(entry.value);

          final productStatus =
              (productData["PRODUCT_STATUS"] ?? "").toString();
          if (productStatus == "COUPON_PRODUCT") continue;

          final name = (productData["NAME"] ?? "").toString();
          final quantity = (productData["QUANTITY"] ?? 0).toDouble();
          final price = (productData["PRICE"] ?? 0).toDouble();
          final category = (productData["CATEGORY"] ?? "").toString();
          final agreement = (productData["AGREEMENT_TYPE"] ?? "").toString();
          final plan = (productData["PLAN"] ?? "").toString();
          final vatAmount =
              (productData["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();

          if (name.isEmpty) continue;
          if (category == "Accessories" && plan == "Facility") continue;
          if (agreement == "FOC") {
            if (quantity > 0) {
              if (!productMap.containsKey(name)) {
                productMap[name] = {
                  'name': name,
                  'count': 0.0,
                  'totalAmount': 0.0,
                  'category': category,
                  'isFacility': false,
                  'details': []
                };
              }
              double saleAmount = quantity * price;
              print(
                  "🔴 FOC SALE: name=$name, qty=$quantity, price=$price, saleAmount=$saleAmount");
              productMap[name]!['count'] += quantity;
              productMap[name]!['totalAmount'] += saleAmount;
              productMap[name]!['details'].add({
                'billId': billId,
                'date': data["ADDED_BY_DATE"],
                'quantity': quantity,
                'unitPrice': price,
                'amount': saleAmount,
              });
            }
            continue;
          }
          if (!(agreement == "NEW" ||
              agreement == "EXTRA" ||
              agreement == "NIL")) continue;

          bool isFacility = category.toLowerCase() == "facility" ||
              plan.toLowerCase() == "facility";

          double lineAmount = isFacility ? 0 : vatAmount;

          productMap.putIfAbsent(
              name,
              () => {
                    'name': name,
                    'count': 0.0,
                    'totalAmount': 0.0,
                    'category': category,
                    'details': []
                  });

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
      // PET BOTTLES FOC (NEW LOGIC)
      // ----------------------------------------------------------
      if (data['PRODUCTS'] is Map<String, dynamic>) {
        final productsMap = Map<String, dynamic>.from(data['PRODUCTS']);

        for (var entry in productsMap.entries) {
          final productData = Map<String, dynamic>.from(entry.value);

          final name = (productData["NAME"] ?? "").toString();
          final category = (productData["CATEGORY"] ?? "").toString();
          final foc = (productData["FOC"] ?? 0);
          final focCount =
              foc is int ? foc.toDouble() : (foc as num).toDouble();

          // if (category != "Pet Bottles" || name.isEmpty || focCount <= 0) continue;
          if (name.isEmpty || focCount <= 0) continue;

          if (!(category == "Pet Bottles" || category == "Others")) {
            continue;
          }
          final focKey = "$name FOC";

          productMap.putIfAbsent(
            focKey,
            () => {
              'name': name,
              'count': 0.0,
              'totalAmount': 0.0,
              'category': '$category FOC',
              'details': [],
              'isFocItem': true,
            },
          );

          productMap[focKey]!['count'] += focCount;
        }
      }
    }
    print("🔴 totalVatAmount: $totalVatAmount");
    // ----------------------------------------------------------
    // AGGREGATE + RECALCULATE TOTALS (IMPORTANT)
    // ----------------------------------------------------------
    productMap.forEach((key, item) {
      List details = item['details'] ?? [];
      if (details.isEmpty) return;

      final filteredDetails = aggregateDetailsByUnitPrice(details)
          .where((d) => (d['quantity'] ?? d['deposit'] ?? 0) > 0)
          .toList();

      item['details'] = filteredDetails;
      if (key == "Water") {
        print("🟡 WATER AFTER AGGREGATE:");
        for (var d in filteredDetails) {
          print(
              "🟡   qty: ${d['quantity']}, unitPrice: ${d['unitPrice']}, amount: ${d['amount']}");
        }
      }
      item['totalAmount'] = filteredDetails.fold(
        0.0,
        (sum, d) => sum + ((d['amount'] ?? 0.0) as num).toDouble(),
      );
      if (key == "Water") {
        print("🟢 WATER FINAL totalAmount: ${item['totalAmount']}");
      }
    });

    // ----------------------------------------------------------
    // CONVERT TO LIST
    // ----------------------------------------------------------
    totalSalesProductsHistory = productMap.values
        .where((item) =>
            (item['count'] ?? 0) > 0 || (item['totalAmount'] ?? 0) > 0)
        .toList();

    // ----------------------------------------------------------
    // SUMMARY ROW
    // ----------------------------------------------------------
    print(
        "🔴 fold total before vat: ${totalSalesProductsHistory.fold(0.0, (a, b) => a + (b['totalAmount'] ?? 0.0))}");
    totalSalesProductsHistory.add({
      'name': 'Total',
      'count': totalSalesProductsHistory.fold(
          0.0, (a, b) => a + (b['count'] ?? 0.0)),
      // 'totalAmount': totalSalesProductsHistory.fold(
      //     0.0, (a, b) => a + (b['totalAmount'] ?? 0.0)),
      'totalAmount': totalSalesProductsHistory.fold(
              0.0, (a, b) => a + (b['totalAmount'] ?? 0.0)) +
          totalVatAmount,
      'category': 'Total',
      'details': []
    });

    notifyListeners();
  }

  Future<void> fetchTotalProductsByRouteFromTotalSales(
      String routeId, regionId) async {
    print("routeId: $routeId");
    final Map<String, Map<String, dynamic>> productMap = {};
    double totalDsrBottles = 0.0;
    double totalDsrBottlesAmount = 0.0;
    double totalFocBottles = 0.0;
    double totalMfocBottles = 0.0;
    totalVatAmount = 0.0;
    totalSalesProductsHistory.clear();

    DateTime startDate = DateTime(selectedCashierDateTime.year,
        selectedCashierDateTime.month, selectedCashierDateTime.day);
    DateTime endDate = DateTime(
        selectedCashierDateTime.year,
        selectedCashierDateTime.month,
        selectedCashierDateTime.day,
        23,
        59,
        59,
        999);

    final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

// ✅ String values
    String startDateStr = formatter.format(startDate);
    String endDateStr = formatter.format(endDate);

    QuerySnapshot<Map<String, dynamic>> billsSnapshot = await db
        .collection('BILLS')
        .where("ROUTE_NUMBER", isEqualTo: routeId)
        .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
        .where("REGION_ID", isEqualTo: regionId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
        .get();

    for (var doc in billsSnapshot.docs) {
      final data = doc.data();
      final billId = doc.id;

      final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
      final coupon = (data["COUPON_COUNT"] ?? 0).toDouble();
      final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
      final mfoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();

      final taxCategory = (data["TAX_CATEGORY"] ?? "").toString();
      final vatAmount = (data["VAT_AMOUNT"] ?? 0).toDouble();
      final netFilled = filled - coupon;
      // if (filled == 0 && netFilled == 0) totalVatAmount += vatAmount;
      if (filled == 0 &&
          netFilled == 0 &&
          (data['PRODUCTS'] == null || (data['PRODUCTS'] as Map).isEmpty)) {
        totalVatAmount += vatAmount;
      }
      print("🔴 totalVatAmount: $totalVatAmount");
      final waterPrice = (data["CUSTOMER_PRICE"] ?? 0).toDouble();

      // ----------------------------------------------------------
      // WATER
      // ----------------------------------------------------------
      if (!productMap.containsKey("Water")) {
        productMap["Water"] = {
          'name': "Water",
          'count': 0.0,
          'totalAmount': 0.0,
          'category': "Water",
          'details': []
        };
      }

      // double waterLineAmount = netFilled * waterPrice;
      double fiveGallonVat =
          (data["FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
      // double waterLineAmount = taxCategory == "EXCLUDING" && fiveGallonVat > 0
      //     ? fiveGallonVat
      //     : netFilled * waterPrice;
      double waterLineAmount = 0;
      if (netFilled > 0) {
        waterLineAmount = taxCategory == "EXCLUDING" && fiveGallonVat > 0
            ? fiveGallonVat
            : netFilled * waterPrice;
      }
      print("🔵 WATER BILL: $billId");
      print("🔵   filled: $filled, coupon: $coupon, netFilled: $netFilled");
      print("🔵   waterPrice: $waterPrice, taxCategory: $taxCategory");
      print("🔵   vatAmount: $vatAmount");
      print("🔵   waterLineAmount: $waterLineAmount");
      productMap["Water"]!['count'] += netFilled;
      productMap["Water"]!['totalAmount'] += waterLineAmount;

      // productMap["Water"]!['details'].add({
      //   'billId': billId,
      //   'date': data["ADDED_BY_DATE"],
      //   'quantity': netFilled,
      //   'unitPrice': waterPrice,
      //   'amount': waterLineAmount,
      // });
      if (netFilled > 0) {
        productMap["Water"]!['details'].add({
          'billId': billId,
          'date': data["ADDED_BY_DATE"],
          'quantity': netFilled,
          'unitPrice': waterPrice,
          'amount': waterLineAmount,
        });
      }
      // ----------------------------------------------------------
      // FOC
      // ----------------------------------------------------------
      if (foc > 0) {
        productMap.putIfAbsent(
            "FOC Bottles",
            () => {
                  'name': "FOC Bottles",
                  'count': 0.0,
                  'totalAmount': 0.0,
                  'category': "FOC",
                  'details': []
                });

        productMap["FOC Bottles"]!['count'] += foc;
        productMap["FOC Bottles"]!['details'].add({
          'billId': billId,
          'date': data["ADDED_BY_DATE"],
          'quantity': foc,
          'unitPrice': 0,
          'amount': 0,
        });
      }

      // ----------------------------------------------------------
      // M-FOC
      // ----------------------------------------------------------
      if (mfoc > 0) {
        productMap.putIfAbsent(
            "M-FOC Bottles",
            () => {
                  'name': "M-FOC Bottles",
                  'count': 0.0,
                  'totalAmount': 0.0,
                  'category': "M-FOC",
                  'details': []
                });

        productMap["M-FOC Bottles"]!['count'] += mfoc;
        productMap["M-FOC Bottles"]!['details'].add({
          'billId': billId,
          'date': data["ADDED_BY_DATE"],
          'quantity': mfoc,
          'unitPrice': 0,
          'amount': 0,
        });
      }

      // ----------------------------------------------------------
      // COUPON REDEEMED (ADD TO WATER)
      // ----------------------------------------------------------
      // COUPON REDEEMED (ADD TO WATER)
// ----------------------------------------------------------
      // COUPON REDEEMED (ADD TO WATER)
      // ----------------------------------------------------------
      if (data["PAYMENT_TYPE"] != null &&
          (data["PAYMENT_TYPE"] as List).contains("COUPON")) {
        final List<dynamic> couponDetailsList =
            (data["COUPON_DETAILS"] as List<dynamic>?) ?? [];

        for (var couponEntry in couponDetailsList) {
          final Map<String, dynamic> couponMap =
              couponEntry as Map<String, dynamic>;

          final int redeemedCount = (couponMap["redeemed_count"] ?? 0) as int;
          final double unitPrice = (couponMap["leaf_price"] ?? 0).toDouble();
          final double totalAmount =
              (couponMap["total_amount"] ?? 0).toDouble();

          // ✅ ADD THESE 2 LINES
          String couponName =
              (couponMap["coupon_name"] ?? "").toString().trim();
          if (couponName.isEmpty) couponName = "Coupon";

          if (redeemedCount <= 0) continue;

          productMap["Water"]!['count'] += redeemedCount.toDouble();
          productMap["Water"]!['totalAmount'] += totalAmount;

          productMap["Water"]!['details'].add({
            'billId': billId,
            'date': data["ADDED_BY_DATE"],
            'quantity': redeemedCount.toDouble(),
            'unitPrice': unitPrice,
            'amount': totalAmount,
            'couponName': couponName, // ✅ ADD THIS
          });
        }
      }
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
      // COUPON BOOK SOLD (COUPON_DATA)  ← MOVED INSIDE THE LOOP
      // ----------------------------------------------------------
      if (data["COUPON_BOOK"] == "YES" && data["COUPON_DATA"] is Map) {
        final couponDataMap =
            Map<String, dynamic>.from(data["COUPON_DATA"] as Map);

        for (var entry in couponDataMap.entries) {
          final couponEntry = Map<String, dynamic>.from(entry.value as Map);

          final String couponName =
              (couponEntry["NAME"] ?? "Coupon Book").toString();
          final int quantity = (couponEntry["QUANTITY"] ?? 0) as int;
          final double price = (couponEntry["PRICE"] ?? 0).toDouble();
          final double vatAmount =
              (couponEntry["COUPON_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();

          if (quantity <= 0) continue;

          final double lineAmount =
              vatAmount > 0 ? vatAmount : price * quantity;

          productMap.putIfAbsent(
              couponName,
              () => {
                    'name': couponName,
                    'count': 0.0,
                    'totalAmount': 0.0,
                    'category': "Coupon",
                    'details': []
                  });

          productMap[couponName]!['count'] += quantity.toDouble();
          productMap[couponName]!['totalAmount'] += lineAmount;

          productMap[couponName]!['details'].add({
            'billId': billId,
            'date': data["ADDED_BY_DATE"],
            'quantity': quantity.toDouble(),
            'unitPrice': price,
            'amount': lineAmount,
          });
        }
      }

      // ----------------------------------------------------------
      // PRODUCTS
      // ----------------------------------------------------------
      if (data['PRODUCTS'] is Map<String, dynamic>) {
        final productsMap = Map<String, dynamic>.from(data['PRODUCTS']);

        for (var entry in productsMap.entries) {
          final productData = Map<String, dynamic>.from(entry.value);
          final productStatus =
              (productData["PRODUCT_STATUS"] ?? "").toString();
          if (productStatus == "COUPON_PRODUCT") continue;
          final name = (productData["NAME"] ?? "").toString();
          final quantity = (productData["QUANTITY"] ?? 0).toDouble();
          final price = (productData["PRICE"] ?? 0).toDouble();
          final category = (productData["CATEGORY"] ?? "").toString();
          final agreement = (productData["AGREEMENT_TYPE"] ?? "").toString();
          final plan = (productData["PLAN"] ?? "").toString();
          final vatAmount =
              (productData["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();

          if (name.isEmpty) continue;
          if (category == "Accessories" && plan == "Facility") continue;
          if (agreement == "FOC") {
            if (quantity > 0) {
              if (!productMap.containsKey(name)) {
                productMap[name] = {
                  'name': name,
                  'count': 0.0,
                  'totalAmount': 0.0,
                  'category': category,
                  'isFacility': false,
                  'details': []
                };
              }
              double saleAmount = quantity * price;
              print(
                  "🔴 FOC SALE: name=$name, qty=$quantity, price=$price, saleAmount=$saleAmount");
              productMap[name]!['count'] += quantity;
              productMap[name]!['totalAmount'] += saleAmount;
              productMap[name]!['details'].add({
                'billId': billId,
                'date': data["ADDED_BY_DATE"],
                'quantity': quantity,
                'unitPrice': price,
                'amount': saleAmount,
              });
            }
            continue;
          }
          if (!(agreement == "NEW" ||
              agreement == "EXTRA" ||
              agreement == "NIL")) continue;

          bool isFacility = category.toLowerCase() == "facility" ||
              plan.toLowerCase() == "facility";

          double lineAmount = isFacility ? 0 : vatAmount;

          productMap.putIfAbsent(
              name,
              () => {
                    'name': name,
                    'count': 0.0,
                    'totalAmount': 0.0,
                    'category': category,
                    'details': []
                  });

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
      // PET BOTTLES FOC (NEW LOGIC)
      // ----------------------------------------------------------
      if (data['PRODUCTS'] is Map<String, dynamic>) {
        final productsMap = Map<String, dynamic>.from(data['PRODUCTS']);

        for (var entry in productsMap.entries) {
          final productData = Map<String, dynamic>.from(entry.value);

          final name = (productData["NAME"] ?? "").toString();
          final category = (productData["CATEGORY"] ?? "").toString();
          final foc = (productData["FOC"] ?? 0);
          final focCount =
              foc is int ? foc.toDouble() : (foc as num).toDouble();

          // if (category != "Pet Bottles" || name.isEmpty || focCount <= 0) continue;
          if (name.isEmpty || focCount <= 0) continue;

          if (!(category == "Pet Bottles" || category == "Others")) {
            continue;
          }
          final focKey = "$name FOC";

          productMap.putIfAbsent(
            focKey,
            () => {
              'name': name,
              'count': 0.0,
              'totalAmount': 0.0,
              'category': '$category FOC',
              'details': [],
              'isFocItem': true,
            },
          );

          productMap[focKey]!['count'] += focCount;
        }
      }
    }
    print("🔴 totalVatAmount: $totalVatAmount");
    // ----------------------------------------------------------
    // AGGREGATE + RECALCULATE TOTALS (IMPORTANT)
    // ----------------------------------------------------------
    productMap.forEach((key, item) {
      List details = item['details'] ?? [];
      if (details.isEmpty) return;

      final filteredDetails = aggregateDetailsByUnitPrice(details)
          .where((d) => (d['quantity'] ?? d['deposit'] ?? 0) > 0)
          .toList();

      item['details'] = filteredDetails;
      if (key == "Water") {
        print("🟡 WATER AFTER AGGREGATE:");
        for (var d in filteredDetails) {
          print(
              "🟡   qty: ${d['quantity']}, unitPrice: ${d['unitPrice']}, amount: ${d['amount']}");
        }
      }
      item['totalAmount'] = filteredDetails.fold(
        0.0,
        (sum, d) => sum + ((d['amount'] ?? 0.0) as num).toDouble(),
      );
      if (key == "Water") {
        print("🟢 WATER FINAL totalAmount: ${item['totalAmount']}");
      }
    });

    // ----------------------------------------------------------
    // CONVERT TO LIST
    // ----------------------------------------------------------
    totalSalesProductsHistory = productMap.values
        .where((item) =>
            (item['count'] ?? 0) > 0 || (item['totalAmount'] ?? 0) > 0)
        .toList();

    // ----------------------------------------------------------
    // SUMMARY ROW
    // ----------------------------------------------------------
    print(
        "🔴 fold total before vat: ${totalSalesProductsHistory.fold(0.0, (a, b) => a + (b['totalAmount'] ?? 0.0))}");
    totalSalesProductsHistory.add({
      'name': 'Total',
      'count': totalSalesProductsHistory.fold(
          0.0, (a, b) => a + (b['count'] ?? 0.0)),
      // 'totalAmount': totalSalesProductsHistory.fold(
      //     0.0, (a, b) => a + (b['totalAmount'] ?? 0.0)),
      'totalAmount': totalSalesProductsHistory.fold(
              0.0, (a, b) => a + (b['totalAmount'] ?? 0.0)) +
          totalVatAmount,
      'category': 'Total',
      'details': []
    });

    notifyListeners();
  }

  List<Map<String, dynamic>> customersByPaymentTypeList = [];

  // ================= Sales by Card — Payment Type Filter =================
  String selectedSalesByCardType = 'All';
  String get selectedType => selectedSalesByCardType;

  Future<DocumentSnapshot<Map<String, dynamic>>>? _cardTypesFuture;
  Future<DocumentSnapshot<Map<String, dynamic>>> get cardTypesFuture =>
      _cardTypesFuture ??= FirebaseFirestore.instance
          .collection('PAYMENT_TYPES')
          .doc('PAYMENT_TYPES')
          .get();

  void clearCardTypesCache() {
    _cardTypesFuture = null;
  }

  void setSelectedSalesByCardType(String type) {
    selectedSalesByCardType = type;
    notifyListeners();
  }

  void resetCardTypeFilter({bool notify = false}) {
    selectedSalesByCardType = 'All';
    if (notify) notifyListeners();
  }

  List<Map<String, dynamic>> getFilteredSalesByCardList(List list) {
    if (selectedSalesByCardType == 'All') return List<Map<String, dynamic>>.from(list);
    return list.where((item) {
      if (item is! Map) return false;
      String cardTypeValue = '';
      if (item['CARD_TYPE'] is Map) {
        final t = item['CARD_TYPE']['TYPE'] ?? item['CARD_TYPE']['type'];
        if (t != null && t.toString().trim().isNotEmpty) {
          cardTypeValue = t.toString().trim();
        }
      } else if (item['CARD_TYPE'] is String && item['CARD_TYPE'].toString().trim().isNotEmpty) {
        cardTypeValue = item['CARD_TYPE'].toString().trim();
      }

      if (cardTypeValue.isEmpty) {
        final ct = item['cardType'] ?? item['card_type'] ?? item['paymentMethod'];
        if (ct is Map) {
          final t = ct['TYPE'] ?? ct['type'];
          if (t != null && t.toString().trim().isNotEmpty) {
            cardTypeValue = t.toString().trim();
          }
        } else if (ct != null && ct.toString().trim().isNotEmpty) {
          cardTypeValue = ct.toString().trim();
        }
      }
      return cardTypeValue.toLowerCase() == selectedSalesByCardType.toLowerCase();
    }).toList().cast<Map<String, dynamic>>();
  }

  List<Map<String, dynamic>> getFilteredList(List list) =>
      getFilteredSalesByCardList(list);

  Future<void> fetchCustomersByPaymentType(
      String staffId, String fromWhere)
  async {
    customersByPaymentTypeList.clear();

    DateTime startDate = DateTime(selectedCashierDateTime.year,
        selectedCashierDateTime.month, selectedCashierDateTime.day);
    DateTime endDate = DateTime(
        selectedCashierDateTime.year,
        selectedCashierDateTime.month,
        selectedCashierDateTime.day,
        23,
        59,
        59,
        999);

    // 🔽 Convert to String
    String startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";

    String endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    QuerySnapshot<Map<String, dynamic>>? billsSnapshot;

    switch (fromWhere) {
      case "CASH":
        billsSnapshot = await db
            .collection('BILLS')
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("CASH", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .get();
        break;

      case "CARD":
        billsSnapshot = await db
            .collection('BILLS')
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("CARD", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .get();
        break;

      case "CREDIT":
        billsSnapshot = await db
            .collection('BILLS')
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .get();
        break;

      case "LOST":
        billsSnapshot = await db
            .collection("SERVICE_AGREEMENTS")
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .get();
        break;
      case "ONLINE":
        billsSnapshot = await db
            .collection('BILLS')
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("BANK_AMOUNT", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .get();
        break;
    }
    final serviceSnapshot = await db
        .collection('SERVICE_AGREEMENTS')
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
        .get();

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
      } else if (fromWhere == "ONLINE") {
        totalAmount = (data["BANK_AMOUNT"] ?? 0).toDouble();
      } else {
        totalAmount = (data[fromWhere] ?? 0).toDouble();
      }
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
// ---------------- M_FOC BOTTLES (Added) ----------------
      if (data.containsKey("M_FOC_BOTTLES")) {
        final mFoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
        if (mFoc > 0) {
          productsList.add({
            'productName': "M FOC Bottle",
            'category': "FOC Bottle", // Grouping under same category
            'price': 0.0,
            'qty': mFoc,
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
        final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;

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

      if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
        final Map<String, dynamic> productsMap =
            Map<String, dynamic>.from(data["PRODUCTS"]);

        productsMap.forEach((key, value) {
          if (value is Map) {
            final product = Map<String, dynamic>.from(value);
            final plan = product["PLAN"] ?? "";
            final category = product["CATEGORY"] ?? "";
            final agreementType = product["AGREEMENT_TYPE"] ?? "";

            ///  SKIP CONDITIONS
            if ((category == "Accessories" && plan == "Facility") &&
                (agreementType == "NEW" || agreementType == "EXTRA")) {
              return;
            }
            final String productStatus =
                (product["PRODUCT_STATUS"] ?? '').toString();
            if (productStatus == 'COUPON_PRODUCT') return;
            // 🔹 Use different parsing rules for LOST (SERVICE_AGREEMENTS)
            if (fromWhere == "LOST") {
              final int focCount = (product["FOC"] ?? 0) as int;
              final double normalQty = (product["QUANTITY"] ?? 0).toDouble();
              if (normalQty > 0) {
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
                  'qty': normalQty,
                  'agreementType': product["AGREEMENT_TYPE"] ?? "",
                  'plan': product["PLAN"] ?? "",
                  'billId': product["BILL_ID"] ?? "",
                  'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
                  'imageUrl': product["IMAGE_URL"] ?? "",
                });
              }
              if (focCount > 0) {
                productsList.add({
                  'productName': "${product["NAME"] ?? ""}(FOC)",
                  'category': product["CATEGORY"] ?? "",
                  'price': 0.0,
                  'qty': focCount.toDouble(),
                  'agreementType': product["AGREEMENT_TYPE"] ?? "",
                  'plan': product["PLAN"] ?? "",
                  'productId': product["PRODUCT_ID"] ?? "",
                  'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
                  'imageUrl': product["IMAGE_URL"] ?? "",
                });
              }
            } else {
              final int focCount = (product["FOC"] ?? 0) as int;
              final double normalQty = (product["QUANTITY"] ?? 0).toDouble();
              if (normalQty > 0) {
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
                  'qty': normalQty,
                  'agreementType': product["AGREEMENT_TYPE"] ?? "",
                  'plan': product["PLAN"] ?? "",
                  'productId': product["PRODUCT_ID"] ?? "",
                  'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
                  'imageUrl': product["IMAGE_URL"] ?? "",
                });
              }

              if (focCount > 0) {
                productsList.add({
                  'productName': "${product["NAME"] ?? ""}(FOC)",
                  'category': product["CATEGORY"] ?? "",
                  'price': 0.0,
                  'qty': focCount.toDouble(),
                  'agreementType': product["AGREEMENT_TYPE"] ?? "",
                  'plan': product["PLAN"] ?? "",
                  'productId': product["PRODUCT_ID"] ?? "",
                  'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
                  'imageUrl': product["IMAGE_URL"] ?? "",
                });
              }
            }
          }
        });
      }

      customersByPaymentTypeList.add({
        'customer name': data["CUSTOMER_NAME"] ?? "",
        'route': data["ROUTE_NUMBER"] ?? "",
        'customer phone': data["CUSTOMER_PHONE"] ?? "",
        'customer id': data["CUSTOMER_ID"] ?? "",
        'totalAmount': totalAmount,
        // 'time': data["ADDED_BY_DATE"] != null
        //     ? data["ADDED_BY_DATE"].toDate()
        //     : DateTime.now(),
        'products': productsList,
        'paymentMethod':
            (data["BANK_TYPE"] is Map) ? (data["BANK_TYPE"]["TYPE"] ?? "") : "",
        'cardType':
            (data["CARD_TYPE"] is Map) ? (data["CARD_TYPE"]["TYPE"] ?? "") : "",
        'CARD_TYPE': data["CARD_TYPE"],
        'time': data["ADDED_BY_DATE"] != null
            ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
            : DateTime.now(),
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
      if (agreementType == "LOST" &&
          data["APPROVED_CREDIT_CUSTOMER"] == "APPROVED") {
        List<Map<String, dynamic>> productsList = [];

        if (data.containsKey("FIVE_GALLON_BOTTLE")) {
          final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
          final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;
          final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();

          if (totalQty > 0) {
            productsList.add({
              'productName': "Five Gallon Bottle(Lost)",
              'category': "Five Gallon Bottle(Lost)",
              'price': 0.0,
              'qty': totalQty.toDouble(),
              'agreementType': "LOST",
              'plan': "",
              'productId': "",
              'returnProductId': "",
              'imageUrl': "",
            });
          }
        }

        final productsMap =
            (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
                ? Map<String, dynamic>.from(data["PRODUCTS"])
                : {};

        productsMap.forEach((key, value) {
          if (value is Map) {
            final product = Map<String, dynamic>.from(value);
            final productName = product["NAME"] ?? "";
            final category = product["CATEGORY"] ?? "";
            final plan = product["PLAN"] ?? "";
            final agreementType = product["AGREEMENT_TYPE"] ?? "";

            ///  SKIP CONDITIONS
            if ((category == "Accessories" && plan == "Facility") &&
                (agreementType == "NEW" || agreementType == "EXTRA")) {
              return;
            }
            final String productStatus =
                (product["PRODUCT_STATUS"] ?? '').toString();
            if (productStatus == 'COUPON_PRODUCT') return;
            productsList.add({
              'productName': "$productName(Lost)",
              'category': product["CATEGORY"] ?? "",
              'price': (product["PRICE"] ?? 0).toDouble(),
              'qty': (product["QUANTITY"] ?? 0).toDouble(),
              'agreementType': "LOST",
              'plan': product["PLAN"] ?? "",
              'productId': product["PRODUCT_ID"] ?? "",
              'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
              'imageUrl': product["IMAGE_URL"] ?? "",
            });
          }
        });

        customersByPaymentTypeList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'route': data["ROUTE_NUMBER"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
          'by card': 0.0,
          'totalAmount': (data["TOTAL_PRICE"] ?? 0).toDouble(),
          'time': data["ADDED_BY_DATE"] != null
              ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
              : DateTime.now(),
          'products': productsList,
        });

        continue;
      }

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
        final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;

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
        if (agreementType == "CANCEL" &&
            fromWhere != "LOST" &&
            fromWhere != "ONLINE") {
          print("wsdffffffffffffff");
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
          final category = product["CATEGORY"] ?? "";
          final agreementType = product["AGREEMENT_TYPE"] ?? "";

          ///  SKIP CONDITIONS
          if ((category == "Accessories" && plan == "Facility") &&
              (agreementType == "NEW" || agreementType == "EXTRA")) {
            return;
          }
          final String productStatus =
              (product["PRODUCT_STATUS"] ?? '').toString();
          if (productStatus == 'COUPON_PRODUCT') return;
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

      if (agreementType == "CANCEL" &&
          fromWhere != "LOST" &&
          fromWhere != "ONLINE") {
        print("eeeeeeeeeeeeeee");
        customersByPaymentTypeList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'route': data["ROUTE_NUMBER"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'by cash': (data["CASH"] ?? 0).toDouble(),
          'by card': (data["CARD"] ?? 0).toDouble(),
          'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
          'time': data["ADDED_BY_DATE"] != null
              ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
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
          'by cash': (data["CASH"] ?? 0).toDouble(),
          'by card': (data["CARD"] ?? 0).toDouble(),
          'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
          'time': data["ADDED_BY_DATE"] != null
              ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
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

  Future<void> fetchCustomersByRoute(
      String routeId, String fromWhere, String regionId)
  async {
    customersByPaymentTypeList.clear();
    print("sddddddddddddddddd");
    print(routeId);
    print(regionId);
    DateTime startDate = DateTime(selectedCashierDateTime.year,
        selectedCashierDateTime.month, selectedCashierDateTime.day);
    DateTime endDate = DateTime(
        selectedCashierDateTime.year,
        selectedCashierDateTime.month,
        selectedCashierDateTime.day,
        23,
        59,
        59,
        999);

    final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

// ✅ Convert to String
    String startDateStr = formatter.format(startDate);
    String endDateStr = formatter.format(endDate);
    QuerySnapshot<Map<String, dynamic>>? billsSnapshot;

    switch (fromWhere) {
      case "CASH":
        billsSnapshot = await db
            .collection('BILLS')
            .where("ROUTE_NUMBER", isEqualTo: routeId)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("REGION_ID", isEqualTo: regionId)
            .where("CASH", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .get();
        break;

      case "CARD":
        billsSnapshot = await db
            .collection('BILLS')
            .where("ROUTE_NUMBER", isEqualTo: routeId)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("REGION_ID", isEqualTo: regionId)
            .where("CARD", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .get();
        break;

      case "CREDIT":
        billsSnapshot = await db
            .collection('BILLS')
            .where("ROUTE_NUMBER", isEqualTo: routeId)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("REGION_ID", isEqualTo: regionId)
            .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .get();
        break;

      case "LOST":
        billsSnapshot = await db
            .collection("SERVICE_AGREEMENTS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeId)
            .where('ADDED_ADMIN_TYPE', whereIn: ['SALESMAN', 'DRIVER'])
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .get();
        break;
      case "ONLINE":
        billsSnapshot = await db
            .collection('BILLS')
            .where("ROUTE_NUMBER", isEqualTo: routeId)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("REGION_ID", isEqualTo: regionId)
            .where("BANK_AMOUNT", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .get();
        break;
    }
    final serviceSnapshot = await db
        .collection('SERVICE_AGREEMENTS')
        .where("ROUTE_NUMBER", isEqualTo: routeId)
        .where('ADDED_ADMIN_TYPE', whereIn: ['SALESMAN', 'DRIVER'])
        .where("REGION_ID", isEqualTo: regionId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
        .get();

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
      } else if (fromWhere == "ONLINE") {
        // ★ NEW
        totalAmount = (data["BANK_AMOUNT"] ?? 0).toDouble();
      } else {
        totalAmount = (data[fromWhere] ?? 0).toDouble();
      }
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
// ---------------- M_FOC BOTTLES (Added) ----------------
      if (data.containsKey("M_FOC_BOTTLES")) {
        final mFoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
        if (mFoc > 0) {
          productsList.add({
            'productName': "M FOC Bottle",
            'category': "FOC Bottle", // Grouping under same category
            'price': 0.0,
            'qty': mFoc,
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
        final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;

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

      if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
        final Map<String, dynamic> productsMap =
            Map<String, dynamic>.from(data["PRODUCTS"]);

        productsMap.forEach((key, value) {
          if (value is Map) {
            final product = Map<String, dynamic>.from(value);
            final plan = product["PLAN"] ?? "";
            final category = product["CATEGORY"] ?? "";
            final agreementType = product["AGREEMENT_TYPE"] ?? "";

            ///  SKIP CONDITIONS
            if ((category == "Accessories" && plan == "Facility") &&
                (agreementType == "NEW" || agreementType == "EXTRA")) {
              return;
            }
            final String productStatus =
                (product["PRODUCT_STATUS"] ?? '').toString();
            if (productStatus == 'COUPON_PRODUCT') return;
            // 🔹 Use different parsing rules for LOST (SERVICE_AGREEMENTS)
            if (fromWhere == "LOST") {
              final int focCount = (product["FOC"] ?? 0) as int;
              final double normalQty = (product["QUANTITY"] ?? 0).toDouble();
              if (normalQty > 0) {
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
                  'qty': normalQty,
                  'agreementType': product["AGREEMENT_TYPE"] ?? "",
                  'plan': product["PLAN"] ?? "",
                  'billId': product["BILL_ID"] ?? "",
                  'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
                  'imageUrl': product["IMAGE_URL"] ?? "",
                });
              }
              if (focCount > 0) {
                productsList.add({
                  'productName': "${product["NAME"] ?? ""}(FOC)",
                  'category': product["CATEGORY"] ?? "",
                  'price': 0.0,
                  'qty': focCount.toDouble(),
                  'agreementType': product["AGREEMENT_TYPE"] ?? "",
                  'plan': product["PLAN"] ?? "",
                  'productId': product["PRODUCT_ID"] ?? "",
                  'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
                  'imageUrl': product["IMAGE_URL"] ?? "",
                });
              }
            } else {
              final int focCount = (product["FOC"] ?? 0) as int;
              final double normalQty = (product["QUANTITY"] ?? 0).toDouble();
              if (normalQty > 0) {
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
                  'qty': normalQty,
                  'agreementType': product["AGREEMENT_TYPE"] ?? "",
                  'plan': product["PLAN"] ?? "",
                  'productId': product["PRODUCT_ID"] ?? "",
                  'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
                  'imageUrl': product["IMAGE_URL"] ?? "",
                });
              }

              if (focCount > 0) {
                productsList.add({
                  'productName': "${product["NAME"] ?? ""}(FOC)",
                  'category': product["CATEGORY"] ?? "",
                  'price': 0.0,
                  'qty': focCount.toDouble(),
                  'agreementType': product["AGREEMENT_TYPE"] ?? "",
                  'plan': product["PLAN"] ?? "",
                  'productId': product["PRODUCT_ID"] ?? "",
                  'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
                  'imageUrl': product["IMAGE_URL"] ?? "",
                });
              }
            }
          }
        });
      }

      customersByPaymentTypeList.add({
        'customer name': data["CUSTOMER_NAME"] ?? "",
        'route': data["ROUTE_NUMBER"] ?? "",
        'customer phone': data["CUSTOMER_PHONE"] ?? "",
        'customer id': data["CUSTOMER_ID"] ?? "",
        'totalAmount': totalAmount,
        'products': productsList,
        'paymentMethod':
            (data["BANK_TYPE"] is Map) ? (data["BANK_TYPE"]["TYPE"] ?? "") : "",
        'cardType':
            (data["CARD_TYPE"] is Map) ? (data["CARD_TYPE"]["TYPE"] ?? "") : "",
        'CARD_TYPE': data["CARD_TYPE"],
        'time': parseDateSafely(data["ADDED_BY_DATE"]),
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
      if (agreementType == "LOST" &&
          data["APPROVED_CREDIT_CUSTOMER"] == "APPROVED") {
        List<Map<String, dynamic>> productsList = [];

        if (data.containsKey("FIVE_GALLON_BOTTLE")) {
          final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
          final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;
          final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();

          if (totalQty > 0) {
            productsList.add({
              'productName': "Five Gallon Bottle(Lost)",
              'category': "Five Gallon Bottle(Lost)",
              'price': 0.0,
              'qty': totalQty.toDouble(),
              'agreementType': "LOST",
              'plan': "",
              'productId': "",
              'returnProductId': "",
              'imageUrl': "",
            });
          }
        }

        final productsMap =
            (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
                ? Map<String, dynamic>.from(data["PRODUCTS"])
                : {};

        productsMap.forEach((key, value) {
          if (value is Map) {
            final product = Map<String, dynamic>.from(value);
            final productName = product["NAME"] ?? "";
            final category = product["CATEGORY"] ?? "";
            final plan = product["PLAN"] ?? "";
            final agreementType = product["AGREEMENT_TYPE"] ?? "";

            ///  SKIP CONDITIONS
            if ((category == "Accessories" && plan == "Facility") &&
                (agreementType == "NEW" || agreementType == "EXTRA")) {
              return;
            }
            final String productStatus =
                (product["PRODUCT_STATUS"] ?? '').toString();
            if (productStatus == 'COUPON_PRODUCT') return;
            productsList.add({
              'productName': "$productName(Lost)",
              'category': product["CATEGORY"] ?? "",
              'price': (product["PRICE"] ?? 0).toDouble(),
              'qty': (product["QUANTITY"] ?? 0).toDouble(),
              'agreementType': "LOST",
              'plan': product["PLAN"] ?? "",
              'productId': product["PRODUCT_ID"] ?? "",
              'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
              'imageUrl': product["IMAGE_URL"] ?? "",
            });
          }
        });

        customersByPaymentTypeList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'route': data["ROUTE_NUMBER"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
          'by card': 0.0,
          'totalAmount': (data["TOTAL_PRICE"] ?? 0).toDouble(),
          'time': parseDateSafely(data["ADDED_BY_DATE"]),
          'products': productsList,
        });

        continue;
      }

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
        final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;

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
        if (agreementType == "CANCEL" &&
            fromWhere != "LOST" &&
            fromWhere != "ONLINE") {
          print("wsdffffffffffffff");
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
          final category = product["CATEGORY"] ?? "";
          final agreementType = product["AGREEMENT_TYPE"] ?? "";

          ///  SKIP CONDITIONS
          if ((category == "Accessories" && plan == "Facility") &&
              (agreementType == "NEW" || agreementType == "EXTRA")) {
            return;
          }
          final String productStatus =
              (product["PRODUCT_STATUS"] ?? '').toString();
          if (productStatus == 'COUPON_PRODUCT') return;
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

      if (agreementType == "CANCEL" &&
          fromWhere != "LOST" &&
          fromWhere != "ONLINE") {
        print("eeeeeeeeeeeeeee");
        customersByPaymentTypeList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'route': data["ROUTE_NUMBER"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'by cash': (data["CASH"] ?? 0).toDouble(),
          'by card': (data["CARD"] ?? 0).toDouble(),
          'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
          'time': parseDateSafely(data["ADDED_BY_DATE"]),
          'products': productsList,
        });
      } else if (agreementType == "LOST") {
        print("fffffffffffffffff");

        customersByPaymentTypeList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'route': data["ROUTE_NUMBER"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'by cash': (data["CASH"] ?? 0).toDouble(),
          'by card': (data["CARD"] ?? 0).toDouble(),
          'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
          'time': parseDateSafely(data["ADDED_BY_DATE"]),
          'products': productsList,
        });
      } else {
        print("rggggggggggggggggg");

        continue;
      }
    }

    notifyListeners();
  }

  List<Map<String, dynamic>> customersByCashReceivedList = [];
  // Future<void> fetchCustomersByCashReceived(
  //     String staffId,
  //     DateTime startDate,
  //     DateTime endDate,
  //     )
  // async {
  //   customersByCashReceivedList.clear();
  //
  //   try {
  //     final billsSnapshot = await db
  //         .collection('BILLS')
  //         .where("ADDED_BY_ID", isEqualTo: staffId)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //         .where("CUSTOMER_CATEGORY", whereIn: [
  //       "Residence Customer",
  //       "Watchman",
  //       "Corporate Customer",
  //       "Shop"
  //     ])
  //         .get();
  //
  //     customersByCashReceivedList.clear();
  //
  //     for (var doc in billsSnapshot.docs) {
  //       final data = doc.data();
  //
  //       // ✅ Extract PRODUCTS map safely
  //       final Map<String, dynamic> productsMap =
  //       (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //           ? Map<String, dynamic>.from(data["PRODUCTS"])
  //           : {};
  //
  //       List<Map<String, dynamic>> productsList = [];
  //       if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //         final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //
  //         final qty = (fg["TOTAL_COUNT"] ?? 0).toDouble();
  //         final price =data["AGREEMENT_TYPE"]!= "LOST"? (data["CUSTOMER_PRICE"] ?? 0).toDouble(): (fg["DEPOSIT_PRICE"] ?? 0).toDouble();
  //
  //         if (qty > 0) {
  //           productsList.add({
  //             'productName': data["AGREEMENT_TYPE"]== "LOST"?"Five Gallon Bottle(Lost)":"Water",
  //             'category':data["AGREEMENT_TYPE"]==  "LOST"?"Five Gallon Bottle(Lost)":"Water",
  //             'price': price,
  //             'qty': qty,
  //             'agreementType': "",
  //             'plan': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       }
  //       // // ✅ Convert each product entry into a structured list
  //       // List<Map<String, dynamic>> productsList = [];
  //       // if (data['FILLED_FIVE_GALLON_BOTTLE'] != null) {
  //       //   int fiveGallon = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
  //       //   if (fiveGallon > 0) {
  //       //     productsList.add({
  //       //       'productName': 'Water',
  //       //       'category': 'Water',
  //       //       'price': data['CUSTOMER_PRICE'] ?? 6.5,
  //       //       'qty': fiveGallon.toDouble(),
  //       //       'agreementType': '',
  //       //       'plan': '',
  //       //       'productId': '',
  //       //       'returnProductId': '',
  //       //       'imageUrl': '',
  //       //     });
  //       //   }
  //       // }
  //       productsMap.forEach((key, value) {
  //         if (value is Map) {
  //           final product = Map<String, dynamic>.from(value);
  //           productsList.add({
  //             'productName': product["NAME"] ?? "",
  //             'category': product["CATEGORY"] ?? "",
  //             'price':product["PLAN"]=="Facility"?0.0: (product["PRICE"] ?? 0).toDouble(),
  //             'qty': (product["QUANTITY"] ?? 0).toDouble(),
  //             'agreementType': product["AGREEMENT_TYPE"] ?? "",
  //             'plan': product["PLAN"] ?? "",
  //             'productId': product["PRODUCT_ID"] ?? "",
  //             'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //             'imageUrl': product["IMAGE_URL"] ?? "",
  //           });
  //         }
  //       });
  //
  //       // ✅ Add complete customer + product details
  //       customersByCashReceivedList.add({
  //         'customer name': data["CUSTOMER_NAME"] ?? "",
  //         'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //         'customer id': data["CUSTOMER_ID"] ?? "",
  //         'by cash': (data["CASH"] ?? 0).toDouble(),
  //         'by card': (data["CARD"] ?? 0).toDouble(),
  //         'totalAmount': (data["GRAND_TOTAL"] ?? 0).toDouble(),
  //         'time': data["ADDED_BY_DATE"] != null
  //             ? data["ADDED_BY_DATE"].toDate()
  //             : DateTime.now(),
  //         'products': productsList, // 👈 contains all purchased items
  //       });
  //     }
  //
  //     notifyListeners();
  //   } catch (e, stack) {
  //     print("❌ Error fetching customers by cash received: $e");
  //     print(stack);
  //   }
  // }

  Future<void> fetchCustomersByCashReceived(
    String staffId,
    DateTime startDate,
    DateTime endDate,
  )
  async {
    customersByCashReceivedList.clear();
// Convert DateTime to String (YYYY-MM-DD HH:mm:ss)
    String startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";

    String endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    print("Start Date:eeee $startDateStr");
    print("End Date: $endDateStr");
    try {
      final billsSnapshot = await db
          .collection('BILLS')
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .get();

      final serviceSnapshot = await db
          .collection('SERVICE_AGREEMENTS')
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .get();

      customersByCashReceivedList.clear();

      for (var doc in billsSnapshot.docs) {
        print(doc.id);
        print("doc.id");
        final data = doc.data();
        if (data["CREDIT_CUSTOMER"] == "YES") {
          continue;
        }
        final grandTotal = (data["GRAND_TOTAL"] ?? 0).toDouble();
        final paymentTypeList = data["PAYMENT_TYPE"] as List<dynamic>? ?? [];
        final isCouponOnlySale = grandTotal == 0;

        final List<dynamic> agreements = data["AGREEMENTS"] != null
            ? List<dynamic>.from(data["AGREEMENTS"])
            : [];
        bool isCancelled = agreements.contains("CANCELLED");
        bool isLost = agreements.contains("LOST");

        final agreementType = data["AGREEMENT_TYPE"] ?? "";
        final billType = data["BILL_TYPE"] ?? "";

        if (agreementType == "CANCEL") continue;
        if (agreementType != "NEW" &&
            agreementType != "EXTRA" &&
            billType != "SALE") {
          if ((isCouponOnlySale && agreementType != "RETURN") ||
              agreementType == "CANCEL" ||
              (isCancelled && isLost)) {
            continue;
          }
        }

        final Map<String, dynamic> productsMap =
            (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
                ? Map<String, dynamic>.from(data["PRODUCTS"])
                : {};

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

        // ---------------- M-FOC ----------------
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

        // ---------------- FIVE GALLON BOTTLE ----------------
        if (data.containsKey("FIVE_GALLON_BOTTLE")) {
          final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
          final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;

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
            if (facilityCount > 0) {
              productsList.add({
                'productName': "Five Gallon Bottle(Lost)",
                'category': "Five Gallon Bottle(Lost)",
                'price': docDepositPrice,
                'qty': facilityCount.toDouble(),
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
          // if (mainQty > 0 && agreementType == "LOST") {
          //   final name = "Five Gallon Bottle(Lost)";
          //   productsList.add({
          //     'productName': name,
          //     'category': name,
          //     'price': price,
          //     'qty': totalQty.toDouble(),
          //     'agreementType': agreementType,
          //     'plan': "",
          //     'productId': "",
          //     'returnProductId': "",
          //     'imageUrl': "",
          //   });
          // }

          // ---------------- FILLED WATER ----------------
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

        // ---------------- PRODUCTS MAP ----------------
        productsMap.forEach((key, value) {
          if (value is Map) {
            final product = Map<String, dynamic>.from(value);
            print(
                "PRODUCT: ${product['NAME']} QTY: ${product['QUANTITY']} FOC: ${product['FOC']}");
            final plan = product["PLAN"] ?? "";
            final category = product["CATEGORY"] ?? "";

            if (category == "Accessories" && plan == "Facility") {
              return;
            }
            final String productStatus =
                (product["PRODUCT_STATUS"] ?? '').toString();
            if (productStatus == 'COUPON_PRODUCT') return;
            productsList.add({
              'productName': product["NAME"] ?? "",
              'category': product["CATEGORY"] ?? "",
              'price': data["AGREEMENT_TYPE"] == "LOST"
                  ? (product["PLAN"] == "Deposit"
                      ? 0.0
                      : (product["PRICE"] ?? 0).toDouble())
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
            final int focCount = (product["FOC"] ?? 0) as int;
            if (focCount > 0) {
              productsList.add({
                'productName': "${product["NAME"] ?? ""}(FOC)",
                'category': product["CATEGORY"] ?? "",
                'price': 0.0,
                'qty': focCount.toDouble(),
                'agreementType': product["AGREEMENT_TYPE"] ?? "",
                'plan': plan,
                'productId': product["PRODUCT_ID"] ?? "",
                'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
                'imageUrl': product["IMAGE_URL"] ?? "",
              });
            }
          }
        });

        // ---------------- COUPON_DATA (adds product rows) ----------------
        // Each entry in this map becomes a visible product row in the table.
        if (data["COUPON_DATA"] != null && data["COUPON_DATA"] is Map) {
          final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
          couponMap.forEach((key, value) {
            if (value is Map) {
              final coupon = Map<String, dynamic>.from(value);
              productsList.add({
                'productName': coupon["NAME"] ?? key,
                'category': "CouponBook", // ← FIX: UI will show 0.00 everywhere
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

        // ---------------- COUPON_DETAILS (NO product rows) ----------------
        // COUPON_DETAILS is an array of redeemed coupon leafs.
        // We do NOT add product rows for these — the amount is captured
        // in 'by coupon' below via data["COUPON"] and shown in the
        // Coupon column on the Water row in the UI.
        // (No code needed here — just don't process COUPON_DETAILS as rows.)

        if (agreementType == "RETURN" &&
            (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble() == 0) {
          continue;
        }
        if (productsList.isEmpty &&
            (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble() == 0 &&
            (data["CASH"] ?? 0).toDouble() == 0 &&
            (data["CARD"] ?? 0).toDouble() == 0) {
          continue;
        }

        customersByCashReceivedList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'route': data["ROUTE_NUMBER"] ?? "",
          'by cash': (data["CASH"] ?? 0).toDouble(),
          'by card': (data["CARD"] ?? 0).toDouble(),
          'by online': (data["BANK_AMOUNT"] ?? 0).toDouble(),
          // 'by coupon': (data["COUPON"] ?? 0).toDouble(),
          'by coupon': () {
            double couponTotal = 0.0;
            if (data["COUPON_DETAILS"] != null &&
                data["COUPON_DETAILS"] is List) {
              for (var entry in (data["COUPON_DETAILS"] as List)) {
                if (entry is Map) {
                  couponTotal +=
                      ((entry["total_amount"] ?? 0) as num).toDouble();
                }
              }
            }
            return couponTotal;
          }(),
          'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
              (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
          'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
              (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
          'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
          'time': data["ADDED_BY_DATE"] != null
              ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
              : DateTime.now(),
          'products': productsList,
        });
      }

      // ================================================================
      // SERVICE AGREEMENTS
      // ================================================================
      for (var doc in serviceSnapshot.docs) {
        final data = doc.data();

        final List<dynamic> agreements = data["AGREEMENTS"] != null
            ? List<dynamic>.from(data["AGREEMENTS"])
            : [];

        bool isCancelled = agreements.contains("CANCELLED");
        bool isLost = agreements.contains("LOST");

        final agreementType = data["AGREEMENT_TYPE"] ?? "";

        // ---- LOST + already has a bill entry → merge products into existing ----
        if (agreementType == "LOST" && isCancelled && isLost) {
          final customerId = data["CUSTOMER_ID"] ?? "";
          Map<String, dynamic>? existingCustomer;
          try {
            existingCustomer = customersByCashReceivedList.firstWhere(
              (item) => item['customer id'] == customerId,
            );
          } catch (e) {
            existingCustomer = null;
          }

          if (existingCustomer != null) {
            List<Map<String, dynamic>> existingProducts =
                existingCustomer['products'];

            if (data.containsKey("FIVE_GALLON_BOTTLE")) {
              final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
              final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;
              final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
              final depositCount = (fg["DEPOSIT"] ?? 0).toInt();

              if (depositCount > 0) {
                existingProducts.add({
                  'productName': "Five Gallon Deposit(Lost)",
                  'category': "Five Gallon Deposit(Lost)",
                  'price': 0.0,
                  'qty': depositCount.toDouble(),
                  'agreementType': "LOST",
                  'plan': "",
                  'productId': "",
                  'returnProductId': "",
                  'imageUrl': "",
                });
              }

              final mainQty = totalQty - depositCount;
              if (mainQty > 0) {
                existingProducts.add({
                  'productName': "Five Gallon Bottle(Lost)",
                  'category': "Five Gallon Bottle(Lost)",
                  'price': 0.0,
                  'qty': mainQty.toDouble(),
                  'agreementType': "LOST",
                  'plan': "",
                  'productId': "",
                  'returnProductId': "",
                  'imageUrl': "",
                });
              }
            }

            final productsMap =
                (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
                    ? Map<String, dynamic>.from(data["PRODUCTS"])
                    : {};

            productsMap.forEach((key, value) {
              if (value is Map) {
                final product = Map<String, dynamic>.from(value);
                final plan = product["PLAN"] ?? "";
                final productName = product["NAME"] ?? "";
                final category = product["CATEGORY"] ?? "";

                if (category == "Accessories" &&
                    plan == "Facility" &&
                    agreementType != "LOST") {
                  return;
                }
                existingProducts.add({
                  'productName': "$productName(Lost)",
                  'category': product["CATEGORY"] ?? "",
                  'price': plan == "Deposit"
                      ? 0.0
                      : (product["PRICE"] ?? 0).toDouble(),
                  'qty': (product["QUANTITY"] ?? 0).toDouble(),
                  'agreementType': "LOST",
                  'plan': plan,
                  'productId': product["PRODUCT_ID"] ?? "",
                  'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
                  'imageUrl': product["IMAGE_URL"] ?? "",
                });
              }
            });
          }

          continue;
        }

        // ---- LOST + APPROVED credit customer ----
        if (agreementType == "LOST" &&
            data["APPROVED_CREDIT_CUSTOMER"] == "APPROVED") {
          List<Map<String, dynamic>> productsList = [];

          if (data.containsKey("FIVE_GALLON_BOTTLE")) {
            final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
            final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;
            final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
            if (totalQty > 0) {
              productsList.add({
                'productName': "Five Gallon Bottle(Lost)",
                'category': "Five Gallon Bottle(Lost)",
                'price': 0.0,
                'qty': totalQty.toDouble(),
                'agreementType': "LOST",
                'plan': "",
                'productId': "",
                'returnProductId': "",
                'imageUrl': "",
              });
            }
          }

          final productsMap =
              (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
                  ? Map<String, dynamic>.from(data["PRODUCTS"])
                  : {};

          productsMap.forEach((key, value) {
            if (value is Map) {
              final product = Map<String, dynamic>.from(value);
              final productName = product["NAME"] ?? "";
              final plan = product["PLAN"] ?? "";
              final category = product["CATEGORY"] ?? "";

              if (category == "Accessories" && plan == "Facility") {
                return;
              }
              productsList.add({
                'productName': "$productName(Lost)",
                'category': product["CATEGORY"] ?? "",
                'price': (product["PRICE"] ?? 0).toDouble(),
                'qty': (product["QUANTITY"] ?? 0).toDouble(),
                'agreementType': "LOST",
                'plan': product["PLAN"] ?? "",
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
            'route': data["ROUTE_NUMBER"] ?? "",
            'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
            'by card': 0.0,
            'by coupon': 0.0,
            'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
                (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
            'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
                (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
            'totalAmount': (data["TOTAL_PRICE"] ?? 0).toDouble(),
            'time': parseDateSafely(data["ADDED_BY_DATE"]),
            'products': productsList,
          });

          continue;
        }

        // ---- LOST + NOT approved credit customer ----
        if (agreementType == "LOST" &&
            data["APPROVED_CREDIT_CUSTOMER"] != "APPROVED") {
          final customerId = data["CUSTOMER_ID"] ?? "";
          bool alreadyExists = customersByCashReceivedList
              .any((item) => item['customer id'] == customerId);

          if (alreadyExists) {
            print("Duplicate removed: $customerId");
            continue;
          }

          List<Map<String, dynamic>> productsList = [];

          if (data.containsKey("FIVE_GALLON_BOTTLE")) {
            final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
            final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;
            final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
            if (totalQty > 0) {
              productsList.add({
                'productName': "Five Gallon Bottle(Lost)",
                'category': "Five Gallon Bottle(Lost)",
                'price': 0.0,
                'qty': totalQty.toDouble(),
                'agreementType': "LOST",
                'plan': "",
                'productId': "",
                'returnProductId': "",
                'imageUrl': "",
              });
            }
          }

          final productsMap =
              (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
                  ? Map<String, dynamic>.from(data["PRODUCTS"])
                  : {};

          productsMap.forEach((key, value) {
            if (value is Map) {
              final product = Map<String, dynamic>.from(value);
              final plan = product["PLAN"] ?? "";
              final category = product["CATEGORY"] ?? "";

              if (category == "Accessories" && plan == "Facility") {
                return;
              }
              productsList.add({
                'productName': product["NAME"] ?? "",
                'category': product["CATEGORY"] ?? "",
                'price': 0.0,
                'qty': (product["QUANTITY"] ?? 0).toDouble(),
                'agreementType': "LOST",
                'plan': product["PLAN"] ?? "",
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
            'route': data["ROUTE_NUMBER"] ?? "",
            'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
            'by card': 0.0,
            'by coupon': 0.0,
            'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
                (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
            'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
                (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
            'totalAmount': (data["TOTAL_PRICE"] ?? 0).toDouble(),
            'time': parseDateSafely(data["ADDED_BY_DATE"]),
            'products': productsList,
          });

          continue;
        }

        // ---- RETURN ----
        if (agreementType == "RETURN") {
          final customerId = data["CUSTOMER_ID"] ?? "";
          bool alreadyExists = customersByCashReceivedList
              .any((item) => item['customer id'] == customerId);
          if (alreadyExists) {
            print("RETURN skipped for duplicate customer: $customerId");
            continue;
          }
          if ((data["TOTAL_PRICE"] ?? 0).toDouble() == 0) {
            continue;
          }
          List<Map<String, dynamic>> productsList = [];

          if (data.containsKey("FIVE_GALLON_BOTTLE")) {
            final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
            final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;
            final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
            if (depositCount > 0) {
              productsList.add({
                'productName': "Five Gallon Deposit",
                'category': "Five Gallon Deposit",
                'price': -docDepositPrice,
                'qty': depositCount.toDouble(),
                'agreementType': "RETURN",
                'plan': "",
                'productId': "",
                'returnProductId': "",
                'imageUrl': "",
              });
            }
          }

          final productsMap =
              (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
                  ? Map<String, dynamic>.from(data["PRODUCTS"])
                  : {};

          productsMap.forEach((key, value) {
            if (value is Map) {
              final product = Map<String, dynamic>.from(value);
              final plan = product["PLAN"] ?? "";
              final category = product["CATEGORY"] ?? "";

              if (category == "Accessories" && plan == "Facility") {
                return;
              }
              productsList.add({
                'productName': product["NAME"] ?? "",
                'category': product["CATEGORY"] ?? "",
                'price': plan == "Deposit"
                    ? -20.0
                    : -(product["PRICE"] ?? 0).toDouble(),
                'qty': (product["QUANTITY"] ?? 0).toDouble(),
                'agreementType': "RETURN",
                'plan': plan,
                'productId': product["PRODUCT_ID"] ?? "",
                'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
                'imageUrl': product["IMAGE_URL"] ?? "",
              });
            }
          });

          final totalPrice = -(data["TOTAL_PRICE"] ?? 0).toDouble();

          customersByCashReceivedList.add({
            'customer name': data["CUSTOMER_NAME"] ?? "",
            'customer phone': data["CUSTOMER_PHONE"] ?? "",
            'customer id': data["CUSTOMER_ID"] ?? "",
            'route': data["ROUTE_NUMBER"] ?? "",
            'by cash': totalPrice,
            'by card': 0.0,
            'by coupon': 0.0,
            'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
                (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
            'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
                (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
            'totalAmount': totalPrice,
            'time': parseDateSafely(data["ADDED_BY_DATE"]),
            'products': productsList,
          });

          continue;
        }

        // ---- VALID SERVICE FILTER (CANCEL only at this point) ----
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
          final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;

          final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
          final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
          final facilityCount = (fg["FACILITY"] ?? 0).toInt();
          final mainQty = totalQty - depositCount;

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
                'price': 0.0,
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

        final productsMap =
            (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
                ? Map<String, dynamic>.from(data["PRODUCTS"])
                : {};

        productsMap.forEach((key, value) {
          if (value is Map) {
            final product = Map<String, dynamic>.from(value);
            final plan = product["PLAN"] ?? "";
            final productName = product["NAME"] ?? "";
            final category = product["CATEGORY"] ?? "";

            if (category == "Accessories" &&
                plan == "Facility" &&
                agreementType != "CANCEL") {
              return;
            }
            final displayName = agreementType == "CANCEL"
                ? "$productName(cancel)"
                : agreementType == "LOST"
                    ? "$productName(Lost)"
                    : productName;

            final qty = (product["QUANTITY"] ?? 0).toDouble();
            if (agreementType == "CANCEL" && qty <= 0) return;

            productsList.add({
              'productName': displayName,
              'category': product["CATEGORY"] ?? "",
              'price': agreementType == "LOST"
                  ? (plan == "Deposit"
                      ? 0.0
                      : (product["PRICE"] ?? 0).toDouble())
                  : (plan == "Facility"
                      ? 0.0
                      : (product["PRICE"] ?? 0).toDouble()),
              'qty': qty,
              'agreementType': product["AGREEMENT_TYPE"] ?? "",
              'plan': plan,
              'productId': product["PRODUCT_ID"] ?? "",
              'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
              'imageUrl': product["IMAGE_URL"] ?? "",
            });
          }
        });

        // ================= COUPON HANDLING =================
        double totalCouponAmount = 0;
        List<Map<String, dynamic>> couponDetails = [];

        if (data["COUPON_DETAILS"] != null && data["COUPON_DETAILS"] is List) {
          final List<dynamic> couponList =
              List<dynamic>.from(data["COUPON_DETAILS"]);

          for (var entry in couponList) {
            if (entry is! Map) continue;

            final coupon = Map<String, dynamic>.from(entry);

            final String couponName =
                (coupon["coupon_name"] ?? "").toString().trim();

            final int redeemedCount = (coupon["redeemed_count"] ?? 0) as int;

            final double leafPrice = (coupon["leaf_price"] ?? 0).toDouble();

            final double totalAmount = (coupon["total_amount"] ?? 0).toDouble();

            if (redeemedCount <= 0) continue;

            totalCouponAmount += totalAmount;

            couponDetails.add({
              "couponName": couponName,
              "quantity": redeemedCount.toDouble(),
              "unitPrice": leafPrice,
              "amount": totalAmount,
            });
          }
        }

        // ================= ATTACH COUPON TO WATER =================
        for (var product in productsList) {
          if (product['productName'] == "Water") {
            product['couponAmount'] = totalCouponAmount;
            product['couponDetails'] = couponDetails;
            product['cashAmount'] = (data["CASH"] ?? 0).toDouble();
            product['cardAmount'] = (data["CARD"] ?? 0).toDouble();
          }
        }

        // ================= ADD CUSTOMER =================
        customersByCashReceivedList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'route': data["ROUTE_NUMBER"] ?? "",
          'by cash': (data["CASH"] ?? 0).toDouble(),
          'by card': (data["CARD"] ?? 0).toDouble(),
          'by coupon': 0.0,
          // 'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
          'totalAmount': agreementType == "CANCEL"
              ? 0.0
              : (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
          'time': parseDateSafely(data["ADDED_BY_DATE"]),
          'products': productsList,
        });
      }

      notifyListeners();
    } catch (e, stack) {
      print("Error fetching customers by cash received: $e");
      print(stack);
    }
  }

  Future<void> fetchCustomersByRouteCashReceived(
    String routeId,
    regionId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    print("called aaa");

    final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

    // ✅ Convert to String
    String startDateStr = formatter.format(startDate);
    String endDateStr = formatter.format(endDate);

    customersByCashReceivedList.clear();
    try {
      final billsSnapshot = await db
          .collection('BILLS')
          .where("ROUTE_NUMBER", isEqualTo: routeId)
          .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .get();

      final serviceSnapshot = await db
          .collection('SERVICE_AGREEMENTS')
          .where("ROUTE_NUMBER", isEqualTo: routeId)
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .get();

      customersByCashReceivedList.clear();

      for (var doc in billsSnapshot.docs) {
        final data = doc.data();
        if (data["CREDIT_CUSTOMER"] == "YES") {
          continue;
        }
        final grandTotal = (data["GRAND_TOTAL"] ?? 0).toDouble();
        final paymentTypeList = data["PAYMENT_TYPE"] as List<dynamic>? ?? [];
        final isCouponOnlySale = grandTotal == 0;

        final List<dynamic> agreements = data["AGREEMENTS"] != null
            ? List<dynamic>.from(data["AGREEMENTS"])
            : [];
        bool isCancelled = agreements.contains("CANCELLED");
        bool isLost = agreements.contains("LOST");

        final agreementType = data["AGREEMENT_TYPE"] ?? "";
        final billType = data["BILL_TYPE"] ?? "";

        if (agreementType == "CANCEL") continue;
        if (agreementType != "NEW" &&
            agreementType != "EXTRA" &&
            billType != "SALE") {
          if ((isCouponOnlySale && agreementType != "RETURN") ||
              agreementType == "CANCEL" ||
              (isCancelled && isLost)) {
            continue;
          }
        }

        final Map<String, dynamic> productsMap =
            (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
                ? Map<String, dynamic>.from(data["PRODUCTS"])
                : {};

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

        // ---------------- M-FOC ----------------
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

        // ---------------- FIVE GALLON BOTTLE ----------------
        if (data.containsKey("FIVE_GALLON_BOTTLE")) {
          final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
          final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;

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
            if (facilityCount > 0) {
              productsList.add({
                'productName': "Five Gallon Bottle(Lost)",
                'category': "Five Gallon Bottle(Lost)",
                'price': docDepositPrice,
                'qty': facilityCount.toDouble(),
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
          // if (mainQty > 0 && agreementType == "LOST") {
          //   final name = "Five Gallon Bottle(Lost)";
          //   productsList.add({
          //     'productName': name,
          //     'category': name,
          //     'price': price,
          //     'qty': totalQty.toDouble(),
          //     'agreementType': agreementType,
          //     'plan': "",
          //     'productId': "",
          //     'returnProductId': "",
          //     'imageUrl': "",
          //   });
          // }

          // ---------------- FILLED WATER ----------------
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

        // ---------------- PRODUCTS MAP ----------------
        productsMap.forEach((key, value) {
          if (value is Map) {
            final product = Map<String, dynamic>.from(value);
            print(
                "PRODUCT: ${product['NAME']} QTY: ${product['QUANTITY']} FOC: ${product['FOC']}");
            final plan = product["PLAN"] ?? "";
            final category = product["CATEGORY"] ?? "";

            if (category == "Accessories" && plan == "Facility") {
              return;
            }
            final String productStatus =
                (product["PRODUCT_STATUS"] ?? '').toString();
            if (productStatus == 'COUPON_PRODUCT') return;
            productsList.add({
              'productName': product["NAME"] ?? "",
              'category': product["CATEGORY"] ?? "",
              'price': data["AGREEMENT_TYPE"] == "LOST"
                  ? (product["PLAN"] == "Deposit"
                      ? 0.0
                      : (product["PRICE"] ?? 0).toDouble())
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
            final int focCount = (product["FOC"] ?? 0) as int;
            if (focCount > 0) {
              productsList.add({
                'productName': "${product["NAME"] ?? ""}(FOC)",
                'category': product["CATEGORY"] ?? "",
                'price': 0.0,
                'qty': focCount.toDouble(),
                'agreementType': product["AGREEMENT_TYPE"] ?? "",
                'plan': plan,
                'productId': product["PRODUCT_ID"] ?? "",
                'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
                'imageUrl': product["IMAGE_URL"] ?? "",
              });
            }
          }
        });

        // ---------------- COUPON_DATA (adds product rows) ----------------
        // Each entry in this map becomes a visible product row in the table.
        if (data["COUPON_DATA"] != null && data["COUPON_DATA"] is Map) {
          final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
          couponMap.forEach((key, value) {
            if (value is Map) {
              final coupon = Map<String, dynamic>.from(value);
              productsList.add({
                'productName': coupon["NAME"] ?? key,
                'category': "CouponBook", // ← FIX: UI will show 0.00 everywhere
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

        // ---------------- COUPON_DETAILS (NO product rows) ----------------
        // COUPON_DETAILS is an array of redeemed coupon leafs.
        // We do NOT add product rows for these — the amount is captured
        // in 'by coupon' below via data["COUPON"] and shown in the
        // Coupon column on the Water row in the UI.
        // (No code needed here — just don't process COUPON_DETAILS as rows.)

        if (agreementType == "RETURN" &&
            (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble() == 0) {
          continue;
        }
        if (productsList.isEmpty &&
            (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble() == 0 &&
            (data["CASH"] ?? 0).toDouble() == 0 &&
            (data["CARD"] ?? 0).toDouble() == 0) {
          continue;
        }

        customersByCashReceivedList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'route': data["ROUTE_NUMBER"] ?? "",
          'by cash': (data["CASH"] ?? 0).toDouble(),
          'by card': (data["CARD"] ?? 0).toDouble(),
          'by online': (data["BANK_AMOUNT"] ?? 0).toDouble(),
          // 'by coupon': (data["COUPON"] ?? 0).toDouble(),
          'by coupon': () {
            double couponTotal = 0.0;
            if (data["COUPON_DETAILS"] != null &&
                data["COUPON_DETAILS"] is List) {
              for (var entry in (data["COUPON_DETAILS"] as List)) {
                if (entry is Map) {
                  couponTotal +=
                      ((entry["total_amount"] ?? 0) as num).toDouble();
                }
              }
            }
            return couponTotal;
          }(),
          'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
              (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
          'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
              (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
          'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
          'time': data["ADDED_BY_DATE"] != null
              ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
              : DateTime.now(),
          'products': productsList,
        });
      }

      // ================================================================
      // SERVICE AGREEMENTS
      // ================================================================
      for (var doc in serviceSnapshot.docs) {
        final data = doc.data();

        final List<dynamic> agreements = data["AGREEMENTS"] != null
            ? List<dynamic>.from(data["AGREEMENTS"])
            : [];

        bool isCancelled = agreements.contains("CANCELLED");
        bool isLost = agreements.contains("LOST");

        final agreementType = data["AGREEMENT_TYPE"] ?? "";

        // ---- LOST + already has a bill entry → merge products into existing ----
        if (agreementType == "LOST" && isCancelled && isLost) {
          final customerId = data["CUSTOMER_ID"] ?? "";
          Map<String, dynamic>? existingCustomer;
          try {
            existingCustomer = customersByCashReceivedList.firstWhere(
              (item) => item['customer id'] == customerId,
            );
          } catch (e) {
            existingCustomer = null;
          }

          if (existingCustomer != null) {
            List<Map<String, dynamic>> existingProducts =
                existingCustomer['products'];

            if (data.containsKey("FIVE_GALLON_BOTTLE")) {
              final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
              final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;
              final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
              final depositCount = (fg["DEPOSIT"] ?? 0).toInt();

              if (depositCount > 0) {
                existingProducts.add({
                  'productName': "Five Gallon Deposit(Lost)",
                  'category': "Five Gallon Deposit(Lost)",
                  'price': 0.0,
                  'qty': depositCount.toDouble(),
                  'agreementType': "LOST",
                  'plan': "",
                  'productId': "",
                  'returnProductId': "",
                  'imageUrl': "",
                });
              }

              final mainQty = totalQty - depositCount;
              if (mainQty > 0) {
                existingProducts.add({
                  'productName': "Five Gallon Bottle(Lost)",
                  'category': "Five Gallon Bottle(Lost)",
                  'price': 0.0,
                  'qty': mainQty.toDouble(),
                  'agreementType': "LOST",
                  'plan': "",
                  'productId': "",
                  'returnProductId': "",
                  'imageUrl': "",
                });
              }
            }

            final productsMap =
                (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
                    ? Map<String, dynamic>.from(data["PRODUCTS"])
                    : {};

            productsMap.forEach((key, value) {
              if (value is Map) {
                final product = Map<String, dynamic>.from(value);
                final plan = product["PLAN"] ?? "";
                final productName = product["NAME"] ?? "";
                final category = product["CATEGORY"] ?? "";

                if (category == "Accessories" &&
                    plan == "Facility" &&
                    agreementType != "LOST") {
                  return;
                }
                existingProducts.add({
                  'productName': "$productName(Lost)",
                  'category': product["CATEGORY"] ?? "",
                  'price': plan == "Deposit"
                      ? 0.0
                      : (product["PRICE"] ?? 0).toDouble(),
                  'qty': (product["QUANTITY"] ?? 0).toDouble(),
                  'agreementType': "LOST",
                  'plan': plan,
                  'productId': product["PRODUCT_ID"] ?? "",
                  'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
                  'imageUrl': product["IMAGE_URL"] ?? "",
                });
              }
            });
          }

          continue;
        }

        // ---- LOST + APPROVED credit customer ----
        if (agreementType == "LOST" &&
            data["APPROVED_CREDIT_CUSTOMER"] == "APPROVED") {
          List<Map<String, dynamic>> productsList = [];

          if (data.containsKey("FIVE_GALLON_BOTTLE")) {
            final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
            final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;
            final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
            if (totalQty > 0) {
              productsList.add({
                'productName': "Five Gallon Bottle(Lost)",
                'category': "Five Gallon Bottle(Lost)",
                'price': 0.0,
                'qty': totalQty.toDouble(),
                'agreementType': "LOST",
                'plan': "",
                'productId': "",
                'returnProductId': "",
                'imageUrl': "",
              });
            }
          }

          final productsMap =
              (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
                  ? Map<String, dynamic>.from(data["PRODUCTS"])
                  : {};

          productsMap.forEach((key, value) {
            if (value is Map) {
              final product = Map<String, dynamic>.from(value);
              final productName = product["NAME"] ?? "";
              final plan = product["PLAN"] ?? "";
              final category = product["CATEGORY"] ?? "";

              if (category == "Accessories" && plan == "Facility") {
                return;
              }
              productsList.add({
                'productName': "$productName(Lost)",
                'category': product["CATEGORY"] ?? "",
                'price': (product["PRICE"] ?? 0).toDouble(),
                'qty': (product["QUANTITY"] ?? 0).toDouble(),
                'agreementType': "LOST",
                'plan': product["PLAN"] ?? "",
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
            'route': data["ROUTE_NUMBER"] ?? "",
            'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
            'by card': 0.0,
            'by coupon': 0.0,
            'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
                (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
            'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
                (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
            'totalAmount': (data["TOTAL_PRICE"] ?? 0).toDouble(),
            'time': parseDateSafely(data["ADDED_BY_DATE"]),
            'products': productsList,
          });

          continue;
        }

        // ---- LOST + NOT approved credit customer ----
        if (agreementType == "LOST" &&
            data["APPROVED_CREDIT_CUSTOMER"] != "APPROVED") {
          final customerId = data["CUSTOMER_ID"] ?? "";
          bool alreadyExists = customersByCashReceivedList
              .any((item) => item['customer id'] == customerId);

          if (alreadyExists) {
            print("Duplicate removed: $customerId");
            continue;
          }

          List<Map<String, dynamic>> productsList = [];

          if (data.containsKey("FIVE_GALLON_BOTTLE")) {
            final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
            final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;
            final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
            if (totalQty > 0) {
              productsList.add({
                'productName': "Five Gallon Bottle(Lost)",
                'category': "Five Gallon Bottle(Lost)",
                'price': 0.0,
                'qty': totalQty.toDouble(),
                'agreementType': "LOST",
                'plan': "",
                'productId': "",
                'returnProductId': "",
                'imageUrl': "",
              });
            }
          }

          final productsMap =
              (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
                  ? Map<String, dynamic>.from(data["PRODUCTS"])
                  : {};

          productsMap.forEach((key, value) {
            if (value is Map) {
              final product = Map<String, dynamic>.from(value);
              final plan = product["PLAN"] ?? "";
              final category = product["CATEGORY"] ?? "";

              if (category == "Accessories" && plan == "Facility") {
                return;
              }
              productsList.add({
                'productName': product["NAME"] ?? "",
                'category': product["CATEGORY"] ?? "",
                'price': 0.0,
                'qty': (product["QUANTITY"] ?? 0).toDouble(),
                'agreementType': "LOST",
                'plan': product["PLAN"] ?? "",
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
            'route': data["ROUTE_NUMBER"] ?? "",
            'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
            'by card': 0.0,
            'by coupon': 0.0,
            'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
                (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
            'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
                (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
            'totalAmount': (data["TOTAL_PRICE"] ?? 0).toDouble(),
            'time': parseDateSafely(data["ADDED_BY_DATE"]),
            'products': productsList,
          });

          continue;
        }

        // ---- RETURN ----
        if (agreementType == "RETURN") {
          final customerId = data["CUSTOMER_ID"] ?? "";
          bool alreadyExists = customersByCashReceivedList
              .any((item) => item['customer id'] == customerId);
          if (alreadyExists) {
            print("RETURN skipped for duplicate customer: $customerId");
            continue;
          }
          if ((data["TOTAL_PRICE"] ?? 0).toDouble() == 0) {
            continue;
          }
          List<Map<String, dynamic>> productsList = [];

          if (data.containsKey("FIVE_GALLON_BOTTLE")) {
            final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
            final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;
            final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
            if (depositCount > 0) {
              productsList.add({
                'productName': "Five Gallon Deposit",
                'category': "Five Gallon Deposit",
                'price': -docDepositPrice,
                'qty': depositCount.toDouble(),
                'agreementType': "RETURN",
                'plan': "",
                'productId': "",
                'returnProductId': "",
                'imageUrl': "",
              });
            }
          }

          final productsMap =
              (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
                  ? Map<String, dynamic>.from(data["PRODUCTS"])
                  : {};

          productsMap.forEach((key, value) {
            if (value is Map) {
              final product = Map<String, dynamic>.from(value);
              final plan = product["PLAN"] ?? "";
              final category = product["CATEGORY"] ?? "";

              if (category == "Accessories" && plan == "Facility") {
                return;
              }
              productsList.add({
                'productName': product["NAME"] ?? "",
                'category': product["CATEGORY"] ?? "",
                'price': plan == "Deposit"
                    ? -20.0
                    : -(product["PRICE"] ?? 0).toDouble(),
                'qty': (product["QUANTITY"] ?? 0).toDouble(),
                'agreementType': "RETURN",
                'plan': plan,
                'productId': product["PRODUCT_ID"] ?? "",
                'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
                'imageUrl': product["IMAGE_URL"] ?? "",
              });
            }
          });

          final totalPrice = -(data["TOTAL_PRICE"] ?? 0).toDouble();

          customersByCashReceivedList.add({
            'customer name': data["CUSTOMER_NAME"] ?? "",
            'customer phone': data["CUSTOMER_PHONE"] ?? "",
            'customer id': data["CUSTOMER_ID"] ?? "",
            'route': data["ROUTE_NUMBER"] ?? "",
            'by cash': totalPrice,
            'by card': 0.0,
            'by coupon': 0.0,
            'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
                (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
            'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
                (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
            'totalAmount': totalPrice,
            'time': parseDateSafely(data["ADDED_BY_DATE"]),
            'products': productsList,
          });

          continue;
        }

        // ---- VALID SERVICE FILTER (CANCEL only at this point) ----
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
          final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;

          final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
          final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
          final facilityCount = (fg["FACILITY"] ?? 0).toInt();
          final mainQty = totalQty - depositCount;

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
                'price': 0.0,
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

        final productsMap =
            (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
                ? Map<String, dynamic>.from(data["PRODUCTS"])
                : {};

        productsMap.forEach((key, value) {
          if (value is Map) {
            final product = Map<String, dynamic>.from(value);
            final plan = product["PLAN"] ?? "";
            final productName = product["NAME"] ?? "";
            final category = product["CATEGORY"] ?? "";

            if (category == "Accessories" &&
                plan == "Facility" &&
                agreementType != "CANCEL") {
              return;
            }
            final displayName = agreementType == "CANCEL"
                ? "$productName(cancel)"
                : agreementType == "LOST"
                    ? "$productName(Lost)"
                    : productName;

            final qty = (product["QUANTITY"] ?? 0).toDouble();
            if (agreementType == "CANCEL" && qty <= 0) return;

            productsList.add({
              'productName': displayName,
              'category': product["CATEGORY"] ?? "",
              'price': agreementType == "LOST"
                  ? (plan == "Deposit"
                      ? 0.0
                      : (product["PRICE"] ?? 0).toDouble())
                  : (plan == "Facility"
                      ? 0.0
                      : (product["PRICE"] ?? 0).toDouble()),
              'qty': qty,
              'agreementType': product["AGREEMENT_TYPE"] ?? "",
              'plan': plan,
              'productId': product["PRODUCT_ID"] ?? "",
              'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
              'imageUrl': product["IMAGE_URL"] ?? "",
            });
          }
        });

        // ================= COUPON HANDLING =================
        double totalCouponAmount = 0;
        List<Map<String, dynamic>> couponDetails = [];

        if (data["COUPON_DETAILS"] != null && data["COUPON_DETAILS"] is List) {
          final List<dynamic> couponList =
              List<dynamic>.from(data["COUPON_DETAILS"]);

          for (var entry in couponList) {
            if (entry is! Map) continue;

            final coupon = Map<String, dynamic>.from(entry);

            final String couponName =
                (coupon["coupon_name"] ?? "").toString().trim();

            final int redeemedCount = (coupon["redeemed_count"] ?? 0) as int;

            final double leafPrice = (coupon["leaf_price"] ?? 0).toDouble();

            final double totalAmount = (coupon["total_amount"] ?? 0).toDouble();

            if (redeemedCount <= 0) continue;

            totalCouponAmount += totalAmount;

            couponDetails.add({
              "couponName": couponName,
              "quantity": redeemedCount.toDouble(),
              "unitPrice": leafPrice,
              "amount": totalAmount,
            });
          }
        }

        // ================= ATTACH COUPON TO WATER =================
        for (var product in productsList) {
          if (product['productName'] == "Water") {
            product['couponAmount'] = totalCouponAmount;
            product['couponDetails'] = couponDetails;
            product['cashAmount'] = (data["CASH"] ?? 0).toDouble();
            product['cardAmount'] = (data["CARD"] ?? 0).toDouble();
          }
        }

        // ================= ADD CUSTOMER =================
        customersByCashReceivedList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'route': data["ROUTE_NUMBER"] ?? "",
          'by cash': (data["CASH"] ?? 0).toDouble(),
          'by card': (data["CARD"] ?? 0).toDouble(),
          'by coupon': 0.0,
          // 'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
          'totalAmount': agreementType == "CANCEL"
              ? 0.0
              : (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
          'time': parseDateSafely(data["ADDED_BY_DATE"]),
          'products': productsList,
        });
      }

      notifyListeners();
    } catch (e, stack) {
      print("Error fetching customers by cash received: $e");
      print(stack);
    }
  }

  double totalSalesByCreditAmount = 0;
  int totalCreditCount = 0;
  List<Map<String, dynamic>> customersCreditList = [];

  Future<void> fetchCustomersCredit(
    String staffId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    customersCreditList.clear();
    totalSalesByCreditAmount = 0;
    totalCreditCount = 0;
    String startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    String endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    try {
      final countSnapshot = await db
          .collection("BILLS")
          .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .where("CREDIT_CUSTOMER", isEqualTo: "YES")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .count()
          .get();

      totalCreditCount = countSnapshot.count ?? 0;

      final billsSnapshot = await db
          .collection("BILLS")
          .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .where("CREDIT_CUSTOMER", isEqualTo: "YES")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();

      for (var doc in billsSnapshot.docs) {
        final data = doc.data();

        double grandTotalAmount = 0;
        final grandTotal = data["CREDIT"];
        if (grandTotal is int) {
          grandTotalAmount = grandTotal.toDouble();
        } else if (grandTotal is double) {
          grandTotalAmount = grandTotal;
        } else if (grandTotal is String) {
          grandTotalAmount = double.tryParse(grandTotal) ?? 0.0;
        }

        totalSalesByCreditAmount += grandTotalAmount;

        List<Map<String, dynamic>> productsList = [];
        if (data.containsKey("FIVE_GALLON_BOTTLE")) {
          final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
          final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;
          final depositCount = (fg["DEPOSIT"] ?? 0).toInt();

          if (depositCount > 0) {
            productsList.add({
              'productName': "Five Gallon Deposit",
              'category': "Five Gallon Deposit",
              'price': docDepositPrice,
              'qty': depositCount.toDouble(),
              'agreementType': '',
              'plan': '',
              'productId': '',
              'returnProductId': '',
              'imageUrl': '',
            });
          }
        }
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
        if (data['M_FOC_BOTTLES'] != null) {
          int mfocCount = (data['M_FOC_BOTTLES'] is int)
              ? data['M_FOC_BOTTLES']
              : int.tryParse(data['M_FOC_BOTTLES'].toString()) ?? 0;
          if (mfocCount > 0) {
            productsList.add({
              'productName': 'M-FOC Bottle',
              'category': 'MFOC',
              'price': 0.0,
              'qty': mfocCount.toDouble(),
              'agreementType': '',
              'plan': '',
              'productId': '',
              'returnProductId': '',
              'imageUrl': '',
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
              final plan = product["PLAN"] ?? "";
              final category = product["CATEGORY"] ?? "";
              final agreementType = product["AGREEMENT_TYPE"] ?? "";

              ///  SKIP CONDITIONS
              if ((category == "Accessories" && plan == "Facility") &&
                  (agreementType == "NEW" || agreementType == "EXTRA")) {
                return;
              }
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
              final int focCount = (product["FOC"] ?? 0) as int;
              if (focCount > 0) {
                productsList.add({
                  'productName': "${product["NAME"] ?? ""}(FOC)",
                  'category': product["CATEGORY"] ?? "",
                  'price': 0.0,
                  'qty': focCount.toDouble(),
                  'agreementType': product["AGREEMENT_TYPE"] ?? "",
                  'plan': plan,
                  'productId': product["PRODUCT_ID"] ?? "",
                  'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
                  'imageUrl': product["IMAGE_URL"] ?? "",
                });
              }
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

        // ✅ Add to list
        customersCreditList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'route': data["ROUTE_NUMBER"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'by cash': data["CASH"] ?? 0,
          'by card': data["CARD"] ?? 0,
          'totalAmount': grandTotalAmount,

          // // 'time': data["ADDED_BY_DATE"] != null
          // //     ? data["ADDED_BY_DATE"].toDate()
          // //     : DateTime.now(),
          // 'time': data["ADDED_BY_DATE"] != null
          //     ? data["ADDED_BY_DATE"] is DateTime
          //     ? data["ADDED_BY_DATE"]
          //     : DateTime.tryParse(data["ADDED_BY_DATE"].toString()) ?? DateTime.now()
          //     : DateTime.now(),
          'time': data["ADDED_BY_DATE"] != null
              ? data["ADDED_BY_DATE"] is Timestamp
                  ? data["ADDED_BY_DATE"].toDate()
                  : data["ADDED_BY_DATE"] is DateTime
                      ? data["ADDED_BY_DATE"]
                      : DateTime.tryParse(data["ADDED_BY_DATE"].toString()) ??
                          DateTime.now()
              : DateTime.now(),
          'taxCategory': data['TAX_CATEGORY'] ?? 'INCLUDING',
          'products': productsList,
        });
      }

      notifyListeners();
      print("✅ Total credit sales: $totalSalesByCreditAmount");
      print(
          "✅ ${customersCreditList.length} credit customers found for $staffId");
    } catch (e, st) {
      print("❌ Error in fetchCustomersCredit: $e");
      print(st);
    }
  }

  Future<void> fetchCustomersByRouteCredit(
    String routeId,
    regionId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

    String startDateStr = formatter.format(startDate);
    String endDateStr = formatter.format(endDate);

    customersCreditList.clear();
    totalSalesByCreditAmount = 0;
    totalCreditCount = 0;

    try {
      // 🔹 Get total count first
      final countSnapshot = await db
          .collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeId)
          .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
          .where("CREDIT_CUSTOMER", isEqualTo: "YES")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .count()
          .get();

      totalCreditCount = countSnapshot.count ?? 0;

      // 🔹 Fetch all matching bills
      final billsSnapshot = await db
          .collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
          .where("ROUTE_NUMBER", isEqualTo: routeId)
          .where("CREDIT_CUSTOMER", isEqualTo: "YES")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();

      for (var doc in billsSnapshot.docs) {
        final data = doc.data();

        // ✅ Parse grand total safely
        double grandTotalAmount = 0;
        final grandTotal = data["CREDIT"];
        if (grandTotal is int) {
          grandTotalAmount = grandTotal.toDouble();
        } else if (grandTotal is double) {
          grandTotalAmount = grandTotal;
        } else if (grandTotal is String) {
          grandTotalAmount = double.tryParse(grandTotal) ?? 0.0;
        }

        totalSalesByCreditAmount += grandTotalAmount;

        // ✅ Parse product list
        List<Map<String, dynamic>> productsList = [];
        // Five Gallon Deposit
        if (data.containsKey("FIVE_GALLON_BOTTLE")) {
          final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
          final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null && (fg["DEPOSIT_PRICE"] as num).toDouble() > 0) ? (fg["DEPOSIT_PRICE"] as num).toDouble() : 20.0;
          final depositCount = (fg["DEPOSIT"] ?? 0).toInt();

          if (depositCount > 0) {
            productsList.add({
              'productName': "Five Gallon Deposit",
              'category': "Five Gallon Deposit",
              'price': docDepositPrice,
              'qty': depositCount.toDouble(),
              'agreementType': '',
              'plan': '',
              'productId': '',
              'returnProductId': '',
              'imageUrl': '',
            });
          }
        }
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
        if (data['M_FOC_BOTTLES'] != null) {
          int mfocCount = (data['M_FOC_BOTTLES'] is int)
              ? data['M_FOC_BOTTLES']
              : int.tryParse(data['M_FOC_BOTTLES'].toString()) ?? 0;
          if (mfocCount > 0) {
            productsList.add({
              'productName': 'M-FOC Bottle',
              'category': 'MFOC',
              'price': 0.0,
              'qty': mfocCount.toDouble(),
              'agreementType': '',
              'plan': '',
              'productId': '',
              'returnProductId': '',
              'imageUrl': '',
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
              final plan = product["PLAN"] ?? "";
              final category = product["CATEGORY"] ?? "";
              final agreementType = product["AGREEMENT_TYPE"] ?? "";

              ///  SKIP CONDITIONS
              if ((category == "Accessories" && plan == "Facility") &&
                  (agreementType == "NEW" || agreementType == "EXTRA")) {
                return;
              }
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
              final int focCount = (product["FOC"] ?? 0) as int;
              if (focCount > 0) {
                productsList.add({
                  'productName': "${product["NAME"] ?? ""}(FOC)",
                  'category': product["CATEGORY"] ?? "",
                  'price': 0.0,
                  'qty': focCount.toDouble(),
                  'agreementType': product["AGREEMENT_TYPE"] ?? "",
                  'plan': plan,
                  'productId': product["PRODUCT_ID"] ?? "",
                  'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
                  'imageUrl': product["IMAGE_URL"] ?? "",
                });
              }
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

        // ✅ Add to list
        customersCreditList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'route': data["ROUTE_NUMBER"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'by cash': data["CASH"] ?? 0,
          'by card': data["CARD"] ?? 0,
          'totalAmount': grandTotalAmount,
          'time': data["ADDED_BY_DATE"] != null
              ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
              : DateTime.now(),
          'taxCategory': data['TAX_CATEGORY'] ?? 'INCLUDING',
          'products': productsList,
        });
      }

      notifyListeners();
      print("✅ Total credit sales: $totalSalesByCreditAmount");
      print("✅ ${customersCreditList.length} credit customers found for ");
    } catch (e, st) {
      print("❌ Error in fetchCustomersCredit: $e");
      print(st);
    }
  }

  // Future<void> fetchCustomersCreditDash(
  //     String regionId, DateTime startDate, DateTime endDate,
  //     {String? routeNumber}) async {
  //   customersCreditList.clear();
  //   totalSalesByCreditAmount = 0;
  //   totalCreditCount = 0;
  //
  //   final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
  //
  //   // ✅ Convert to String
  //   // String startOfDayStr = formatter.format(startDate);
  //   // String endOfDayStr = formatter.format(endDate);
  //   final startOfDayStr =
  //       "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //   final endOfDayStr =
  //       "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
  //
  //   try {
  //     var query = db
  //         .collection("BILLS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //         .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDayStr)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDayStr);
  //
  //     if (routeNumber != null && routeNumber.isNotEmpty) {
  //       query = query.where("ROUTE_NUMBER", isEqualTo: routeNumber);
  //     }
  //
  //     // 🔹 Get total count first
  //     final countSnapshot = await query.count().get();
  //
  //     totalCreditCount = countSnapshot.count ?? 0;
  //
  //     // 🔹 Fetch actual bills
  //     final billsSnapshot =
  //         await query.orderBy('ADDED_BY_DATE', descending: true).get();
  //
  //     for (var doc in billsSnapshot.docs) {
  //       final data = doc.data();
  //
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
  //       List<Map<String, dynamic>> productsList = [];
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
  //
  //         // // 'time': data["ADDED_BY_DATE"] != null
  //         // //     ? data["ADDED_BY_DATE"].toDate()
  //         // //     : DateTime.now(),
  //         // 'time': data["ADDED_BY_DATE"] != null
  //         //     ? data["ADDED_BY_DATE"] is DateTime
  //         //     ? data["ADDED_BY_DATE"]
  //         //     : DateTime.tryParse(data["ADDED_BY_DATE"].toString()) ?? DateTime.now()
  //         //     : DateTime.now(),
  //         'time': data["ADDED_BY_DATE"] != null
  //             ? data["ADDED_BY_DATE"] is Timestamp
  //             ? data["ADDED_BY_DATE"].toDate()
  //             : data["ADDED_BY_DATE"] is DateTime
  //             ? data["ADDED_BY_DATE"]
  //             : DateTime.tryParse(data["ADDED_BY_DATE"].toString()) ?? DateTime.now()
  //             : DateTime.now(),
  //         'taxCategory': data['TAX_CATEGORY'] ?? 'INCLUDING',
  //         'products': productsList,
  //       });
  //     }
  //
  //     notifyListeners();
  //
  //     print("✅ Total credit sales: $totalSalesByCreditAmount");
  //     print(
  //         "✅ ${customersCreditList.length} customers found for region $regionId");
  //   } catch (e, st) {
  //     debugPrint("❌ Error fetching credit customersssss: $e\n$st");
  //   }
  // }
  /// backend function
  Future<void> fetchCustomersCreditDash(
      String regionId, DateTime startDate, DateTime endDate,
      {String? routeNumber}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomersCreditDash',
    );
    print(
        "🔥 [HC Telemetry] fetchCustomersCreditDash started (regionId=$regionId)");
    customersCreditList.clear();
    totalSalesByCreditAmount = 0;
    totalCreditCount = 0;

    final startOfDayStr = startDate.toIso8601String();
    final endOfDayStr = endDate.toIso8601String();

    try {
      // Build URI with query parameters
      // NOTE: Replace `baseUrl` with your actual API server URL variable
      final uri =
          Uri.parse("$backendUrl/api/customers-credit-dash-head-cashier")
              .replace(
        queryParameters: {
          'regionId': regionId,
          'startDate': startOfDayStr,
          'endDate': endOfDayStr,
          if (routeNumber != null && routeNumber.isNotEmpty)
            'routeNumber': routeNumber,
        },
      );

      final response = await http.get(uri, headers: {
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        if (responseData['success'] == true && responseData['data'] != null) {
          final data = responseData['data'];

          // Parse list of reports
          if (data['customersCreditList'] != null) {
            final List<dynamic> list = data['customersCreditList'];
            customersCreditList = list.map((item) {
              final mapItem = Map<String, dynamic>.from(item);

              // Parse time from String to DateTime
              if (mapItem['time'] != null) {
                mapItem['time'] =
                    DateTime.tryParse(mapItem['time'].toString()) ??
                        DateTime.now();
              } else {
                mapItem['time'] = DateTime.now();
              }

              // Cast products list
              if (mapItem['products'] != null) {
                mapItem['products'] = List<Map<String, dynamic>>.from(
                    (mapItem['products'] as List)
                        .map((p) => Map<String, dynamic>.from(p)));
              } else {
                mapItem['products'] = <Map<String, dynamic>>[];
              }

              return mapItem;
            }).toList();
          }

          // Parse totals
          totalCreditCount = (data['totalCreditCount'] ?? 0) as int;
          totalSalesByCreditAmount =
              (data['totalSalesByCreditAmount'] ?? 0.0).toDouble();

          print(
              "✅ [HC Telemetry] fetchCustomersCreditDash completed: ${customersCreditList.length} records");
        } else {
          throw Exception(responseData['message'] ?? "Unknown server error");
        }
      } else {
        throw Exception(
            "Failed to fetch data: Server returned status code ${response.statusCode}");
      }
    } catch (e, st) {
      debugPrint("❌ Error fetching credit customersssss: $e\n$st");
    } finally {
      notifyListeners();
    }
  }

  // Future<void> fetchCustomersCreditDashForCashier(String regionId,
  //     String routeNumber, DateTime startDate, DateTime endDate) async {
  //   customersCreditList.clear();
  //   totalSalesByCreditAmount = 0;
  //   totalCreditCount = 0;
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? cashierId = prefs.getString("userId");
  //   final startOfDay = "${startDate.year}-${startDate.month.toString().padLeft(2,'0')}-${startDate.day.toString().padLeft(2,'0')} 00:00:00";
  //   final endOfDay = "${endDate.year}-${endDate.month.toString().padLeft(2,'0')}-${endDate.day.toString().padLeft(2,'0')} 23:59:59";
  //   try {
  //     // 🔹 Get total count first
  //     var countQuery = db
  //         .collection("BILLS")
  //         // .where("REGION_ID", isEqualTo: regionId)
  //         .where("SETTLED_BY", isEqualTo: cashierId)
  //         .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //         .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
  //
  //     if (routeNumber != null && routeNumber.toString().isNotEmpty) {
  //       countQuery = countQuery.where("ROUTE_NUMBER", isEqualTo: routeNumber);
  //     }
  //
  //     final countSnapshot = await countQuery.count().get();
  //
  //     totalCreditCount = countSnapshot.count ?? 0;
  //
  //     // 🔹 Fetch actual bills
  //     var billQuery = db
  //         .collection("BILLS")
  //         // .where("REGION_ID", isEqualTo: regionId)
  //         .where("SETTLED_BY", isEqualTo: cashierId)
  //         .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //         .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .orderBy('ADDED_BY_DATE', descending: true);
  //
  //     if (routeNumber != null && routeNumber.toString().isNotEmpty) {
  //       billQuery = billQuery.where("ROUTE_NUMBER", isEqualTo: routeNumber);
  //     }
  //
  //     final billsSnapshot = await billQuery.get();
  //
  //     for (var doc in billsSnapshot.docs) {
  //       final data = doc.data();
  //
  //       // 🔹 Parse GRAND_TOTAL safely
  //       final grandTotal = data["GRAND_TOTAL"];
  //       double grandTotalAmount = 0;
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
  //       // 🔹 Parse PRODUCTS (same logic as SalesReportModelForSe)
  //       List<Map<String, dynamic>> productsList = [];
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
  //
  //       if (data.containsKey("M_FOC_BOTTLES")) {
  //         final mfoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
  //         if (mfoc > 0) {
  //           productsList.add({
  //             'productName': "M-FOC Bottle",
  //             'category': "M-FOC Bottle",
  //             'price': 0.0,
  //             'qty': mfoc,
  //             'agreementType': '',
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       }
  //       if (data.containsKey("PRODUCTS") && data["PRODUCTS"] != null) {
  //         final Map<String, dynamic> productsMap =
  //             (data["PRODUCTS"] is Map<String, dynamic>)
  //                 ? Map<String, dynamic>.from(data["PRODUCTS"])
  //                 : {};
  //
  //         productsMap.forEach((key, value) {
  //           if (value is Map) {
  //             final product = Map<String, dynamic>.from(value);
  //             double productPrice = (product["PRICE"] ?? 0).toDouble();
  //             String plan = product["PLAN"] ?? "";
  //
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
  //       // 🔹 Add record to list
  //       customersCreditList.add({
  //         'customer name': data["CUSTOMER_NAME"] ?? "",
  //         'route': data["ROUTE_NUMBER"] ?? "",
  //         'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //         'customer id': data["CUSTOMER_ID"] ?? "",
  //         'by cash': data["CASH"] ?? 0,
  //         'by card': data["CARD"] ?? 0,
  //         'totalAmount': grandTotalAmount,
  //         'time': data["ADDED_BY_DATE"] ??'',
  //         'taxCategory': data['TAX_CATEGORY'] ?? 'INCLUDING',
  //         'products': productsList, // ✅ Added full products list
  //       });
  //     }
  //
  //     notifyListeners();
  //
  //     print("✅ Total credit sales: $totalSalesByCreditAmount");
  //     print(
  //         "✅ ${customersCreditList.length} customers found for region $regionId");
  //   } catch (e, st) {
  //     debugPrint("❌ Error fetching credit customers: $e\n$st");
  //   }
  // }
  /// backend function
  Future<void> fetchCustomersCreditDashForCashier(String regionId,
      String routeNumber, DateTime startDate, DateTime endDate) async {
    customersCreditList.clear();
    totalSalesByCreditAmount = 0;
    totalCreditCount = 0;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? cashierId = prefs.getString("userId");

    if (cashierId == null) {
      print("Error: Cashier ID not found in SharedPreferences");
      return;
    }

    // Format dates to ISO strings for API request
    String startStr = startDate.toIso8601String();
    String endStr = endDate.toIso8601String();

    final uri =
        Uri.parse("$backendUrl/api/customers-credit-dash-cashier").replace(
      queryParameters: {
        "regionId": regionId,
        "routeNumber": routeNumber,
        "startDate": startStr,
        "endDate": endStr,
        "cashierId": cashierId,
      },
    );

    try {
      print("Requesting credit dashboard API: $uri");
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        if (decoded != null && decoded['success'] == true) {
          final Map<String, dynamic> dataMap = decoded['data'] ?? {};

          totalSalesByCreditAmount =
              (dataMap['totalSalesByCreditAmount'] ?? 0.0).toDouble();
          totalCreditCount = dataMap['totalCreditCount'] ?? 0;

          final List<dynamic> rawReportList =
              dataMap['customersCreditList'] ?? [];
          List<Map<String, dynamic>> parsedList = [];

          for (var item in rawReportList) {
            if (item is Map) {
              final Map<String, dynamic> rawDoc =
                  Map<String, dynamic>.from(item);

              // Parse products list
              final List<dynamic> rawProducts = rawDoc['products'] ?? [];
              List<Map<String, dynamic>> productsList = [];
              for (var rawProd in rawProducts) {
                if (rawProd is Map) {
                  final Map<String, dynamic> prodMap =
                      Map<String, dynamic>.from(rawProd);
                  productsList.add({
                    'productName': prodMap['productName'] ?? '',
                    'category': prodMap['category'] ?? '',
                    'price': (prodMap['price'] ?? 0).toDouble(),
                    'qty': (prodMap['qty'] ?? 0).toDouble(),
                    'agreementType': prodMap['agreementType'] ?? '',
                    'plan': prodMap['plan'] ?? '',
                    'productId': prodMap['productId'] ?? '',
                    'returnProductId': prodMap['returnProductId'] ?? '',
                    'imageUrl': prodMap['imageUrl'] ?? '',
                  });
                }
              }

              parsedList.add({
                'customer name': rawDoc['customer name'] ?? '',
                'route': rawDoc['route'] ?? '',
                'customer phone': rawDoc['customer phone'] ?? '',
                'customer id': rawDoc['customer id'] ?? '',
                'by cash': rawDoc['by cash'] ?? 0,
                'by card': rawDoc['by card'] ?? 0,
                'totalAmount': (rawDoc['totalAmount'] ?? 0.0).toDouble(),
                'time': rawDoc['time'] ?? '',
                'taxCategory': rawDoc['taxCategory'] ?? 'INCLUDING',
                'products': productsList,
              });
            }
          }

          customersCreditList = parsedList;
        } else {
          print("API returned success: false or empty response");
        }
      } else {
        print("API Error: Received status code ${response.statusCode}");
      }
    } catch (e, st) {
      debugPrint("❌ Error fetching credit customers: $e\n$st");
    }

    print("✅ Total credit sales: $totalSalesByCreditAmount");
    print(
        "✅ ${customersCreditList.length} customers found for region $regionId");
    notifyListeners();
  }

  /// fetch coupons
  List<SalesReportModelForSe> couponReportList = [];
  List<SalesReportModelForSe> couponBookSaleReportList = [];
  bool isLoadingCouponBookSales = false;
  fetchCouponSales(
    String userId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    final snapshot = await db
        .collection("BILLS")
        .where("ADDED_BY_ID", isEqualTo: userId)
        .where("STATUS", isEqualTo: "COMPLETED")
        .where("COUPON", isGreaterThan: 0)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
        .get();

    couponReportList.clear(); // clear old data

    if (snapshot.docs.isNotEmpty) {
      for (var element in snapshot.docs) {
        print("ekjfewdlks ${element.id}");

        Map<String, dynamic> map = element.data();
        couponReportList.add(SalesReportModelForSe.fromMap(map));
      }
      notifyListeners();
    } else {
      print("No coupons found in this range.");
    }
  }

  // Future<void> fetchCouponBookSales(
  //     String userOrRouteId, DateTime startDate, DateTime endDate,
  //     {bool isRoute = false})
  // async {
  //   isLoadingCouponBookSales = true;
  //   notifyListeners();
  //   print(
  //       "Fetching coupon book sales for ${isRoute ? "route" : "user"} ID: $userOrRouteId from $startDate to $endDate");
  //
  //   try {
  //     final countSnapshot = await db
  //         .collection("BILLS")
  //         .where(isRoute ? "ROUTE_NUMBER" : "ADDED_BY_ID",
  //             isEqualTo: userOrRouteId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //         .count()
  //         .get();
  //
  //     final amountSnapshot = await db
  //         .collection("BILLS")
  //         .where(isRoute ? "ROUTE_NUMBER" : "ADDED_BY_ID",
  //             isEqualTo: userOrRouteId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //         .aggregate(sum('COUPON_AMOUNT'))
  //         .get();
  //
  //     final listSnapshot = await db
  //         .collection("BILLS")
  //         .where(isRoute ? "ROUTE_NUMBER" : "ADDED_BY_ID",
  //             isEqualTo: userOrRouteId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     totalCouponBookSaleCount = countSnapshot.count ?? 0;
  //
  //     couponBookSaleReportList.clear();
  //     couponBookSaleReportList = listSnapshot.docs
  //         .map((doc) => SalesReportModelForSe.fromMap(doc.data()))
  //         .toList();
  //
  //     couponBookSaleReportList.sort((a, b) => b.saleDate.compareTo(a.saleDate));
  //
  //     // Calculate VAT-inclusive total amount
  //     double totalAmountWithVat = 0.0;
  //     if (couponBookSaleReportList.isNotEmpty) {
  //       for (final report in couponBookSaleReportList) {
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
  //             (report.taxCategory.isEmpty ? 'INCLUDING' : report.taxCategory)
  //                 .toUpperCase();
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
  //     // Set totalCouponBookSaleAmount to VAT-inclusive total if list has data, otherwise use aggregate
  //     // Note: Aggregate doesn't include VAT, but it's better than 0 when list is empty
  //     if (couponBookSaleReportList.isNotEmpty && totalAmountWithVat > 0) {
  //       totalCouponBookSaleAmount = totalAmountWithVat;
  //     } else {
  //       // Fallback to aggregate (without VAT) when list is empty
  //       totalCouponBookSaleAmount = amountSnapshot.getSum('COUPON_AMOUNT') ?? 0;
  //     }
  //
  //     print(
  //         "couponBookSaleReportList.length: ${couponBookSaleReportList.length}");
  //     print("totalAmountWithVat: $totalAmountWithVat");
  //     print("totalCouponBookSaleAmount: $totalCouponBookSaleAmount");
  //     print("isRoute: $isRoute, userOrRouteId: $userOrRouteId");
  //   } catch (e, st) {
  //     debugPrint("❌ Error fetching coupon book sales: $e\n$st");
  //   } finally {
  //     isLoadingCouponBookSales = false;
  //     notifyListeners();
  //   }
  // }

  Future<void> fetchCouponBookSales(
      String userOrRouteId, DateTime startDate, DateTime endDate,
      {bool isRoute = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCouponBookSales',
      customTag: isRoute ? 'Route' : 'User',
    );
    isLoadingCouponBookSales = true;
    notifyListeners();
    print(
        "Fetching coupon book sales for ${isRoute ? "route" : "user"} ID: $userOrRouteId from $startDate to $endDate");

    final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

    // ✅ Convert to String
    String startDateStr = formatter.format(startDate);
    String endDateStr = formatter.format(endDate);

    try {
      session.trackQuery(
          'BILLS', 'userOrRouteId: $userOrRouteId, isRoute: $isRoute');
      Query<Map<String, dynamic>> buildQuery() {
        Query<Map<String, dynamic>> query = db.collection("BILLS");

        if (isRoute) {
          query = query
              .where('ROUTE_NUMBER', isEqualTo: userOrRouteId)
              .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER']);
        } else {
          query = query.where("ADDED_BY_ID", isEqualTo: userOrRouteId);
        }

        return query
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("COUPON_AMOUNT", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr);
      }

      final countSnapshot = await buildQuery().count().get();

      final amountSnapshot =
          await buildQuery().aggregate(sum('COUPON_AMOUNT')).get();

      final listSnapshot = await buildQuery().get();

      totalCouponBookSaleCount = countSnapshot.count ?? 0;

      couponBookSaleReportList.clear();
      couponBookSaleReportList = listSnapshot.docs
          .map((doc) => SalesReportModelForSe.fromMap(doc.data()))
          .toList();

      couponBookSaleReportList.sort((a, b) => b.saleDate.compareTo(a.saleDate));

      // Calculate VAT-inclusive total amount
      double totalAmountWithVat = 0.0;
      if (couponBookSaleReportList.isNotEmpty) {
        for (final report in couponBookSaleReportList) {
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

      // Set totalCouponBookSaleAmount to VAT-inclusive total if list has data, otherwise use aggregate
      // Note: Aggregate doesn't include VAT, but it's better than 0 when list is empty
      if (couponBookSaleReportList.isNotEmpty && totalAmountWithVat > 0) {
        totalCouponBookSaleAmount = totalAmountWithVat;
      } else {
        // Fallback to aggregate (without VAT) when list is empty
        totalCouponBookSaleAmount = amountSnapshot.getSum('COUPON_AMOUNT') ?? 0;
      }

      print(
          "couponBookSaleReportList.length: ${couponBookSaleReportList.length}");
      print("totalAmountWithVat: $totalAmountWithVat");
      print("totalCouponBookSaleAmount: $totalCouponBookSaleAmount");
      print("isRoute: $isRoute, userOrRouteId: $userOrRouteId");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint("❌ Error fetching coupon book sales: $e\n$st");
    } finally {
      session.end();
      isLoadingCouponBookSales = false;
      notifyListeners();
    }
  }

  //
  // Future<void> fetchCouponBookSalesForCash(
  //   String regionId,
  //   String routeNumber,
  //   DateTime startDate,
  //   DateTime endDate,
  // ) async {
  //   isLoadingCouponBookSales = true;
  //   notifyListeners();
  //
  //   final startOfDay =
  //       "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //   final endOfDay =
  //       "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
  //
  //   try {
  //     final countSnapshot = await db
  //         .collection("BILLS")
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         // .where("ROUTE_NUMBER", isEqualTo: routeNumber)
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .count()
  //         .get();
  //
  //     final amountSnapshot = await db
  //         .collection("BILLS")
  //         // .where("ROUTE_NUMBER", isEqualTo: routeNumber)
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .aggregate(sum('COUPON_AMOUNT'))
  //         .get();
  //
  //     final listSnapshot = await db
  //         .collection("BILLS")
  //         // .where("ROUTE_NUMBER", isEqualTo: routeNumber)
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .get();
  //
  //     totalCouponBookSaleCount = countSnapshot.count ?? 0;
  //
  //     couponBookSaleReportList.clear();
  //     couponBookSaleReportList = listSnapshot.docs
  //         .map((doc) => SalesReportModelForSe.fromMap(doc.data()))
  //         .toList();
  //
  //     couponBookSaleReportList.sort((a, b) => b.saleDate.compareTo(a.saleDate));
  //
  //     // Calculate VAT-inclusive total amount
  //     double totalAmountWithVat = 0.0;
  //     if (couponBookSaleReportList.isNotEmpty) {
  //       for (final report in couponBookSaleReportList) {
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
  //             (report.taxCategory.isEmpty ? 'INCLUDING' : report.taxCategory)
  //                 .toUpperCase();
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
  //     // Set totalCouponBookSaleAmount to VAT-inclusive total if list has data, otherwise use aggregate
  //     // Note: Aggregate doesn't include VAT, but it's better than 0 when list is empty
  //     if (couponBookSaleReportList.isNotEmpty && totalAmountWithVat > 0) {
  //       totalCouponBookSaleAmount = totalAmountWithVat;
  //     } else {
  //       // Fallback to aggregate (without VAT) when list is empty
  //       totalCouponBookSaleAmount = amountSnapshot.getSum('COUPON_AMOUNT') ?? 0;
  //     }
  //
  //     print(
  //         "couponBookSaleReportList.length: ${couponBookSaleReportList.length}");
  //     print("totalAmountWithVat: $totalAmountWithVat");
  //     print("totalCouponBookSaleAmount: $totalCouponBookSaleAmount");
  //   } catch (e, st) {
  //     debugPrint("❌ Error fetching coupon book sales: $e\n$st");
  //   } finally {
  //     isLoadingCouponBookSales = false;
  //     notifyListeners();
  //   }
  // }
  /// backend function
  // Future<void> fetchCouponBookSalesForCash(String regionId, String routeNumber,
  //     DateTime startDate, DateTime endDate) async {
  //   final session = FirestoreLogger.I.startSession(
  //     functionName: 'fetchCouponBookSalesForCash',
  //   );
  //   print(
  //       "🔥 [FM Telemetry] fetchCouponBookSalesForCash started (regionId=$regionId, route=$routeNumber)");
  //   isLoadingCouponBookSales = true;
  //   notifyListeners();
  //
  //   try {
  //     final startStr =
  //         "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}";
  //     final endStr =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";
  //
  //     final url = Uri.parse(
  //         "$backendUrl/api/finance-manager/region-wise-coupon-book-sales"
  //         "?startDate=$startStr&endDate=$endStr&regionId=$regionId&routeNumber=$routeNumber");
  //
  //     print("Fetching region-wise coupon book sales from Node API: $url");
  //     final response = await http.get(url);
  //
  //     if (response.statusCode == 200) {
  //       final json = jsonDecode(response.body);
  //       if (json['success'] == true) {
  //         final d = json['data'];
  //         totalCouponBookSaleCount = d['totalCouponBookSaleCount'] ?? 0;
  //         totalCouponBookSaleAmount =
  //             (d['totalCouponBookSaleAmount'] ?? 0.0).toDouble();
  //         couponBookSaleReportList = List<SalesReportModelForSe>.from(
  //             (d['couponBookSaleReportList'] as List).map((e) =>
  //                 SalesReportModelForSe.fromMap(Map<String, dynamic>.from(e))));
  //         print(
  //             "✅ [FM Telemetry] fetchCouponBookSalesForCash completed: ${couponBookSaleReportList.length} items");
  //       } else {
  //         throw Exception(json['message'] ??
  //             'Failed to load region-wise coupon book sales');
  //       }
  //     } else {
  //       throw Exception('Server returned status code: ${response.statusCode}');
  //     }
  //
  //     print(
  //         "couponBookSaleReportList.length: ${couponBookSaleReportList.length}");
  //     print("totalCouponBookSaleAmount: $totalCouponBookSaleAmount");
  //   } catch (e, st) {
  //     session.trackError(e.toString(), st);
  //     debugPrint("❌ [FM Telemetry] Error fetching coupon book sales: $e\n$st");
  //   } finally {
  //     isLoadingCouponBookSales = false;
  //     notifyListeners();
  //     session.end();
  //   }
  // }
/// bigquery function
  Future<void> fetchCouponBookSalesForCash(String regionId, String routeNumber,
      DateTime startDate, DateTime endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCouponBookSalesForCash',
    );
    print(
        "🔥 [FM Telemetry] fetchCouponBookSalesForCash started (regionId=$regionId, route=$routeNumber)");
    isLoadingCouponBookSales = true;
    notifyListeners();

    try {
      final startStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}";
      final endStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      // ✅ ADDED &useBigQuery=true to the URL
      final url = Uri.parse(
          "$backendUrl/api/finance-manager/region-wise-coupon-book-sales"
              "?startDate=$startStr&endDate=$endStr&regionId=$regionId&routeNumber=$routeNumber&useBigQuery=true");

      print("Fetching region-wise coupon book sales from Node API: $url");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        if (json['success'] == true) {
          final d = json['data'];
          totalCouponBookSaleCount = d['totalCouponBookSaleCount'] ?? 0;
          totalCouponBookSaleAmount =
              (d['totalCouponBookSaleAmount'] ?? 0.0).toDouble();
          couponBookSaleReportList = List<SalesReportModelForSe>.from(
              (d['couponBookSaleReportList'] as List).map((e) =>
                  SalesReportModelForSe.fromMap(Map<String, dynamic>.from(e))));
          print(
              "✅ [FM Telemetry] fetchCouponBookSalesForCash completed: ${couponBookSaleReportList.length} items");
        } else {
          throw Exception(json['message'] ??
              'Failed to load region-wise coupon book sales');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }

      print(
          "couponBookSaleReportList.length: ${couponBookSaleReportList.length}");
      print("totalCouponBookSaleAmount: $totalCouponBookSaleAmount");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint("❌ [FM Telemetry] Error fetching coupon book sales: $e\n$st");
    } finally {
      isLoadingCouponBookSales = false;
      notifyListeners();
      session.end();
    }
  }



  // Future<void> fetchCouponBookSalesForCashier(
  //   String regionId,
  //   String routeNumber,
  //   DateTime startDate,
  //   DateTime endDate,
  // ) async {
  //   isLoadingCouponBookSales = true;
  //   notifyListeners();
  //   try {
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     String? cashierId = prefs.getString("userId");
  //
  //     final startOfDay = "${startDate.year}-${startDate.month.toString().padLeft(2,'0')}-${startDate.day.toString().padLeft(2,'0')} 00:00:00";
  //     final endOfDay = "${endDate.year}-${endDate.month.toString().padLeft(2,'0')}-${endDate.day.toString().padLeft(2,'0')} 23:59:59";
  //
  //     var countQuery = db
  //         .collection("BILLS")
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         // .where("ROUTE_NUMBER", isEqualTo: routeNumber)
  //         //     .where("REGION_ID", isEqualTo: regionId)
  //         .where("SETTLED_BY", isEqualTo: cashierId)
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
  //
  //     if (routeNumber != null && routeNumber.toString().isNotEmpty) {
  //       countQuery = countQuery.where("ROUTE_NUMBER", isEqualTo: routeNumber);
  //     }
  //
  //     final countSnapshot = await countQuery.count().get();
  //
  //     var amountQuery = db
  //         .collection("BILLS")
  //         // .where("ROUTE_NUMBER", isEqualTo: routeNumber)
  //         //     .where("REGION_ID", isEqualTo: regionId)
  //         .where("SETTLED_BY", isEqualTo: cashierId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
  //
  //     if (routeNumber != null && routeNumber.toString().isNotEmpty) {
  //       amountQuery = amountQuery.where("ROUTE_NUMBER", isEqualTo: routeNumber);
  //     }
  //
  //     final amountSnapshot =
  //         await amountQuery.aggregate(sum('COUPON_AMOUNT')).get();
  //
  //     var listQuery = db
  //         .collection("BILLS")
  //         // .where("ROUTE_NUMBER", isEqualTo: routeNumber)
  //         //     .where("REGION_ID", isEqualTo: regionId)
  //         .where("SETTLED_BY", isEqualTo: cashierId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
  //
  //     if (routeNumber != null && routeNumber.toString().isNotEmpty) {
  //       listQuery = listQuery.where("ROUTE_NUMBER", isEqualTo: routeNumber);
  //     }
  //
  //     final listSnapshot = await listQuery.get();
  //
  //     totalCouponBookSaleCount = countSnapshot.count ?? 0;
  //
  //     couponBookSaleReportList.clear();
  //     couponBookSaleReportList = listSnapshot.docs
  //         .map((doc) => SalesReportModelForSe.fromMap(doc.data()))
  //         .toList();
  //
  //     couponBookSaleReportList.sort((a, b) => b.saleDate.compareTo(a.saleDate));
  //
  //     // Calculate VAT-inclusive total amount
  //     double totalAmountWithVat = 0.0;
  //     if (couponBookSaleReportList.isNotEmpty) {
  //       for (final report in couponBookSaleReportList) {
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
  //             (report.taxCategory.isEmpty ? 'INCLUDING' : report.taxCategory)
  //                 .toUpperCase();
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
  //     // Set totalCouponBookSaleAmount to VAT-inclusive total if list has data, otherwise use aggregate
  //     // Note: Aggregate doesn't include VAT, but it's better than 0 when list is empty
  //     if (couponBookSaleReportList.isNotEmpty && totalAmountWithVat > 0) {
  //       totalCouponBookSaleAmount = totalAmountWithVat;
  //     } else {
  //       // Fallback to aggregate (without VAT) when list is empty
  //       totalCouponBookSaleAmount = amountSnapshot.getSum('COUPON_AMOUNT') ?? 0;
  //     }
  //
  //     print(
  //         "couponBookSaleReportList.length: ${couponBookSaleReportList.length}");
  //     print("totalAmountWithVat: $totalAmountWithVat");
  //     print("totalCouponBookSaleAmount: $totalCouponBookSaleAmount");
  //   } catch (e, st) {
  //     debugPrint("❌ Error fetching coupon book sales: $e\n$st");
  //   } finally {
  //     isLoadingCouponBookSales = false;
  //     notifyListeners();
  //   }
  // }
  /// backend fiction
  Future<void> fetchCouponBookSalesForCashier(
    String regionId,
    String routeNumber,
    DateTime startDate,
    DateTime endDate,
  ) async {
    isLoadingCouponBookSales = true;
    notifyListeners();
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? cashierId = prefs.getString("userId");

      if (cashierId == null) {
        print("Error: Cashier ID not found in SharedPreferences");
        return;
      }

      // Format dates to ISO strings for API request
      String startStr = startDate.toIso8601String();
      String endStr = endDate.toIso8601String();

      final uri =
          Uri.parse("$backendUrl/api/coupon-book-sales-cashier").replace(
        queryParameters: {
          "regionId": regionId,
          "routeNumber": routeNumber,
          "startDate": startStr,
          "endDate": endStr,
          "cashierId": cashierId,
        },
      );

      print("Requesting coupon book sales API: $uri");
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        if (decoded != null && decoded['success'] == true) {
          final Map<String, dynamic> dataMap = decoded['data'] ?? {};

          totalCouponBookSaleCount = dataMap['totalCouponBookSaleCount'] ?? 0;
          totalCouponBookSaleAmount =
              (dataMap['totalCouponBookSaleAmount'] ?? 0.0).toDouble();

          final List<dynamic> rawReportList =
              dataMap['couponBookSaleReportList'] ?? [];
          List<SalesReportModelForSe> parsedList = [];

          for (var item in rawReportList) {
            if (item is Map) {
              final Map<String, dynamic> rawDoc =
                  Map<String, dynamic>.from(item);
              parsedList.add(SalesReportModelForSe.fromMap(rawDoc));
            }
          }

          couponBookSaleReportList = parsedList;

          print(
              "couponBookSaleReportList.length: ${couponBookSaleReportList.length}");
          print("totalCouponBookSaleAmount: $totalCouponBookSaleAmount");
        } else {
          print("API returned success: false or empty response");
        }
      } else {
        print("API Error: Received status code ${response.statusCode}");
      }
    } catch (e, st) {
      debugPrint("❌ Error fetching coupon book sales: $e\n$st");
    } finally {
      isLoadingCouponBookSales = false;
      notifyListeners();
    }
  }

  Future<void> fetchCouponBookSalesForFmCash(
    String cahId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    isLoadingCouponBookSales = true;
    notifyListeners();
    try {
      final countSnapshot = await db
          .collection("BILLS")
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("SETTLED_BY", isEqualTo: cahId)
          .where("COUPON_AMOUNT", isGreaterThan: 0)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .count()
          .get();

      final amountSnapshot = await db
          .collection("BILLS")
          .where("SETTLED_BY", isEqualTo: cahId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("COUPON_AMOUNT", isGreaterThan: 0)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .aggregate(sum('COUPON_AMOUNT'))
          .get();

      final listSnapshot = await db
          .collection("BILLS")
          .where("SETTLED_BY", isEqualTo: cahId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("COUPON_AMOUNT", isGreaterThan: 0)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .get();

      totalCouponBookSaleCount = countSnapshot.count ?? 0;

      couponBookSaleReportList.clear();
      couponBookSaleReportList = listSnapshot.docs
          .map((doc) => SalesReportModelForSe.fromMap(doc.data()))
          .toList();

      couponBookSaleReportList.sort((a, b) => b.saleDate.compareTo(a.saleDate));

      // Calculate VAT-inclusive total amount
      double totalAmountWithVat = 0.0;
      if (couponBookSaleReportList.isNotEmpty) {
        for (final report in couponBookSaleReportList) {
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

      // Set totalCouponBookSaleAmount to VAT-inclusive total if list has data, otherwise use aggregate
      // Note: Aggregate doesn't include VAT, but it's better than 0 when list is empty
      if (couponBookSaleReportList.isNotEmpty && totalAmountWithVat > 0) {
        totalCouponBookSaleAmount = totalAmountWithVat;
      } else {
        // Fallback to aggregate (without VAT) when list is empty
        totalCouponBookSaleAmount = amountSnapshot.getSum('COUPON_AMOUNT') ?? 0;
      }

      print(
          "couponBookSaleReportList.length: ${couponBookSaleReportList.length}");
      print("totalAmountWithVat: $totalAmountWithVat");
      print("totalCouponBookSaleAmount: $totalCouponBookSaleAmount");
    } catch (e, st) {
      debugPrint("❌ Error fetching coupon book sales: $e\n$st");
    } finally {
      isLoadingCouponBookSales = false;
      notifyListeners();
    }
  }

  // Future<void> fetchCouponBookSalesForFinAll(
  //   DateTime startDate,
  //   DateTime endDate,
  // ) async {
  //   isLoadingCouponBookSales = true;
  //   notifyListeners();
  //
  //   final startOfDay =
  //       "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //   final endOfDay =
  //       "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
  //
  //   try {
  //     final countSnapshot = await db
  //         .collection("BILLS")
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         // .where("ROUTE_NUMBER", isEqualTo: routeNumber)
  //         //     .where("REGION_ID", isEqualTo: regionId)
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .count()
  //         .get();
  //
  //     final amountSnapshot = await db
  //         .collection("BILLS")
  //         // .where("ROUTE_NUMBER", isEqualTo: routeNumber)
  //         //     .where("REGION_ID", isEqualTo: regionId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .aggregate(sum('COUPON_AMOUNT'))
  //         .get();
  //
  //     final listSnapshot = await db
  //         .collection("BILLS")
  //         // .where("ROUTE_NUMBER", isEqualTo: routeNumber)
  //         //     .where("REGION_ID", isEqualTo: regionId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .get();
  //
  //     totalCouponBookSaleCount = countSnapshot.count ?? 0;
  //
  //     couponBookSaleReportList.clear();
  //     couponBookSaleReportList = listSnapshot.docs
  //         .map((doc) => SalesReportModelForSe.fromMap(doc.data()))
  //         .toList();
  //
  //     couponBookSaleReportList.sort((a, b) => b.saleDate.compareTo(a.saleDate));
  //
  //     // Calculate VAT-inclusive total amount
  //     double totalAmountWithVat = 0.0;
  //     if (couponBookSaleReportList.isNotEmpty) {
  //       for (final report in couponBookSaleReportList) {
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
  //             (report.taxCategory.isEmpty ? 'INCLUDING' : report.taxCategory)
  //                 .toUpperCase();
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
  //     // Set totalCouponBookSaleAmount to VAT-inclusive total if list has data, otherwise use aggregate
  //     // Note: Aggregate doesn't include VAT, but it's better than 0 when list is empty
  //     if (couponBookSaleReportList.isNotEmpty && totalAmountWithVat > 0) {
  //       totalCouponBookSaleAmount = totalAmountWithVat;
  //     } else {
  //       // Fallback to aggregate (without VAT) when list is empty
  //       totalCouponBookSaleAmount = amountSnapshot.getSum('COUPON_AMOUNT') ?? 0;
  //     }
  //
  //     print(
  //         "couponBookSaleReportList.length: ${couponBookSaleReportList.length}");
  //     print("totalAmountWithVat: $totalAmountWithVat");
  //     print("totalCouponBookSaleAmount: $totalCouponBookSaleAmount");
  //   } catch (e, st) {
  //     debugPrint("❌ Error fetching coupon book sales: $e\n$st");
  //   } finally {
  //     isLoadingCouponBookSales = false;
  //     notifyListeners();
  //   }
  // }

  /// backend function\
  // Future<void> fetchCouponBookSalesForFinAll(
  //     DateTime startDate, DateTime endDate) async {
  //   final session = FirestoreLogger.I.startSession(
  //     functionName: 'fetchCouponBookSalesForFinAll',
  //   );
  //   print("🔥 [FM Telemetry] fetchCouponBookSalesForFinAll started");
  //   isLoadingCouponBookSales = true;
  //   notifyListeners();
  //
  //   try {
  //     final startStr =
  //         "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}";
  //     final endStr =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";
  //
  //     final url = Uri.parse("$backendUrl/api/finance-manager/coupon-book-sales"
  //         "?startDate=$startStr&endDate=$endStr");
  //
  //     print("Fetching coupon book sales from Node API: $url");
  //     final response = await http.get(url);
  //
  //     if (response.statusCode == 200) {
  //       final json = jsonDecode(response.body);
  //       if (json['success'] == true) {
  //         final d = json['data'];
  //         totalCouponBookSaleCount = d['totalCouponBookSaleCount'] ?? 0;
  //         totalCouponBookSaleAmount =
  //             (d['totalCouponBookSaleAmount'] ?? 0.0).toDouble();
  //         couponBookSaleReportList = List<SalesReportModelForSe>.from(
  //             (d['couponBookSaleReportList'] as List).map((e) =>
  //                 SalesReportModelForSe.fromMap(Map<String, dynamic>.from(e))));
  //         print(
  //             "✅ [FM Telemetry] fetchCouponBookSalesForFinAll completed: ${couponBookSaleReportList.length} items");
  //       } else {
  //         throw Exception(
  //             json['message'] ?? 'Failed to load coupon book sales');
  //       }
  //     } else {
  //       throw Exception('Server returned status code: ${response.statusCode}');
  //     }
  //
  //     print(
  //         "couponBookSaleReportList.length: ${couponBookSaleReportList.length}");
  //     print("totalCouponBookSaleAmount: $totalCouponBookSaleAmount");
  //   } catch (e, st) {
  //     session.trackError(e.toString(), st);
  //     debugPrint("❌ [FM Telemetry] Error fetching coupon book sales: $e\n$st");
  //   } finally {
  //     isLoadingCouponBookSales = false;
  //     notifyListeners();
  //     session.end();
  //   }
  // }
  /// big query function
  Future<void> fetchCouponBookSalesForFinAll(
      DateTime startDate, DateTime endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCouponBookSalesForFinAll',
    );
    print("🔥 [FM Telemetry] fetchCouponBookSalesForFinAll started");
    isLoadingCouponBookSales = true;
    notifyListeners();

    try {
      final startStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}";
      final endStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      // ✅ ADDED &useBigQuery=true to the URL
      final url = Uri.parse("$backendUrl/api/finance-manager/coupon-book-sales"
          "?startDate=$startStr&endDate=$endStr&useBigQuery=true");

      print("Fetching coupon book sales from Node API: $url");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        if (json['success'] == true) {
          final d = json['data'];
          totalCouponBookSaleCount = d['totalCouponBookSaleCount'] ?? 0;
          totalCouponBookSaleAmount =
              (d['totalCouponBookSaleAmount'] ?? 0.0).toDouble();
          couponBookSaleReportList = List<SalesReportModelForSe>.from(
              (d['couponBookSaleReportList'] as List).map((e) =>
                  SalesReportModelForSe.fromMap(Map<String, dynamic>.from(e))));
          print(
              "✅ [FM Telemetry] fetchCouponBookSalesForFinAll completed: ${couponBookSaleReportList.length} items");
        } else {
          throw Exception(
              json['message'] ?? 'Failed to load coupon book sales');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }

      print(
          "couponBookSaleReportList.length: ${couponBookSaleReportList.length}");
      print("totalCouponBookSaleAmount: $totalCouponBookSaleAmount");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint("❌ [FM Telemetry] Error fetching coupon book sales: $e\n$st");
    } finally {
      isLoadingCouponBookSales = false;
      notifyListeners();
      session.end();
    }
  }

  List<SearchTabsModel> cashierSearchedTabList = [];

  Future<void> addToCashierSearchedTabList(
      String searchType,
      String itemId,
      String staffName,
      String staffId,
      String phone,
      String staffJobRole,
      List<dynamic> routeNumber,
      String key,
      double creditLimit,
      List<String> staffNamesList) async {
    final prefs = await SharedPreferences.getInstance();
    final region = prefs.getString('region') ?? '';
    final regionId = prefs.getString('regionId') ?? '';

    // ✅ Check if a tab already exists for this itemId + category
    final existingIndex =
        cashierSearchedTabList.indexWhere((tab) => tab.queryItemId == itemId
            // tab.queryId == key
            // && tab.queryItemId == itemId,
            // (tab) => tab.queryId == key,
            );

    if (existingIndex != -1) {
      // ✅ Tab exists: update staffNameList if staffName not already added
      final existingTab = cashierSearchedTabList[existingIndex];
      // staffNamesList=[];
      if (!existingTab.staffNameList.contains(staffName)) {
        final updatedStaffList = [...existingTab.staffNameList, staffName];
        cashierSearchedTabList[existingIndex] = SearchTabsModel(
          query: existingTab.query,
          queryCategory: existingTab.queryCategory,
          queryId: existingTab.queryId, // Keep existing queryId!
          queryItemId: existingTab.queryItemId,
          routeNumber: existingTab.routeNumber,
          region: existingTab.region,
          regionId: existingTab.regionId,
          staffJobRole: existingTab.staffJobRole,
          creditLimit: existingTab.creditLimit,
          staffName: existingTab.staffName,
          staffId: existingTab.staffId,
          staffPhone: existingTab.staffPhone,
          addedDate: existingTab.addedDate,
          staffNameList: updatedStaffList,
        );
      }
      notifyListeners();
      // ✅ No need to add new tab
      return;
    }

    // ✅ Else create new tab
    final queryId = "QUERY${DateTime.now().millisecondsSinceEpoch}";
    final newTab = SearchTabsModel(
      query: searchRouteOrSeCt.text,
      queryCategory: searchType,
      queryId: queryId,
      queryItemId: itemId,
      routeNumber: routeNumber,
      region: region,
      regionId: regionId,
      staffJobRole: staffJobRole,
      creditLimit: creditLimit,
      staffName: staffName,
      staffId: staffId,
      staffPhone: phone,
      addedDate: DateTime.now(),
      staffNameList: searchType == "ROUTE" ? staffNamesList : [staffName],
    );
    cashierSearchedTabList.add(newTab);

    notifyListeners();
  }

  clearSearchTabInHome(String queryId, String userId) async {
    print("djshbchusbhbbv : " + queryId);
    cashierSearchedTabList.removeWhere((e) => e.queryId == queryId);
    notifyListeners();
  }

  /// page

  int _currentPage = 1;
  int _itemsPerPage = 10;
  int get currentPage => _currentPage;
  int get itemsPerPage => _itemsPerPage;
  int get totalPages => (filteredSettlements.isEmpty)
      ? 1
      : ((filteredSettlements.length / _itemsPerPage).ceil());

  // Get paginated settlements
  List<CreditSettlementModel> get paginatedSettlements {
    if (filteredSettlements.isEmpty) return [];

    final startIndex = (_currentPage - 1) * _itemsPerPage;
    final endIndex =
        min(startIndex + _itemsPerPage, filteredSettlements.length);

    if (startIndex >= filteredSettlements.length) {
      _currentPage = 1;
      return paginatedSettlements;
    }

    return filteredSettlements.sublist(startIndex, endIndex);
  }

  void setPage(int page) {
    if (page < 1 || page > totalPages) return;
    _currentPage = page;
    notifyListeners();
  }

  void nextPage() {
    if (_currentPage < totalPages) {
      _currentPage++;
      notifyListeners();
    }
  }

  void prevPage() {
    if (_currentPage > 1) {
      _currentPage--;
      notifyListeners();
    }
  }

  void filterSettlementsForCredit() {
    final searchTerm = creditSearchController.text.toLowerCase();

    if (searchTerm.isEmpty && filterStartDate == null) {
      filteredSettlements = List.from(creditSettlements);
    } else {
      filteredSettlements = creditSettlements.where((settlement) {
        bool matchesSearch = searchTerm.isEmpty ||
            settlement.salesmanName.toLowerCase().contains(searchTerm) ||
            settlement.salesmanRoute.toLowerCase().contains(searchTerm) ||
            settlement.salesmanId.toLowerCase().contains(searchTerm);

        bool matchesDateRange = filterStartDate == null ||
            (settlement.settlementDate.isAfter(filterStartDate!) &&
                settlement.settlementDate
                    .isBefore(filterEndDate!.add(Duration(days: 1))));

        return matchesSearch && matchesDateRange;
      }).toList();
    }

    _currentPage = 1;
    getCreditSettlementCardTotals();
    notifyListeners();
  }

  void clearFiltersForCredit() {
    creditSearchController.clear();
    // filterStartDate = null;
    // filterEndDate = null;
    selectedRouteNo = "Select Route";
    filteredSettlements = List.from(creditSettlements);
    _currentPage = 1;
    getCreditSettlementCardTotals(
      fromDate: filterStartDate,
      toDate: filterEndDate,
    );
    notifyListeners();
  }

  void clearFiltersForCreditBM(String regionId) {
    creditSearchController.clear();
    // filterStartDate = null;
    // filterEndDate = null;
    selectedRouteNo = "Select Route";
    filteredSettlements = List.from(creditSettlements);
    _currentPage = 1;
    getCreditSettlementCardTotalsBM(
      fromDate: filterStartDate,
      toDate: filterEndDate,
      regionId: regionId,
    );
    notifyListeners();
  }

  String dialyClosingStatus = '';
  StreamSubscription? streamSubscription;
  Future<void> fetchDailyClosingStatusUnified({
    required String regionID,
    required String from,
    required String id,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDailyClosingStatusUnified',
      customTag: from,
    );

    try {
      print('RegionID: $regionID');
      print('From: $from');
      print('ID: $id');
      await streamSubscription?.cancel();

      Query query;
      String collectionName = '';

      if (from == 'ROUTE') {
        collectionName = 'ROUTES';
        query = db
            .collection('ROUTES')
            .where('ROUTE_NO', isEqualTo: id)
            .where('REGION_ID', isEqualTo: regionID);
      } else if (from == 'EXECUTIVE') {
        collectionName = 'STAFF_DETAILS';
        query = db.collection('STAFF_DETAILS').where('STAFF_ID', isEqualTo: id);
      } else {
        print('Invalid "from" value: $from');
        return;
      }

      session.trackListen(collectionName, 'from: $from, id: $id');

      streamSubscription = query.snapshots().listen((querySnapshot) {
        if (querySnapshot.docs.isNotEmpty) {
          final doc = querySnapshot.docs.first;
          final dailyClosingStatus = doc['DAILY_CLOSING'] ?? 'NO';
          dialyClosingStatus = dailyClosingStatus == 'YES' ? 'Closed' : '';
          notifyListeners();
          print('Daily Closing Status: $dailyClosingStatus');
        } else {
          dialyClosingStatus = '';
          notifyListeners();
          print('No matching record found');
        }
      }, onError: (error) {
        session.trackError(error.toString());
        print('Error: ${error.toString()}');
      });
    } catch (e, stackTrace) {
      session.trackError(e.toString(), stackTrace);
      print('Error: ${e.toString()}');
    } finally {
      session.end();
    }
  }
  // Future<void> fetchDailyClosingStatusUnified({
  //   required String regionID,
  //   required String from,
  //   required String id,
  // })
  // async {
  //   DateTime today = DateTime.now();
  //   DateTime startOfDay = DateTime(today.year, today.month, today.day, 0, 0, 0);
  //   DateTime endOfDay = DateTime(today.year, today.month, today.day, 23, 59, 59);
  //
  //   print('RegionID: $regionID');
  //   print('From: $from');
  //   print('ID: $id');
  //   print('Start: $startOfDay');
  //   print('End: $endOfDay');
  //
  //   try {
  //     await streamSubscription?.cancel();
  //
  //     Query query = FirebaseFirestore.instance
  //         .collection('DAILY_CLOSING')
  //         .where('CLOSED_BY_REGION_ID', isEqualTo: regionID)
  //         .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
  //         .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay);
  //
  //     if (from == 'ROUTE') {
  //       query = query.where('ADDED_ROUTE_NUMBER', isEqualTo: id);
  //     } else if (from == 'EXECUTIVE') {
  //       query = query.where('ADDED_EXECUTIVE_ID', isEqualTo: id);
  //     } else {
  //       print('Invalid "from" value: $from');
  //       return;
  //     }
  //     streamSubscription = query.snapshots().listen((querySnapshot) {
  //       print("Documents found: ${querySnapshot.docs.length}");
  //
  //       if (querySnapshot.docs.isNotEmpty) {
  //         final doc = querySnapshot.docs.first;
  //         final status = doc['STATUS'];
  //         dialyClosingStatus = status;
  //         notifyListeners();
  //         print(' ERJKKERFRE ');
  //         print('Status: $status');
  //       }
  //       else {
  //         print('No matching daily closing record found');
  //       }
  //     }, onError: (error) {
  //       print(error.toString() + ' IJFEERF ');
  //     });
  //   } catch (e) {
  //     print(e.toString() + ' IJFEERF ');
  //   }
  // }

  void stopListening() {
    streamSubscription?.cancel();
    streamSubscription = null;
  }

  /// notification ............

  List<NotificationModel> notificationList = [];
  int unreadCount = 0;
  StreamSubscription<QuerySnapshot>? _notificationSubscription;
  void startNotificationListener() async {
    try {
      await _notificationSubscription?.cancel();
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('regionId');
      String? userId = prefs.getString('userId');

      // Match admin notifications for role; filter by region in memory (avoids
      // strict same-day window that hid older notifications).
      Stream<QuerySnapshot> stream = FirebaseFirestore.instance
          .collection('NOTIFICATIONS')
          .where('NOTIFICATION_JOB_ROLE', arrayContains: "Cashier")
          .snapshots();

      _notificationSubscription = stream.listen((snapshot) {
        notificationList.clear();
        unreadCount = 0;

        final trimmedRegion = regionId?.trim();

        for (var doc in snapshot.docs) {
          var data = doc.data() as Map<String, dynamic>;

          List<String> regionIds =
              List<String>.from(data['NOTIFICATION_REGION_ID'] ?? []);
          if (trimmedRegion != null &&
              trimmedRegion.isNotEmpty &&
              !regionIds.any((r) => r.trim() == trimmedRegion)) {
            continue;
          }

          NotificationModel notification = NotificationModel(
            data['NOTIFICATION_ID'] ?? doc.id,
            data['NOTIFICATION_TITLE'] ?? '',
            data['NOTIFICATION_DESCRIPTION'] ?? '',
            (data['NOTIFICATION_ADDED_TIME'] as Timestamp?)?.toDate() ??
                DateTime.now(),
            List<String>.from(data['NOTIFICATION_ROUTES'] ?? []),
          );

          notificationList.add(notification);

          List<String> viewedBy = List<String>.from(data['VIEWED_BY'] ?? []);
          if (userId != null &&
              userId.isNotEmpty &&
              !viewedBy.contains(userId)) {
            unreadCount++;
          }
        }

        notificationList.sort((a, b) =>
            (b.time ?? DateTime.now()).compareTo(a.time ?? DateTime.now()));

        notifyListeners();
      });
    } catch (e) {
      print("Error starting notification listener: $e");
    }
  }

  // void startNotificationListener() async {
  //   try {
  //     await _notificationSubscription?.cancel();
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     String? regionId = prefs.getString('regionId');
  //     String? userId = prefs.getString('userId');
  //     DateTime day = DateTime.now();
  //     DateTime firstDate = DateTime(day.year, day.month, day.day);
  //     DateTime endDate =
  //         firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
  //     _notificationSubscription = FirebaseFirestore.instance
  //         .collection('NOTIFICATIONS')
  //         .where('NOTIFICATION_REGION_ID', arrayContains: regionId)
  //         // .where('NOTIFICATION_JOB_ROLE', arrayContains: "Cashier")
  //         .where('NOTIFICATION_ADDED_TIME', isGreaterThanOrEqualTo: firstDate)
  //         .where('NOTIFICATION_ADDED_TIME', isLessThanOrEqualTo: endDate)
  //         .orderBy('NOTIFICATION_ADDED_TIME', descending: true)
  //         .snapshots()
  //         .listen((querySnapshot) {
  //       notificationList.clear();
  //       unreadCount = 0;
  //
  //       for (var doc in querySnapshot.docs) {
  //         Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //
  //         List<String> regionIds =
  //             List<String>.from(data['NOTIFICATION_REGION_ID'] ?? []);
  //
  //         if (regionIds.contains(regionId)) {
  //           NotificationModel notification = NotificationModel(
  //             data['NOTIFICATION_ID'] ?? '',
  //             data['NOTIFICATION_TITLE'] ?? '',
  //             data['NOTIFICATION_DESCRIPTION'] ?? '',
  //             (data['NOTIFICATION_ADDED_TIME'] as Timestamp?)?.toDate() ??
  //                 DateTime.now(),
  //             List<String>.from(data['NOTIFICATION_ROUTES'] ?? []),
  //           );
  //           notificationList.add(notification);
  //           List<String> viewedBy = List<String>.from(data['VIEWED_BY'] ?? []);
  //           if (!viewedBy.contains(userId)) {
  //             unreadCount++;
  //           }
  //         }
  //       }
  //
  //       notifyListeners();
  //     });
  //   } catch (e) {
  //     print('Error starting notification listener: $e');
  //   }
  // }

  Future<void> markNotificationsAsRead() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');

      if (userId != null) {
        for (var notification in notificationList) {
          await FirebaseFirestore.instance
              .collection('NOTIFICATIONS')
              .where('NOTIFICATION_ID', isEqualTo: notification.id)
              .get()
              .then((querySnapshot) {
            for (var doc in querySnapshot.docs) {
              List<String> viewedBy =
                  List<String>.from(doc.data()['VIEWED_BY'] ?? []);
              if (!viewedBy.contains(userId)) {
                viewedBy.add(userId);
                doc.reference.update({'VIEWED_BY': viewedBy});
              }
            }
          });
        }
        unreadCount = 0;
        notifyListeners();
      }
    } catch (e) {
      print('Error marking notifications as read: $e');
    }
  }

  void stopNotificationListener() {
    _notificationSubscription?.cancel();
    _notificationSubscription = null;
  }

  bool _isDriverSelected = false;
  bool get isDriverSelected => _isDriverSelected;

  void setDriverSelected(bool value) {
    _isDriverSelected = value;
    print("DriverSelected Updated: $_isDriverSelected");
    notifyListeners();
  }

  /// fetch shortage and excess........
  Future<void> fetchShortageOrExcessByRoute(
      String routeId, regionId, String type,
      {DateTime? selectedDate}) async {
    print("clikedddddddddddddd");
    customersByPaymentTypeList.clear();
    DateTime day = selectedDate ?? DateTime.now(); // ←←← Important

    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
    // DateTime firstDate = DateTime(day.year, day.month, day.day);
    //
    // DateTime endDate =
    //     firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
    //
    // final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

// ✅ String values
//     String startDateStr = formatter.format(firstDate);
//     String endDateStr = formatter.format(endDate);

    print("Fetching $type for staffId: $routeId from $firstDate to $endDate");

    try {
      QuerySnapshot<Map<String, dynamic>> snapshot = await db
          .collection('SHORTAGE_OR_EXCESS')
          .where("ROUTE_NUMBER", arrayContains: routeId)
          .where("REGION_ID", isEqualTo: regionId)
          .where("TYPE", isEqualTo: type)
          .where("APPROVAL_STATUS", whereIn: ["PENDING", 'REJECT'])
          .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      print("Total docs fetched: ${snapshot.docs.length}");
    } catch (e, st) {
      print("Error fetching $type data: $e");
      print("Stacktrace: $st");
    }

    print(
        "Final customersByPaymentTypeList length: ${customersByPaymentTypeList.length}");
    notifyListeners();
  }

  Future<void> fetchShortageOrExcess(String staffId, String type,
      {DateTime? selectedDate}) async {
    print("clikedddddddddddddd");
    customersByPaymentTypeList.clear();
    DateTime day = selectedDate ?? DateTime.now(); // ←←← Important

    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    print("Fetching $type for staffId: $staffId from $firstDate to $endDate");

    try {
      QuerySnapshot<Map<String, dynamic>> snapshot = await db
          .collection('SHORTAGE_OR_EXCESS')
          .where("ADDED_BY", isEqualTo: staffId)
          .where("TYPE", isEqualTo: type)
          .where("APPROVAL_STATUS", whereIn: ["PENDING", 'REJECT'])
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

  Future<void> fetchSeOrRouteAllSalesReport(
      String routeID, regionId, DateTime startDate, DateTime endDate,
      {bool isSalesmenRequired = false}) async {
    final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

    // ✅ Convert to String
    String startDateStr = formatter.format(startDate);
    String endDateStr = formatter.format(endDate);
    DateTime startDateTime =
        DateTime(startDate.year, startDate.month, startDate.day, 0, 0, 0);
    DateTime endDateTime =
        DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59);

    print(
        "fetchSeOrRouteSalesReport called with ROUTE : $routeID $regionId, startDate: $startDate, endDate: $endDate, isSalesmenRequired: $isSalesmenRequired");
    if (isFetchingSalesReport) {
      return;
    }
    print("eeeeeeeeeeeeeeeeee  : $isSalesmenRequired");
    try {
      cashierSalesReportAmountList.clear();
      cashierSalesReportCountList.clear();
      isFetchingSalesReport = true;
      depositReturnedAmount = 0;
      totalSalesAmount = 0;
      totalSalesByCardAmount = 0;
      totalSalesByCashAmount = 0;
      totalSalesByCashAmountCount = 0;
      totalSalesByCorporateCustomers = 0;
      totalSalesByCorporateCustomersCount = 0;
      totalPenalty = 0;
      totalPenaltyCount = 0;
      totalSaleCreditAmount = 0;
      totalSaleCreditCount = 0;
      totalSalesCouponAmount = 0;
      totalSalesCouponCount = 0;
      totalCouponBookSaleAmount = 0;
      totalCouponBookSaleCount = 0;
      shortageAmount = 0;
      shortageCount = 0;
      excessCount = 0;
      excessAmount = 0;
      saleByCouponAmount = 0;
      totalCreditCustomerAmount = 0;
      totalCreditCustomerCount = 0;
      depositReturnedCount = 0;
      lostBillsTotal = 0;
      couponReceivedCash = 0;
      cashToCardTransfer = 0.0;
      cardToCashTransfer = 0.0;
      print(
          "eeeeeeeeeeeeeeeeee  : $isSalesmenRequired Region ID $regionId ROUTE ID $routeID startDate $startDate");
      final results = await Future.wait([
        // Total Sales Amount
        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('SALES_AMOUNT_TOTAL_ONLY'))
            .get(),
        // Card Payments Amount
        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("PAYMENT_TYPE", arrayContains: "CARD")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('CARD'))
            .get(),
        // Card Payments Count
        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .where("CARD", isGreaterThan: 0)
            .count()
            .get(),

        // Corporate Customer Amount
        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('GRAND_TOTAL'))
            .get(),

        // Corporate Customer Count
        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
            .where("GRAND_TOTAL", isNotEqualTo: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .count()
            .get(),

        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            // .where("PAYMENT_TYPE", arrayContains: "CASH")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('CASH'))
            .get(),
        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .where("CASH", isGreaterThan: 0)
            .count()
            .get(),

        // Credit Payments Amount
        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("PAYMENT_TYPE", arrayContains: "CREDIT")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('CREDIT'))
            .get(),
        // Credit Payments Count
        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .where("CREDIT", isGreaterThan: 0)
            .count()
            .get(),

        // lost.....
        db
            .collection("SERVICE_AGREEMENTS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_ADMIN_TYPE', whereIn: ['SALESMAN', 'DRIVER'])
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('TOTAL_PRICE'))
            .get(),
        db
            .collection("SERVICE_AGREEMENTS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_ADMIN_TYPE', whereIn: ['SALESMAN', 'DRIVER'])
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .count()
            .get(),

        db
            .collection("SERVICE_AGREEMENTS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_ADMIN_TYPE', whereIn: ['SALESMAN', 'DRIVER'])
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
            .where("RETURN_AMOUNT", isLessThan: 0)
            .aggregate(sum('RETURN_AMOUNT'))
            .get(),

        /// coupon book sale

        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('COUPON'))
            .get(),
        // Credit Payments Count
        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .where("COUPON", isGreaterThan: 0)
            .count()
            .get(),

        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('CREDIT'))
            .get(),

        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .count()
            .get(),

        db
            .collection("SERVICE_AGREEMENTS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_ADMIN_TYPE', whereIn: ['SALESMAN', 'DRIVER'])
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
            // .where("RETURN_AMOUNT", isLessThan: 0)
            .count()
            .get(),

        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('VAT_AMOUNT'))
            .get(),

        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('COUPON_COUNT'))
            .get(),

        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('LOST_AMOUNT'))
            .get(),

        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('COUPON_COUNT'))
            .get(),

        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('RETURN_AMOUNT'))
            .get(),
        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("LOST_AMOUNT", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('LOST_AMOUNT'))
            .get(),
        db
            .collection("BILLS")
            .where("TYPE", isEqualTo: "COUPON_RECEIVED")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['Salesman', 'Driver'])
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('CASH'))
            .get(),
        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: int.tryParse(routeID) ?? routeID)
            .where('STAFF_JOB_ROLE', whereIn: ['Salesman', 'Driver'])
            .where("TYPE", isEqualTo: "EXCESS_TRANSFER")
            .where("FROM_TYPE", isEqualTo: "CASH")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('TRANSFER_AMOUNT'))
            .get(),

        db
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: int.tryParse(routeID) ?? routeID)
            .where('STAFF_JOB_ROLE', whereIn: ['Salesman', 'Driver'])
            .where("TYPE", isEqualTo: "EXCESS_TRANSFER")
            .where("FROM_TYPE", isEqualTo: "CARD")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('TRANSFER_AMOUNT'))
            .get(),
        db // ★ NEW — index 26
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('BANK_AMOUNT'))
            .get(),

        db // ★ NEW — index 27
            .collection("BILLS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeID)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .where("BANK_AMOUNT", isGreaterThan: 0)
            .count()
            .get(),
      ]);

      saleByCouponAmount = 0.0;

      QuerySnapshot<Map<String, dynamic>> couponSaleBills = await db
          .collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeID)
          .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
          .where("PAYMENT_TYPE", arrayContains: "COUPON")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .get();

      for (var doc in couponSaleBills.docs) {
        final data = doc.data();

        if (data["COUPON_DETAILS"] is List) {
          List couponList = data["COUPON_DETAILS"];

          for (var coupon in couponList) {
            final redeemedCount = (coupon["redeemed_count"] ?? 0).toDouble();
            final leafPrice = (coupon["leaf_price"] ?? 0).toDouble();
            final couponName = (coupon["coupon_name"] ?? "").toString();

            if (redeemedCount > 0) {
              final amount = redeemedCount * leafPrice;
              saleByCouponAmount += amount;
              print(
                  "Bill ${doc.id} → $couponName : $redeemedCount × $leafPrice = $amount AED");
            }
          }
        }
      }
      QuerySnapshot<Map<String, dynamic>> shortageSnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", arrayContains: routeID)
          .where('ADDED_BY_TYPE', whereIn: ["Sales Executive", 'Driver'])
          .where("TYPE", isEqualTo: "Shortage")
          .where("APPROVAL_STATUS", whereIn: ["PENDING", 'REJECT'])
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startDateTime)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDateTime)
          .get();

      for (var doc in shortageSnapshot.docs) {
        print(
            "Total shortageeeeeeee documents: ${shortageSnapshot.docs.length}");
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
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", arrayContains: routeID)
          .where('ADDED_BY_TYPE', whereIn: ["Sales Executive", 'Driver'])
          .where("TYPE", isEqualTo: "Excess")
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startDateTime)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDateTime)
          .get();
      print("Total excess documents: ${excessSnapshot.docs.length}");
      for (var doc in excessSnapshot.docs) {
        final data = doc.data();
        print("=== Document ${doc.id} ===");
        print("Full document: $data");

        List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];

        for (var product in otherProducts) {
          int qty = product["quantity"] ?? 0;
          double price = (product["PRICE"] ?? 0.0).toDouble();
          excessAmount += price * qty;
          excessCount += qty;
        }
      }

      // totalSalesAmount = results[0].getSum('TOTAL_SALES_AMOUNT') ?? 0;
      totalSalesAmount = results[0].getSum('SALES_AMOUNT_TOTAL_ONLY') ?? 0;
      totalSalesByCardAmount = results[1].getSum('CARD') ?? 0;
      totalCountByCard = results[2].count ?? 0;
      totalSalesByCorporateCustomers = results[3].getSum('GRAND_TOTAL') ?? 0;
      totalSalesByCorporateCustomersCount = results[4].count ?? 0;
      totalSalesByCashAmount = results[5].getSum('CASH') ?? 0;
      totalSalesByCashAmountCount = results[6].count ?? 0;
      totalSaleCreditAmount = results[7].getSum('CREDIT') ?? 0;
      totalSaleCreditCount = results[8].count ?? 0;
      totalPenalty = results[9].getSum('TOTAL_PRICE') ?? 0;
      totalPenaltyCount = results[10].count ?? 0;
      depositReturnedAmount = results[11].getSum('RETURN_AMOUNT') ?? 0;
      totalSalesCouponAmount = results[12].getSum('COUPON') ?? 0;
      totalSalesCouponCount = results[13].count ?? 0;
      totalCreditCustomerAmount = results[14].getSum('CREDIT') ?? 0;
      totalCreditCustomerCount = results[15].count ?? 0;
      depositReturnedCount = results[16].count ?? 0;
      totalVatAmount = results[17].getSum('VAT_AMOUNT') ?? 0;
      couponLeafCount = (results[18].getSum('COUPON_COUNT') ?? 0).toInt();
      totalLostAmount = results[19].getSum('LOST_AMOUNT') ?? 0;
      returnTotal = results[21].getSum('RETURN_AMOUNT') ?? 0;
      lostBillsTotal = (results[22].getSum('LOST_AMOUNT') ?? 0).toDouble();
      couponReceivedCash = (results[23].getSum('CASH') ?? 0).toDouble();
      cashToCardTransfer =
          (results[24].getSum('TRANSFER_AMOUNT') ?? 0).toDouble();
      cardToCashTransfer =
          (results[25].getSum('TRANSFER_AMOUNT') ?? 0).toDouble();
      totalSalesByOnlineAmount =
          (results[26].getSum('BANK_AMOUNT') ?? 0).toDouble(); // ★ NEW
      totalCountByOnline = results[27].count ?? 0;
      print('${totalSalesByOnlineAmount} mkmknkref ');
      print('${cashToCardTransfer} mkmksdasdasasdasdasdankref ');
      print('${cardToCashTransfer} mkmknkresdaf ');
      print('${returnTotal} mkmknkrefroutecliktimeeeeee ');
      print(
          '${returnTotal} mkmknkref ${(totalCreditCustomerAmount - totalLostAmount)}');
      totalCreditCustomerAmount =
          totalCreditCustomerAmount - totalLostAmount + (returnTotal);
      totalSalesByCashAmount = totalSalesByCashAmount + totalLostAmount;

      totalSalesByCashAmount =
          totalSalesByCashAmount - cashToCardTransfer + cardToCashTransfer;
      totalSalesByCardAmount =
          totalSalesByCardAmount + cashToCardTransfer - cardToCashTransfer;

      print("coming......");
      totalDepositReturnBottles = 0.0;
      QuerySnapshot<Map<String, dynamic>> depositReturnSnapshot = await db
          .collection("SERVICE_AGREEMENTS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeID)
          // .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN','DRIVER'])
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
          // .where("RETURN_AMOUNT", isLessThan: 0)
          .get();
      depositReturnedCount = 0;
      for (var doc in depositReturnSnapshot.docs) {
        final data = doc.data();
        print("routecaseeeeeeeeeeeeeeeeee: ${doc.id}");
        int bottleCount = 0;

        if (data["FIVE_GALLON_BOTTLE"] != null &&
            data["FIVE_GALLON_BOTTLE"] is Map) {
          var depositValue = data["FIVE_GALLON_BOTTLE"]["DEPOSIT"];
          bottleCount = depositValue is int
              ? depositValue
              : (depositValue is double
                  ? depositValue.toInt()
                  : int.tryParse(depositValue.toString()) ?? 0);
        }
        if (bottleCount <= 0) continue;
        depositReturnedCount += 1;
        double depositPrice = 20.0;
        if (data["FIVE_GALLON_BOTTLE"] != null && data["FIVE_GALLON_BOTTLE"] is Map) {
          var priceVal = data["FIVE_GALLON_BOTTLE"]["DEPOSIT_PRICE"];
          if (priceVal != null) {
            double p = priceVal is num ? priceVal.toDouble() : (double.tryParse(priceVal.toString()) ?? 20.0);
            if (p > 0) {
              depositPrice = p;
            }
          }
        }
        totalDepositReturnBottles += depositPrice * bottleCount;
        print(totalDepositReturnBottles);
        print("routebasedddddddddddddddddddd");
      }

      // shortageAmount = results[15].getSum('PRICE') ?? 0;
      // shortageCount  = results[16].count ?? 0;
      // excessAmount   = results[17].getSum('PRICE') ?? 0;
      // excessCount    = results[18].count ?? 0;

      print("totalcreditCount  $couponLeafCount");
      print("totalcreditAmount  $totalSaleCreditAmount");
      print("excessAmount11111111111  $excessAmount");
      // print("excessAmount  $userId");

      final couponBookCountSnapshot = await db
          .collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeID)
          .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("COUPON_BOOK", isEqualTo: "YES")
          .where("COUPON_AMOUNT", isGreaterThan: 0)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .count()
          .get();

      final couponBookAmountSnapshot = await db
          .collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
          .where("ROUTE_NUMBER", isEqualTo: routeID)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("COUPON_BOOK", isEqualTo: "YES")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .aggregate(sum('COUPON_AMOUNT'))
          .get();

      // Fetch list of coupon book sale documents for VAT calculation
      final couponBookListSnapshot = await db
          .collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeID)
          .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("COUPON_AMOUNT", isGreaterThan: 0)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .get();

      print(totalCouponBookSaleAmount);
      print(totalCouponBookSaleCount);
      totalCouponBookSaleCount = 0;
      totalCouponBookSaleAmount = 0;
      totalCouponsFromData = 0;
      totalCouponBookSaleCount = couponBookCountSnapshot.count ?? 0;

      // Calculate VAT-inclusive total amount from the list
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

      // Set totalCouponBookSaleAmount to VAT-inclusive total if list has data, otherwise use aggregate
      if (couponBookListSnapshot.docs.isNotEmpty && totalAmountWithVat > 0) {
        totalCouponBookSaleAmount = totalAmountWithVat;
      } else {
        // Fallback to aggregate (without VAT) when list is empty
        totalCouponBookSaleAmount =
            couponBookAmountSnapshot.getSum('COUPON_AMOUNT') ?? 0;
      }
      print("fsddfddddddddddasasasasddddddd");
      print(depositReturnedAmount);
      if (isSalesmenRequired) {
        print("nvmmmmmmmmmmmmmmmf  : $totalPenalty");
        cashierSalesReportAmountList = [
          (totalSalesAmount), // index 0 totel sale amount
          // totalSalesAmount + totalVatAmount, // index 0 totel sale amount
          // (totalSalesByCashAmount + totalSalesByCardAmount) - (depositReturnedAmount.abs() + shortageAmount),  // index 1 total received amount
          (totalSalesByCashAmount +
                  totalSalesByCardAmount +
                  totalSalesByOnlineAmount +
                  couponReceivedCash) -
              depositReturnedAmount.abs(),
          totalSalesByCashAmount + couponReceivedCash, // index 2
          totalSalesByCardAmount, // index 3
          totalSalesByCorporateCustomers,
          totalCreditCustomerAmount,
          totalSalesCouponAmount, // index 5 (Penalty)
          totalPenalty, // 7
          shortageAmount,
          depositReturnedAmount,
          totalCouponBookSaleAmount,
          totalSalesByOnlineAmount,
          // excessAmount,
        ];
        cashierSalesReportCountList = [
          0, // index 0
          0, // index 1
          totalSalesByCashAmountCount, // index 2
          totalCountByCard, // index 3
          totalSalesByCorporateCustomersCount,
          totalCreditCustomerCount,
          couponLeafCount,
          // couponLeafWiseReportMap.values.toList().length,
          totalPenaltyCount, // index 5 (Penalty)
          shortageCount,
          depositReturnedCount,
          totalCouponBookSaleCount,
          totalCountByOnline,
          // excessCount,
        ];
      } else {
        print("asif 112121122222222  : $excessAmount");

        cashierSalesReportAmountList = [
          (totalSalesAmount), // index 0
          (totalSalesByCashAmount +
                  totalSalesByCardAmount +
                  totalSalesByOnlineAmount +
                  couponReceivedCash) -
              depositReturnedAmount.abs(), // index 1 total received amount
          totalSalesByCashAmount + couponReceivedCash, // index 2
          totalSalesByCardAmount, // index 3
          totalSalesByCorporateCustomers,
          totalCreditCustomerAmount, // index 4 (Corporate Customers)
          totalSalesCouponAmount, // index 5 (Penalty)
          totalPenalty, // 7
          shortageAmount,
          depositReturnedAmount,
          totalCouponBookSaleAmount,
          totalSalesByOnlineAmount,

          // excessAmount,
        ];
        cashierSalesReportCountList = [
          0, // index 0
          0, // index 1
          totalSalesByCashAmountCount, // index 2
          totalCountByCard, // index 3
          totalSalesByCorporateCustomersCount,
          totalCreditCustomerCount,
          couponLeafCount,
          // couponLeafWiseReportMap.values.toList().length,
          totalSalesCouponCount, // index 5 (Penalty)
          totalPenaltyCount, // index 5 (Penalty)
          shortageCount,
          depositReturnedCount,
          totalCouponBookSaleCount,
          totalCountByOnline,
          // excessCount,
        ];
      }

      notifyListeners();
    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      isFetchingSalesReport = false;
    }
  }

  bool isRouteReportSelected = false;

  void clearRouteBool() {
    isRouteReportSelected = false;
    notifyListeners();
  }

  void routeSelectionForExecutive() {
    if (isRouteReportSelected) {
      isRouteReportSelected = false;
    } else {
      isRouteReportSelected = true;
    }
    notifyListeners();
  }

  bool _isExpanded = false;

  bool get isExpanded => _isExpanded;

  void toggleExpand() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

  void closeExpandedtoggle() {
    _isExpanded = false;
    notifyListeners();
  }

  void makeExpandableFalse() {
    _isExpanded = false;
    todayBillsMap = {};
    cashierModeOfsaleDateFilterTime = DateTime.now();
    notifyListeners();
  }

  Map<String, dynamic> todayBillsMap = {};
  Map<String, dynamic> todayLostAdjustmentMap = {};
  bool loaderBool = false;

  bool isSalesByCashPdfLoading = false;
  bool isSalesByCashExcelLoading = false;

  List<Map<String, dynamic>> salesByCashSummaryRows = [];
  Map<String, double> salesByCashSummaryTotals = {};
  List<String> salesByCashProductHeaders = [];

  Future<void> fetchTodayBillsToGlobalMap(
      String staffID, DateTime startOfDay, DateTime endOfDay) async {
    print('$staffID staffff IDDDD');

    try {
      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

      // ✅ Convert to String
      String startOfDayStr = formatter.format(startOfDay);
      String endOfDayStr = formatter.format(endOfDay);

      loaderBool = true;
      todayBillsMap.clear();
      todayLostAdjustmentMap.clear();
      notifyListeners();

      final QuerySnapshot snapshot = await db
          .collection('BILLS')
          .where('ADDED_BY_ID', isEqualTo: staffID)
          .where('ADDED_BY_DATE',
              // isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              isGreaterThanOrEqualTo: startOfDayStr)
          // .where('ADDED_BY_DATE', isLessThan: Timestamp.fromDate(endOfDay))
          .where('ADDED_BY_DATE', isLessThan: endOfDayStr)
          .get();

      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        if (data['AGREEMENT_TYPE'] != 'CANCEL') {
          todayBillsMap[doc.id] = data;
        }
      }
      final QuerySnapshot lostAdjSnapshot = await db
          .collection('CUSTOMER_CARE_LOGS')
          .where('ADDED_BY_ID', isEqualTo: staffID)
          .where('ADDED_BY_DATE',
              // isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              isGreaterThanOrEqualTo: startOfDayStr)
          // .where('ADDED_BY_DATE', isLessThan: Timestamp.fromDate(endOfDay))
          .where('ADDED_BY_DATE', isLessThan: endOfDayStr)
          .where('CALL_TYPE', isEqualTo: 'LostAdjustment')
          .where('CALLED_STATUS', isEqualTo: 'Completed')
          .get();

      for (var doc in lostAdjSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        todayLostAdjustmentMap[doc.id] = data;
      }

      final QuerySnapshot lostAgrSnapshot = await db
          .collection('CUSTOMER_CARE_LOGS')
          .where('ADDED_BY_ID', isEqualTo: staffID)
          // .where('ADDED_BY_DATE',
          //     isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          // .where('ADDED_BY_DATE', isLessThan: Timestamp.fromDate(endOfDay))
          .where('ADDED_BY_DATE',
              // isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              isGreaterThanOrEqualTo: startOfDayStr)
          // .where('ADDED_BY_DATE', isLessThan: Timestamp.fromDate(endOfDay))
          .where('ADDED_BY_DATE', isLessThan: endOfDayStr)
          .where('CALLED_STATUS', isEqualTo: 'Completed')
          .where('CALL_TYPE', isEqualTo: 'LostAgreement')
          .get();

      // print('Found ${lostAgrSnapshot.docs.length} LostAgreement documents');

      for (var doc in lostAgrSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        todayLostAdjustmentMap[doc.id] = data;
      }

      final QuerySnapshot lostAgrServiceSnapshot = await db
          .collection('SERVICE_AGREEMENTS')
          .where('ADDED_BY_ID', isEqualTo: staffID)
          // .where('ADDED_BY_DATE',
          //     isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          // .where('ADDED_BY_DATE', isLessThan: Timestamp.fromDate(endOfDay))
          .where('ADDED_BY_DATE',
              // isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              isGreaterThanOrEqualTo: startOfDayStr)
          // .where('ADDED_BY_DATE', isLessThan: Timestamp.fromDate(endOfDay))
          .where('ADDED_BY_DATE', isLessThan: endOfDayStr)
          .where('AGREEMENT_TYPE', isEqualTo: 'LOST')
          .get();

      for (var doc in lostAgrServiceSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        todayLostAdjustmentMap[doc.id] = data;
      }
      loaderBool = false;
      notifyListeners();
      print(todayBillsMap);
    } catch (e) {
      loaderBool = false;
      notifyListeners();
      print("Error fetching today's bills: $e");
    }
  }

  Future<void> fetchTodayBillsToGlobalMapByRoute(String routeNumber,
      String regionId, DateTime startOfDay, DateTime endOfDay) async {
    print('Fetching bills for route: $routeNumber, region: $regionId');
    try {
      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

      // ✅ Convert to String
      String startOfDayStr = formatter.format(startOfDay);
      String endOfDayStr = formatter.format(endOfDay);

      loaderBool = true;
      print(loaderBool);
      print("loaderBool");
      notifyListeners();
      todayBillsMap.clear();
      todayLostAdjustmentMap.clear();

      final QuerySnapshot snapshot = await db
          .collection('BILLS')
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('REGION_ID', isEqualTo: regionId)
          .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
          // .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          // .where('ADDED_BY_DATE', isLessThan: Timestamp.fromDate(endOfDay))
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDayStr)
          .where('ADDED_BY_DATE', isLessThan: endOfDayStr)
          .get();

      // Filter out CANCEL agreements in code
      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        if (data['AGREEMENT_TYPE'] != 'CANCEL') {
          todayBillsMap[doc.id] = data;
        }
      }
      final QuerySnapshot lostAdjSnapshot = await db
          .collection('CUSTOMER_CARE_LOGS')
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('REGION_ID', isEqualTo: regionId)
          // .where('ADDED_BY_DATE',
          //     isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          // .where('ADDED_BY_DATE', isLessThan: Timestamp.fromDate(endOfDay))
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDayStr)
          .where('ADDED_BY_DATE', isLessThan: endOfDayStr)
          .where('CALL_TYPE', isEqualTo: 'LostAdjustment')
          .where('CALLED_STATUS', isEqualTo: 'Completed')
          .get();

      for (var doc in lostAdjSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        todayLostAdjustmentMap[doc.id] = data;
      }

      final QuerySnapshot lostAgrSnapshot = await db
          .collection('CUSTOMER_CARE_LOGS')
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('REGION_ID', isEqualTo: regionId)
          // .where('ADDED_BY_DATE',
          //     isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          // .where('ADDED_BY_DATE', isLessThan: Timestamp.fromDate(endOfDay))
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDayStr)
          .where('ADDED_BY_DATE', isLessThan: endOfDayStr)
          .where('CALLED_STATUS', isEqualTo: 'Completed')
          .where('CALL_TYPE', isEqualTo: 'LostAgreement')
          .get();

      // print(' Found ${lostAgrSnapshot.docs.length} LostAgreement documents');

      for (var doc in lostAgrSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        todayLostAdjustmentMap[doc.id] = data;
      }

      final QuerySnapshot lostAgrServiceSnapshot = await db
          .collection('SERVICE_AGREEMENTS')
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('REGION_ID', isEqualTo: regionId)
          // .where('ADDED_BY_DATE',
          //     isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          // .where('ADDED_BY_DATE', isLessThan: Timestamp.fromDate(endOfDay))
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDayStr)
          .where('ADDED_BY_DATE', isLessThan: endOfDayStr)
          .where('AGREEMENT_TYPE', isEqualTo: 'LOST')
          .get();

      for (var doc in lostAgrServiceSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        todayLostAdjustmentMap[doc.id] = data;
      }
      loaderBool = false;
      notifyListeners();
      // print('Loaded ${todayBillsMap.length} bills for route $routeNumber into global map.');
    } catch (e) {
      loaderBool = false;
      notifyListeners();
      print("Error fetching route bills: $e");
    }
  }

  DateTime cashierModeOfsaleDateFilterTime = DateTime.now();

  void setFilteredDate(DateTime selectedDate) {
    cashierModeOfsaleDateFilterTime = selectedDate;
    notifyListeners();
  }

  final List<CouponReportModelNew> couponLeafWiseReportList = [];

  Map<String, CouponReportModelNew> couponLeafWiseReportMap = {};
  int totalCouponQuantity = 0;
  double totalCouponPrice = 0.0;
  int totalUniqueCustomers = 0;

  Future<void> fetchCouponReportsByRoute(
    String routeNumber,
    DateTime startOfDay,
    DateTime endOfDay,
    String staffID,
  ) async {
    try {
      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

      // ✅ Convert to String
      String startOfDayStr = formatter.format(startOfDay);
      String endOfDayStr = formatter.format(endOfDay);

      final prefs = await SharedPreferences.getInstance();
      final cashierId = prefs.getString('userId') ?? "Unknown";
      couponLeafWiseReportMap.clear();

      // ✅ Reset totals
      totalCouponQuantity = 0;
      totalCouponPrice = 0.0;
      totalUniqueCustomers = 0;

      // ✅ Set to track unique customers
      Set<String> uniqueCustomerPhones = {};

      print('$routeNumber LKFROLIFJROFJR $staffID');

      QuerySnapshot snap = await FirebaseFirestore.instance
          .collection("BILLS")
          // .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where("ADDED_BY_ID", isEqualTo: staffID)
          .where("COUPON_COUNT", isGreaterThan: 0)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDayStr)
          .where("ADDED_BY_DATE", isLessThan: endOfDayStr)
          .get();

      for (var doc in snap.docs) {
        final data = doc.data() as Map<String, dynamic>;

        // ✅ Extract COUPON_DETAILS array (new multi-coupon structure)
        final List<dynamic> couponDetailsList =
            (data["COUPON_DETAILS"] as List<dynamic>?) ?? [];

        if (couponDetailsList.isEmpty) {
          print("⚠️ Skipping bill ${data["BILL_ID"]}: no COUPON_DETAILS found");
          continue;
        }

        final String customerPhone =
            (data["CUSTOMER_PHONE"]?.toString() ?? "").trim();
        final String customerName = data["CUSTOMER_NAME"] ?? "Unknown";
        // final saleDate = (data["ADDED_BY_DATE"] as Timestamp).toDate();
        final saleDate = data["ADDED_BY_DATE"] != null
            ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
            : DateTime.now();
        // ✅ Add to unique customers set
        if (customerPhone.isNotEmpty) {
          uniqueCustomerPhones.add(customerPhone);
        }

        // ✅ Iterate each coupon entry in the array
        for (var couponEntry in couponDetailsList) {
          final Map<String, dynamic> couponMap =
              couponEntry as Map<String, dynamic>;

          final String couponId =
              (couponMap["coupon_id"]?.toString() ?? "").trim();
          final String couponName =
              (couponMap["coupon_name"]?.toString() ?? "").trim();
          final int redeemedCount = (couponMap["redeemed_count"] ?? 0) as int;
          final double unitPrice = (couponMap["leaf_price"] ?? 0).toDouble();
          final double lineTotal = (couponMap["total_amount"] ?? 0).toDouble();

          if (redeemedCount == 0 || couponName.isEmpty) {
            print("⚠️ Skipping coupon entry in bill ${data["BILL_ID"]}: "
                "redeemedCount=$redeemedCount, couponName='$couponName'");
            continue;
          }

          // ✅ Create bill detail for this coupon entry
          final billDetail = BillDetail(
            customerName: customerName,
            customerPhone: customerPhone,
            quantity: redeemedCount,
            totalPrice: lineTotal,
            time: saleDate,
          );

          final String key =
              "${couponName.toUpperCase()}_${unitPrice.toStringAsFixed(2)}";

          if (couponLeafWiseReportMap.containsKey(key)) {
            final existing = couponLeafWiseReportMap[key]!;
            couponLeafWiseReportMap[key] = CouponReportModelNew(
              billId: existing.billId,
              couponId: existing.couponId,
              couponName: existing.couponName,
              unitPrice: existing.unitPrice,
              couponCount: existing.couponCount + redeemedCount,
              totalPrice: existing.totalPrice + lineTotal,
              saleDate: saleDate,
              billDetails: [...existing.billDetails, billDetail],
            );
          } else {
            couponLeafWiseReportMap[key] = CouponReportModelNew(
              billId: data["BILL_ID"] ?? "",
              couponId: couponId,
              couponName: couponName,
              unitPrice: unitPrice,
              couponCount: redeemedCount,
              totalPrice: lineTotal,
              saleDate: saleDate,
              billDetails: [billDetail],
            );
          }
        }
      }

      // ✅ Calculate totals from aggregated map
      totalCouponQuantity = couponLeafWiseReportMap.values
          .fold(0, (sum, item) => sum + item.couponCount);

      totalCouponPrice = couponLeafWiseReportMap.values
          .fold(0.0, (sum, item) => sum + item.totalPrice);

      totalUniqueCustomers = uniqueCustomerPhones.length;

      print("✅ Aggregated ${snap.docs.length} bills into "
          "${couponLeafWiseReportMap.length} unique coupon types");
      print("📊 Total Qty: $totalCouponQuantity | "
          "Total Price: ${totalCouponPrice.toStringAsFixed(2)} | "
          "Unique Customers: $totalUniqueCustomers");
      await fetchCouponReceivedData(
        staffId: staffID,
        cashierId: cashierId,
        startOfDay: startOfDay,
        endOfDay: endOfDay,
      );

      notifyListeners();
    } catch (e) {
      print("❌ FETCH COUPON REPORT ERROR: $e");
    }
  }

  Future<void> fetchCouponReportsByRoute2(
    String routeNumber,
    DateTime startOfDay,
    DateTime endOfDay,
    String staffID,
    bool? routeSelected,
  ) async {
    try {
      couponLeafWiseReportMap.clear();
      totalCouponQuantity = 0;
      totalCouponPrice = 0.0;
      totalUniqueCustomers = 0;

      Set<String> uniqueCustomerPhones = {};

      print(
          "🔍 Fetching: route=$routeNumber | staff=$staffID | routeSelected=$routeSelected");

      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
      String startStr = formatter.format(startOfDay);
      String endStr = formatter.format(endOfDay);

      QuerySnapshot snap;

      // ---------------- QUERY LOGIC ----------------
      if (routeSelected == true) {
        snap = await FirebaseFirestore.instance
            .collection("BILLS")
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("PAYMENT_TYPE", arrayContains: "COUPON")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThan: endStr)
            .get();
      } else {
        snap = await FirebaseFirestore.instance
            .collection("BILLS")
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("ADDED_BY_ID", isEqualTo: staffID)
            .where("PAYMENT_TYPE", arrayContains: "COUPON")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
            .where("ADDED_BY_DATE", isLessThan: endStr)
            .get();
      }

      // ---------------- PROCESS BILLS ----------------
      for (var doc in snap.docs) {
        final data = doc.data() as Map<String, dynamic>;

        final String customerPhone =
            (data["CUSTOMER_PHONE"]?.toString() ?? "").trim();

        final DateTime saleDate = data["ADDED_BY_DATE"] != null
            ? (data["ADDED_BY_DATE"] is Timestamp
                ? (data["ADDED_BY_DATE"] as Timestamp).toDate()
                : DateTime.tryParse(data["ADDED_BY_DATE"].toString()) ??
                    DateTime.now())
            : DateTime.now();

        if (customerPhone.isNotEmpty) {
          uniqueCustomerPhones.add(customerPhone);
        }

        final List<dynamic> couponDetailsList =
            (data["COUPON_DETAILS"] as List<dynamic>?) ?? [];

        for (var couponEntry in couponDetailsList) {
          final Map<String, dynamic> coupon =
              couponEntry as Map<String, dynamic>;

          final String couponId =
              (coupon["coupon_id"]?.toString() ?? "").trim();

          final String couponName =
              (coupon["coupon_name"]?.toString() ?? "").trim();

          final int redeemedCount = (coupon["redeemed_count"] ?? 0);

          final double unitPrice = (coupon["leaf_price"] ?? 0).toDouble();

          if (redeemedCount <= 0 || couponName.isEmpty) continue;

          final double lineTotal = redeemedCount * unitPrice;

          final billDetail = BillDetail(
            customerName: data["CUSTOMER_NAME"] ?? "Unknown",
            customerPhone: customerPhone,
            quantity: redeemedCount,
            totalPrice: lineTotal,
            time: saleDate,
          );

          final String key =
              "${couponName.toUpperCase()}_${unitPrice.toStringAsFixed(4)}";

          if (couponLeafWiseReportMap.containsKey(key)) {
            final existing = couponLeafWiseReportMap[key]!;

            couponLeafWiseReportMap[key] = CouponReportModelNew(
              billId: existing.billId,
              couponId: existing.couponId,
              couponName: existing.couponName,
              unitPrice: existing.unitPrice,
              couponCount: existing.couponCount + redeemedCount,
              totalPrice: existing.totalPrice + lineTotal,
              saleDate: saleDate,
              billDetails: [...existing.billDetails, billDetail],
            );
          } else {
            couponLeafWiseReportMap[key] = CouponReportModelNew(
              billId: data["BILL_ID"] ?? "",
              couponId: couponId,
              couponName: couponName,
              unitPrice: unitPrice,
              couponCount: redeemedCount,
              totalPrice: lineTotal,
              saleDate: saleDate,
              billDetails: [billDetail],
            );
          }
        }
      }

      // ---------------- TOTALS ----------------
      totalCouponQuantity = couponLeafWiseReportMap.values
          .fold(0, (sum, e) => sum + e.couponCount);

      totalCouponPrice = couponLeafWiseReportMap.values
          .fold(0.0, (sum, e) => sum + e.totalPrice);

      totalUniqueCustomers = uniqueCustomerPhones.length;

      print("✅ Bills: ${snap.docs.length}");
      print("📊 Quantity: $totalCouponQuantity");
      print("💰 Total: ${totalCouponPrice.toStringAsFixed(2)}");
      print("📱 Unique Customers: $totalUniqueCustomers");

      notifyListeners();
    } catch (e) {
      print("❌ FETCH COUPON REPORT ERROR: $e");
    }
  }

  Future<void> fetchCouponReportsForRoutes(
    String routeNumber,
    String regionId,
    DateTime startOfDay,
    DateTime endOfDay,
  ) async {
    try {
      couponLeafWiseReportMap.clear();
      totalCouponQuantity = 0;
      totalCouponPrice = 0.0;
      totalUniqueCustomers = 0;

      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

// ✅ Convert to String
      String startDateStr = formatter.format(startOfDay);
      String endDateStr = formatter.format(endOfDay);

      Set<String> uniqueCustomerPhones = {};

      QuerySnapshot snap = await FirebaseFirestore.instance
          .collection("BILLS")
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where("REGION_ID", isEqualTo: regionId)
          .where("COUPON_COUNT", isGreaterThan: 0)
          .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThan: endDateStr)
          .get();

      for (var doc in snap.docs) {
        final data = doc.data() as Map<String, dynamic>;

        final String customerPhone =
            (data["CUSTOMER_PHONE"]?.toString() ?? "").trim();

        final DateTime saleDate = data["ADDED_BY_DATE"] != null
            ? (data["ADDED_BY_DATE"] is Timestamp
                ? (data["ADDED_BY_DATE"] as Timestamp).toDate()
                : DateTime.tryParse(data["ADDED_BY_DATE"].toString()) ??
                    DateTime.now())
            : DateTime.now();

        if (customerPhone.isNotEmpty) {
          uniqueCustomerPhones.add(customerPhone);
        }

        // ✅ MULTI COUPON SUPPORT
        final List<dynamic> couponDetailsList =
            (data["COUPON_DETAILS"] as List<dynamic>?) ?? [];

        for (var couponEntry in couponDetailsList) {
          final Map<String, dynamic> coupon =
              couponEntry as Map<String, dynamic>;

          final String couponId =
              (coupon["coupon_id"]?.toString() ?? "").trim();

          final String couponName =
              (coupon["coupon_name"]?.toString() ?? "").trim();

          final int redeemedCount = (coupon["redeemed_count"] ?? 0);

          final double unitPrice = (coupon["leaf_price"] ?? 0).toDouble();

          if (redeemedCount <= 0 || couponName.isEmpty) continue;

          final double lineTotal = redeemedCount * unitPrice;

          final billDetail = BillDetail(
            customerName: data["CUSTOMER_NAME"] ?? "Unknown",
            customerPhone: customerPhone,
            quantity: redeemedCount,
            totalPrice: lineTotal,
            time: saleDate,
          );

          final String key =
              "${couponName.toUpperCase()}_${unitPrice.toStringAsFixed(4)}";

          if (couponLeafWiseReportMap.containsKey(key)) {
            final existing = couponLeafWiseReportMap[key]!;

            couponLeafWiseReportMap[key] = CouponReportModelNew(
              billId: existing.billId,
              couponId: existing.couponId,
              couponName: existing.couponName,
              unitPrice: existing.unitPrice,
              couponCount: existing.couponCount + redeemedCount,
              totalPrice: existing.totalPrice + lineTotal,
              saleDate: saleDate,
              billDetails: [...existing.billDetails, billDetail],
            );
          } else {
            couponLeafWiseReportMap[key] = CouponReportModelNew(
              billId: data["BILL_ID"] ?? "",
              couponId: couponId,
              couponName: couponName,
              unitPrice: unitPrice,
              couponCount: redeemedCount,
              totalPrice: lineTotal,
              saleDate: saleDate,
              billDetails: [billDetail],
            );
          }
        }
      }

      // ✅ Totals
      totalCouponQuantity = couponLeafWiseReportMap.values
          .fold(0, (sum, item) => sum + item.couponCount);

      totalCouponPrice = couponLeafWiseReportMap.values
          .fold(0.0, (sum, item) => sum + item.totalPrice);

      totalUniqueCustomers = uniqueCustomerPhones.length;

      notifyListeners();
    } catch (e) {
      print("❌ FETCH COUPON REPORT ERROR: $e");
    }
  }

  Future<void> fetchCouponReportsForRoutesForNew(
    String routeNumber,
    String regionId,
    DateTime startOfDay,
    DateTime endOfDay,
    bool? routeSelected,
  ) async {
    final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

    // ✅ Convert to String
    String startOfDayStr = formatter.format(startOfDay);
    String endOfDayStr = formatter.format(endOfDay);
    try {
      couponLeafWiseReportMap.clear();
      totalCouponQuantity = 0;
      totalCouponPrice = 0.0;
      totalUniqueCustomers = 0;
      Set<String> uniqueCustomerPhones = {};

      QuerySnapshot snap = await FirebaseFirestore.instance
          .collection("BILLS")
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where("REGION_ID", isEqualTo: regionId)
          .where("COUPON_COUNT", isGreaterThan: 0)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDayStr)
          .where("ADDED_BY_DATE", isLessThan: endOfDayStr)
          .get();

      for (var doc in snap.docs) {
        // print(doc.id + ' KRRJKFRFR ' + staffID);
        final data = doc.data() as Map<String, dynamic>;

        // ✅ Extract coupon data directly from document (matching second function)
        final String couponId = (data["COUPON_ID"]?.toString() ?? "").trim();
        final String couponName =
            (data["COUPON_NAME"]?.toString() ?? "").trim();
        final int couponCount = (data["COUPON_COUNT"] ?? 0);
        final double unitPrice = (data["COUPON_LEAF_PRICE"] ?? 0).toDouble();
        final String customerPhone =
            (data["CUSTOMER_PHONE"]?.toString() ?? "").trim();

        if (couponCount == 0 || couponName.isEmpty) {
          print(
              "⚠️ Skipping bill ${data["BILL_ID"]}: couponCount=$couponCount, couponName='$couponName'");
          continue;
        }

        final double lineTotal = couponCount * unitPrice;
        final saleDate = (data["ADDED_BY_DATE"] as Timestamp).toDate();

        // ✅ Add to unique customers set
        if (customerPhone.isNotEmpty) {
          uniqueCustomerPhones.add(customerPhone);
        }

        // ✅ Create bill detail
        final billDetail = BillDetail(
          customerName: data["CUSTOMER_NAME"] ?? "Unknown",
          customerPhone: customerPhone,
          quantity: couponCount,
          totalPrice: lineTotal,
          time: saleDate,
        );

        final String key =
            "${couponName.toUpperCase()}_${unitPrice.toStringAsFixed(2)}";

        print('$key JJFKRJFKRFJR ');

        if (couponLeafWiseReportMap.containsKey(key)) {
          final existing = couponLeafWiseReportMap[key]!;
          couponLeafWiseReportMap[key] = CouponReportModelNew(
            billId: existing.billId,
            couponId: existing.couponId,
            couponName: existing.couponName,
            unitPrice: existing.unitPrice,
            couponCount: existing.couponCount + couponCount,
            totalPrice: existing.totalPrice + lineTotal,
            saleDate: saleDate,
            billDetails: [...existing.billDetails, billDetail],
          );
        } else {
          couponLeafWiseReportMap[key] = CouponReportModelNew(
            billId: data["BILL_ID"] ?? "",
            couponId: couponId,
            couponName: couponName,
            unitPrice: unitPrice,
            couponCount: couponCount,
            totalPrice: lineTotal,
            saleDate: saleDate,
            billDetails: [billDetail],
          );
        }
      }

      // ✅ Calculate totals from aggregated data
      totalCouponQuantity = couponLeafWiseReportMap.values
          .fold(0, (sum, item) => sum + item.couponCount);

      totalCouponPrice = couponLeafWiseReportMap.values
          .fold(0.0, (sum, item) => sum + item.totalPrice);

      totalUniqueCustomers = uniqueCustomerPhones.length;

      print(
          "✅ Aggregated ${snap.docs.length} bills into ${couponLeafWiseReportMap.length} unique coupons");
      print(
          "📊 Total Qty: $totalCouponQuantity | Total Price: ${totalCouponPrice.toStringAsFixed(2)} | Unique Customers: $totalUniqueCustomers");

      notifyListeners();
    } catch (e) {
      print("❌ FETCH COUPON REPORT ERROR: $e");
    }
  }

  int? expandedCouponIndex; // ✅ Add this

  // ✅ Add this method
  void toggleCouponExpansion(int index) {
    expandedCouponIndex = expandedCouponIndex == index ? null : index;
    notifyListeners();
  }

  // Future<void> fetchCouponReportsByRouteHeadCashier(
  //     DateTime startOfDay, DateTime endOfDay, String regionID, String from,
  //     {String? staffId}) async {
  //   try {
  //     final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
  //
  //     // ✅ Convert to String
  //     String startOfDayStr = formatter.format(startOfDay);
  //     String endOfDayStr = formatter.format(endOfDay);
  //
  //     print("fome$from");
  //     print("regionId............$regionID");
  //     couponLeafWiseReportMap.clear();
  //
  //     // ✅ Reset totals
  //     totalCouponQuantity = 0;
  //     totalCouponPrice = 0.0;
  //     totalUniqueCustomers = 0;
  //
  //     // ✅ Set to track unique customers
  //     Set<String> uniqueCustomerPhones = {};
  //     QuerySnapshot snap;
  //     if (from == 'CASHIER') {
  //       Query q = FirebaseFirestore.instance
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionID)
  //           .where("COUPON_COUNT", isGreaterThan: 0)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDayStr)
  //           .where("ADDED_BY_DATE", isLessThan: endOfDayStr);
  //       if (staffId != null && staffId.isNotEmpty) {
  //         q = q.where("ADDED_BY_ID", isEqualTo: staffId);
  //       }
  //       snap = await q.get();
  //     } else if (from == 'sale') {
  //       Query q = FirebaseFirestore.instance
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionID)
  //           .where("COUPON_COUNT", isGreaterThan: 0)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDayStr)
  //           .where("ADDED_BY_DATE", isLessThan: endOfDayStr);
  //       if (staffId != null && staffId.isNotEmpty) {
  //         q = q.where("ADDED_BY_ID", isEqualTo: staffId);
  //       }
  //       snap = await q.get();
  //     } else if (from == 'bmcash') {
  //       Query q = FirebaseFirestore.instance
  //           .collection("BILLS")
  //           .where("SETTLED_BY", isEqualTo: regionID)
  //           .where("COUPON_COUNT", isGreaterThan: 0)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDayStr)
  //           .where("ADDED_BY_DATE", isLessThan: endOfDayStr);
  //       if (staffId != null && staffId.isNotEmpty) {
  //         q = q.where("ADDED_BY_ID", isEqualTo: staffId);
  //       }
  //       snap = await q.get();
  //     } else {
  //       Query q = FirebaseFirestore.instance
  //           .collection("BILLS")
  //           .where("COUPON_COUNT", isGreaterThan: 0)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDayStr)
  //           .where("ADDED_BY_DATE", isLessThan: endOfDayStr);
  //       if (staffId != null && staffId.isNotEmpty) {
  //         q = q.where("ADDED_BY_ID", isEqualTo: staffId);
  //       }
  //       snap = await q.get();
  //     }
  //
  //     for (var doc in snap.docs) {
  //       final data = doc.data() as Map<String, dynamic>;
  //
  //       final String customerPhone =
  //           (data["CUSTOMER_PHONE"]?.toString() ?? "").trim();
  //
  //       final DateTime saleDate = data["ADDED_BY_DATE"] != null
  //           ? (data["ADDED_BY_DATE"] is Timestamp
  //               ? (data["ADDED_BY_DATE"] as Timestamp).toDate()
  //               : DateTime.tryParse(data["ADDED_BY_DATE"].toString()) ??
  //                   DateTime.now())
  //           : DateTime.now();
  //
  //       if (customerPhone.isNotEmpty) {
  //         uniqueCustomerPhones.add(customerPhone);
  //       }
  //
  //       // ✅ MULTI COUPON SUPPORT
  //       final List<dynamic> couponDetailsList =
  //           (data["COUPON_DETAILS"] as List<dynamic>?) ?? [];
  //
  //       for (var couponEntry in couponDetailsList) {
  //         final Map<String, dynamic> coupon =
  //             couponEntry as Map<String, dynamic>;
  //
  //         final String couponId =
  //             (coupon["coupon_id"]?.toString() ?? "").trim();
  //
  //         final String couponName =
  //             (coupon["coupon_name"]?.toString() ?? "").trim();
  //
  //         final int redeemedCount = (coupon["redeemed_count"] ?? 0);
  //
  //         final double unitPrice = (coupon["leaf_price"] ?? 0).toDouble();
  //
  //         if (redeemedCount <= 0 || couponName.isEmpty) continue;
  //
  //         final double lineTotal = redeemedCount * unitPrice;
  //
  //         final billDetail = BillDetail(
  //           customerName: data["CUSTOMER_NAME"] ?? "Unknown",
  //           customerPhone: customerPhone,
  //           quantity: redeemedCount,
  //           totalPrice: lineTotal,
  //           time: saleDate,
  //         );
  //
  //         final String key =
  //             "${couponName.toUpperCase()}_${unitPrice.toStringAsFixed(4)}";
  //
  //         if (couponLeafWiseReportMap.containsKey(key)) {
  //           final existing = couponLeafWiseReportMap[key]!;
  //
  //           couponLeafWiseReportMap[key] = CouponReportModelNew(
  //             billId: existing.billId,
  //             couponId: existing.couponId,
  //             couponName: existing.couponName,
  //             unitPrice: existing.unitPrice,
  //             couponCount: existing.couponCount + redeemedCount,
  //             totalPrice: existing.totalPrice + lineTotal,
  //             saleDate: saleDate,
  //             billDetails: [...existing.billDetails, billDetail],
  //           );
  //         } else {
  //           couponLeafWiseReportMap[key] = CouponReportModelNew(
  //             billId: data["BILL_ID"] ?? "",
  //             couponId: couponId,
  //             couponName: couponName,
  //             unitPrice: unitPrice,
  //             couponCount: redeemedCount,
  //             totalPrice: lineTotal,
  //             saleDate: saleDate,
  //             billDetails: [billDetail],
  //           );
  //         }
  //       }
  //     }
  //
  //     // ✅ Totals
  //     totalCouponQuantity = couponLeafWiseReportMap.values
  //         .fold(0, (sum, item) => sum + item.couponCount);
  //
  //     totalCouponPrice = couponLeafWiseReportMap.values
  //         .fold(0.0, (sum, item) => sum + item.totalPrice);
  //
  //     totalUniqueCustomers = uniqueCustomerPhones.length;
  //
  //     notifyListeners();
  //   } catch (e) {
  //     print("❌ FETCH COUPON REPORT ERROR: $e");
  //   }
  // }

  /// backend function
  // Future<void> fetchCouponReportsByRouteHeadCashier(
  //     DateTime startOfDay, DateTime endOfDay, String regionID, String from,
  //     {String? staffId}) async {
  //   final session = FirestoreLogger.I.startSession(
  //     functionName: 'fetchCouponReportsByRouteHeadCashier',
  //   );
  //   print("🔥 [FM Telemetry] fetchCouponReportsByRouteHeadCashier started (from=$from, regionID=$regionID)");
  //   try {
  //     couponLeafWiseReportMap.clear();
  //     totalCouponQuantity = 0;
  //     totalCouponPrice = 0.0;
  //     totalUniqueCustomers = 0;
  //     notifyListeners();
  //
  //     final startDateStr = "${startOfDay.year}-${startOfDay.month.toString().padLeft(2,'0')}-${startOfDay.day.toString().padLeft(2,'0')}";
  //     final endDateStr   = "${endOfDay.year}-${endOfDay.month.toString().padLeft(2,'0')}-${endOfDay.day.toString().padLeft(2,'0')}";
  //
  //     String url = "$backendUrl/api/finance-manager/coupon-reports"
  //         "?startDate=$startDateStr&endDate=$endDateStr&from=$from&regionID=$regionID";
  //     if (staffId != null && staffId.isNotEmpty) {
  //       url += "&staffId=$staffId";
  //     }
  //
  //     print("Fetching coupon reports from Node API: $url");
  //     final response = await http.get(Uri.parse(url));
  //
  //     if (response.statusCode == 200) {
  //       final json = jsonDecode(response.body);
  //       if (json['success'] == true) {
  //         final Map<String, dynamic> mapData = json['data']['couponLeafWiseReportMap'] ?? {};
  //         // Re-hydrate your couponLeafWiseReportMap from mapData here
  //         totalCouponQuantity  = json['data']['totalCouponQuantity']  ?? 0;
  //         totalCouponPrice     = (json['data']['totalCouponPrice']    ?? 0.0).toDouble();
  //         totalUniqueCustomers = json['data']['totalUniqueCustomers'] ?? 0;
  //         print("✅ [FM Telemetry] fetchCouponReportsByRouteHeadCashier completed: qty=$totalCouponQuantity, price=$totalCouponPrice");
  //       } else {
  //         throw Exception(json['message'] ?? 'Failed to load coupon report');
  //       }
  //     } else {
  //       throw Exception('Server returned status code: ${response.statusCode}');
  //     }
  //
  //     notifyListeners();
  //   } catch (e, st) {
  //     session.trackError(e.toString(), st);
  //     print("❌ [FM Telemetry] FETCH COUPON REPORT ERROR: $e");
  //   } finally {
  //     session.end();
  //   }
  // }
  Future<void> fetchCouponReportsByRouteHeadCashier(
      DateTime startOfDay, DateTime endOfDay, String regionID, String from,
      {String? staffId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCouponReportsByRouteHeadCashier',
    );
    print(
        "🔥 [FM Telemetry] fetchCouponReportsByRouteHeadCashier started (from=$from, regionID=$regionID)");
    try {
      couponLeafWiseReportMap.clear();
      totalCouponQuantity = 0;
      totalCouponPrice = 0.0;
      totalUniqueCustomers = 0;
      notifyListeners();

      final startDateStr =
          "${startOfDay.year}-${startOfDay.month.toString().padLeft(2, '0')}-${startOfDay.day.toString().padLeft(2, '0')}";
      final endDateStr =
          "${endOfDay.year}-${endOfDay.month.toString().padLeft(2, '0')}-${endOfDay.day.toString().padLeft(2, '0')}";

      String url = "$backendUrl/api/finance-manager/coupon-reports-bigquery"
          "?startDate=$startDateStr&endDate=$endDateStr&from=$from&regionID=$regionID";

      if (staffId != null && staffId.isNotEmpty) {
        url += "&staffId=$staffId";
      }

      print("Fetching coupon reports from Node API: $url");
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        if (json['success'] == true) {
          final Map<String, dynamic> mapData =
              json['data']['couponLeafWiseReportMap'] ?? {};

          mapData.forEach((key, value) {
            final List<dynamic> billDetailsJson = value['billDetails'] ?? [];
            final List<BillDetail> details = billDetailsJson.map((d) {
              return BillDetail(
                customerName: d['customerName'] ?? '',
                customerPhone: d['customerPhone'] ?? '',
                quantity: d['quantity'] ?? 0,
                totalPrice: (d['totalPrice'] ?? 0.0).toDouble(),
                time: d['time'] != null
                    ? DateTime.parse(d['time'])
                    : DateTime.now(),
              );
            }).toList();

            couponLeafWiseReportMap[key] = CouponReportModelNew(
              billId: value['billId'] ?? '',
              couponId: value['couponId'] ?? '',
              couponName: value['couponName'] ?? '',
              unitPrice: (value['unitPrice'] ?? 0.0).toDouble(),
              couponCount: value['couponCount'] ?? 0,
              totalPrice: (value['totalPrice'] ?? 0.0).toDouble(),
              saleDate: value['saleDate'] != null
                  ? DateTime.parse(value['saleDate'])
                  : DateTime.now(),
              billDetails: details,
            );
          });

          totalCouponQuantity = json['data']['totalCouponQuantity'] ?? 0;
          totalCouponPrice =
              (json['data']['totalCouponPrice'] ?? 0.0).toDouble();
          totalUniqueCustomers = json['data']['totalUniqueCustomers'] ?? 0;
          print(
              "✅ [FM Telemetry] fetchCouponReportsByRouteHeadCashier completed: qty=$totalCouponQuantity, price=$totalCouponPrice");
        } else {
          throw Exception(json['message'] ?? 'Failed to load coupon report');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }

      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [FM Telemetry] FETCH COUPON REPORT ERROR: $e");
    } finally {
      session.end();
    }
  }

  // Future<void> fetchCouponReportsByRouteCashier(
  //     DateTime startOfDay,
  //     DateTime endOfDay,
  //     String regionID,
  //     String routeNumber,
  //     String from) async {
  //   try {
  //     print("fome$from");
  //     print("regionId............$regionID");
  //
  //     couponLeafWiseReportMap.clear();
  //
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     String? cashierId = prefs.getString("userId");
  //
  //     totalCouponQuantity = 0;
  //     totalCouponPrice = 0.0;
  //     totalUniqueCustomers = 0;
  //
  //     Set<String> uniqueCustomerPhones = {};
  //
  //     final startOfDayStr =
  //         "${startOfDay.year}-${startOfDay.month.toString().padLeft(2, '0')}-${startOfDay.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //     final endOfDayStr =
  //         "${endOfDay.year}-${endOfDay.month.toString().padLeft(2, '0')}-${endOfDay.day.toString().padLeft(2, '0')} 23:59:59";
  //
  //     var snapQuery;
  //
  //     if (from == 'CASHIER') {
  //       snapQuery = FirebaseFirestore.instance
  //           .collection("BILLS")
  //           .where("SETTLED_BY", isEqualTo: cashierId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDayStr)
  //           .where("ADDED_BY_DATE", isLessThan: endOfDayStr);
  //     } else if (from == 'sale') {
  //       snapQuery = FirebaseFirestore.instance
  //           .collection("BILLS")
  //           .where("SETTLED_BY", isEqualTo: cashierId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDayStr)
  //           .where("ADDED_BY_DATE", isLessThan: endOfDayStr);
  //     } else if (from == 'bmcash') {
  //       snapQuery = FirebaseFirestore.instance
  //           .collection("BILLS")
  //           .where("SETTLED_BY", isEqualTo: cashierId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDayStr)
  //           .where("ADDED_BY_DATE", isLessThan: endOfDayStr);
  //     } else {
  //       snapQuery = FirebaseFirestore.instance
  //           .collection("BILLS")
  //           .where("SETTLED_BY", isEqualTo: cashierId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDayStr)
  //           .where("ADDED_BY_DATE", isLessThan: endOfDayStr);
  //     }
  //
  //     if (routeNumber != null && routeNumber.toString().isNotEmpty) {
  //       snapQuery = snapQuery.where("ROUTE_NUMBER", isEqualTo: routeNumber);
  //     }
  //
  //     final snap = await snapQuery.get();
  //
  //     for (var doc in snap.docs) {
  //       final data = doc.data() as Map<String, dynamic>;
  //
  //       final String customerPhone =
  //           (data["CUSTOMER_PHONE"]?.toString() ?? "").trim();
  //
  //       final DateTime saleDate = data["ADDED_BY_DATE"] != null
  //           ? (data["ADDED_BY_DATE"] is Timestamp
  //               ? (data["ADDED_BY_DATE"] as Timestamp).toDate()
  //               : DateTime.tryParse(data["ADDED_BY_DATE"].toString()) ??
  //                   DateTime.now())
  //           : DateTime.now();
  //
  //       if (customerPhone.isNotEmpty) {
  //         uniqueCustomerPhones.add(customerPhone);
  //       }
  //
  //       // ✅ MULTI COUPON SUPPORT
  //       final List<dynamic> couponDetailsList =
  //           (data["COUPON_DETAILS"] as List<dynamic>?) ?? [];
  //
  //       for (var couponEntry in couponDetailsList) {
  //         final Map<String, dynamic> coupon =
  //             couponEntry as Map<String, dynamic>;
  //
  //         final String couponId =
  //             (coupon["coupon_id"]?.toString() ?? "").trim();
  //
  //         final String couponName =
  //             (coupon["coupon_name"]?.toString() ?? "").trim();
  //
  //         final int redeemedCount = (coupon["redeemed_count"] ?? 0);
  //
  //         final double unitPrice = (coupon["leaf_price"] ?? 0).toDouble();
  //
  //         if (redeemedCount <= 0 || couponName.isEmpty) continue;
  //
  //         final double lineTotal = redeemedCount * unitPrice;
  //
  //         final billDetail = BillDetail(
  //           customerName: data["CUSTOMER_NAME"] ?? "Unknown",
  //           customerPhone: customerPhone,
  //           quantity: redeemedCount,
  //           totalPrice: lineTotal,
  //           time: saleDate,
  //         );
  //
  //         final String key =
  //             "${couponName.toUpperCase()}_${unitPrice.toStringAsFixed(4)}";
  //
  //         if (couponLeafWiseReportMap.containsKey(key)) {
  //           final existing = couponLeafWiseReportMap[key]!;
  //
  //           couponLeafWiseReportMap[key] = CouponReportModelNew(
  //             billId: existing.billId,
  //             couponId: existing.couponId,
  //             couponName: existing.couponName,
  //             unitPrice: existing.unitPrice,
  //             couponCount: existing.couponCount + redeemedCount,
  //             totalPrice: existing.totalPrice + lineTotal,
  //             saleDate: saleDate,
  //             billDetails: [...existing.billDetails, billDetail],
  //           );
  //         } else {
  //           couponLeafWiseReportMap[key] = CouponReportModelNew(
  //             billId: data["BILL_ID"] ?? "",
  //             couponId: couponId,
  //             couponName: couponName,
  //             unitPrice: unitPrice,
  //             couponCount: redeemedCount,
  //             totalPrice: lineTotal,
  //             saleDate: saleDate,
  //             billDetails: [billDetail],
  //           );
  //         }
  //       }
  //     }
  //
  //     // ✅ Totals
  //     totalCouponQuantity = couponLeafWiseReportMap.values
  //         .fold(0, (sum, item) => sum + item.couponCount);
  //
  //     totalCouponPrice = couponLeafWiseReportMap.values
  //         .fold(0.0, (sum, item) => sum + item.totalPrice);
  //
  //     totalUniqueCustomers = uniqueCustomerPhones.length;
  //
  //     notifyListeners();
  //   } catch (e) {
  //     print("❌ FETCH COUPON REPORT ERROR: $e");
  //   }
  // }
  /// backend fucntion
  Future<void> fetchCouponReportsByRouteCashier(
      DateTime startOfDay,
      DateTime endOfDay,
      String regionID,
      String routeNumber,
      String from) async {
    try {
      print("from: $from");
      print("regionId............$regionID");

      couponLeafWiseReportMap.clear();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? cashierId = prefs.getString("userId");

      if (cashierId == null) {
        print("Error: Cashier ID not found in SharedPreferences");
        return;
      }

      totalCouponQuantity = 0;
      totalCouponPrice = 0.0;
      totalUniqueCustomers = 0;

      // Format dates to ISO strings for API request
      String startStr = startOfDay.toIso8601String();
      String endStr = endOfDay.toIso8601String();

      final uri =
          Uri.parse("$backendUrl/api/coupon-reports-by-route-cashier").replace(
        queryParameters: {
          "regionID": regionID,
          "routeNumber": routeNumber,
          "from": from,
          "startDate": startStr,
          "endDate": endStr,
          "cashierId": cashierId,
        },
      );

      print("Requesting coupon reports API: $uri");
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        if (decoded != null && decoded['success'] == true) {
          final Map<String, dynamic> dataMap = decoded['data'] ?? {};

          totalCouponQuantity = dataMap['totalCouponQuantity'] ?? 0;
          totalCouponPrice = (dataMap['totalCouponPrice'] ?? 0.0).toDouble();
          totalUniqueCustomers = dataMap['totalUniqueCustomers'] ?? 0;

          final Map<String, dynamic> rawReportMap =
              dataMap['couponLeafWiseReportMap'] ?? {};
          Map<String, CouponReportModelNew> parsedMap = {};

          rawReportMap.forEach((key, rawValue) {
            if (rawValue is Map) {
              final Map<String, dynamic> valMap =
                  Map<String, dynamic>.from(rawValue);

              // Parse billDetails list
              final List<dynamic> rawDetails = valMap['billDetails'] ?? [];
              List<BillDetail> detailsList = [];
              for (var rawDetail in rawDetails) {
                if (rawDetail is Map) {
                  final Map<String, dynamic> detailMap =
                      Map<String, dynamic>.from(rawDetail);

                  DateTime timeVal = DateTime.now();
                  if (detailMap['time'] != null) {
                    try {
                      timeVal = DateTime.parse(detailMap['time'].toString());
                    } catch (e) {
                      print(
                          "Error parsing billDetail time: ${detailMap['time']}, error: $e");
                    }
                  }

                  detailsList.add(BillDetail(
                    customerName: detailMap['customerName'] ?? 'Unknown',
                    customerPhone: detailMap['customerPhone'] ?? '',
                    quantity: detailMap['quantity'] ?? 0,
                    totalPrice: (detailMap['totalPrice'] ?? 0.0).toDouble(),
                    time: timeVal,
                  ));
                }
              }

              DateTime saleDateVal = DateTime.now();
              if (valMap['saleDate'] != null) {
                try {
                  saleDateVal = DateTime.parse(valMap['saleDate'].toString());
                } catch (e) {
                  print(
                      "Error parsing saleDate: ${valMap['saleDate']}, error: $e");
                }
              }

              parsedMap[key] = CouponReportModelNew(
                billId: valMap['billId'] ?? '',
                couponId: valMap['couponId'] ?? '',
                couponName: valMap['couponName'] ?? '',
                unitPrice: (valMap['unitPrice'] ?? 0.0).toDouble(),
                couponCount: valMap['couponCount'] ?? 0,
                totalPrice: (valMap['totalPrice'] ?? 0.0).toDouble(),
                saleDate: saleDateVal,
                billDetails: detailsList,
              );
            }
          });

          couponLeafWiseReportMap = parsedMap;
        } else {
          print("API returned success: false or empty response");
        }
      } else {
        print("API Error: Received status code ${response.statusCode}");
      }

      notifyListeners();
    } catch (e, st) {
      print("❌ FETCH COUPON REPORT ERROR: $e");
      print("Stacktrace: $st");
    }
  }

  String showFilterDate = 'Select Date';
  var outputDateFormat = DateFormat('dd-MM-yyyy');
  void setFilterDate(DateTime date) {
    showFilterDate = outputDateFormat.format(date);
  }

  void resetDateFiltertext() {
    showFilterDate = 'Select Date';
    notifyListeners();
  }

  /// for home passing route...........

  String selectedRouteNumber = '';
  void setSelectedRoute(String route) {
    selectedRouteNumber = route;
    notifyListeners();
  }

  /// for cards ......

  double settlementReceivableAmount = 0.0;
  double settlementCashReceived = 0.0;
  double settlementCredit = 0.0;
  double settlementExcessAmount = 0.0;
  bool isSettlementDataLoaded = false;

  Future<void> fetchSettlementDetails(String staffId, DateTime date,
      {bool isRoute = false, String? regionId, String? routeNumber}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSettlementDetails',
      customTag: isRoute ? 'Route' : 'Staff',
    );
    try {
      session.trackQuery('CASHIER_SETTLEMENT', 'staffId: $staffId');
      DateTime startOfDay = DateTime(date.year, date.month, date.day);
      DateTime endOfDay =
          DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
      String startOfDayStr = formatter.format(startOfDay);
      String endOfDayStr = formatter.format(endOfDay);
      Query query = FirebaseFirestore.instance
          .collection('CASHIER_SETTLEMENT')
          .where('CREATED_AT', isGreaterThanOrEqualTo: startOfDayStr)
          .where('CREATED_AT', isLessThanOrEqualTo: endOfDayStr)
          .where('STATUS', isEqualTo: 'Closed');

      if (isRoute && regionId != null && routeNumber != null) {
        query = query
            .where('REGION_ID', isEqualTo: regionId)
            .where('STAFF_JOB_ROLE', whereIn: ["Salesman", "Driver"]).where(
                'ROUTE_NUMBER',
                arrayContains: routeNumber);
      } else {
        query = query.where('STAFF_ID', isEqualTo: staffId);
      }

      QuerySnapshot snapshot = await query.get();

      if (snapshot.docs.isNotEmpty) {
        settlementReceivableAmount = 0.0;
        settlementCashReceived = 0.0;
        settlementCredit = 0.0;
        settlementExcessAmount = 0.0;

        for (var doc in snapshot.docs) {
          var data = doc.data() as Map<String, dynamic>;
          settlementReceivableAmount +=
              (data['RECEIVABLE_AMOUNT']?.toDouble() ?? 0.0);
          settlementCashReceived += (data['CASH_RECEIVED']?.toDouble() ?? 0.0);
          settlementCredit += (data['PENDING_AMOUNT']?.toDouble() ?? 0.0) -
              (data['SHORTAGE_TAKEN_FROM_EXCESS']?.toDouble() ?? 0.0);
          settlementExcessAmount += (data['EXCESS_AMOUNT']?.toDouble() ?? 0.0);
        }

        isSettlementDataLoaded = true;
      } else {
        isSettlementDataLoaded = false;
        settlementReceivableAmount = 0.0;
        settlementCashReceived = 0.0;
        settlementCredit = 0.0;
        settlementExcessAmount = 0.0;
      }
      notifyListeners();
    } catch (e, stackTrace) {
      session.trackError(e.toString(), stackTrace);
      print('Error fetching settlement details: $e');
      isSettlementDataLoaded = false;
      settlementReceivableAmount = 0.0;
      settlementCashReceived = 0.0;
      settlementCredit = 0.0;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  /// for region..........

  Future<void> fetchSettlementDetailsForRegion(
    String cashier,
    DateTime startDate,
    DateTime endDate, {
    String? selectedRoute,
    String? selectedStaffId,
  }) async {
    try {
      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
      String startStr = formatter.format(
          DateTime(startDate.year, startDate.month, startDate.day, 0, 0, 0));
      String endStr = formatter.format(
          DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59));
      print("fetchSettlementDetailsForRegion QUERY:");
      print("   cashieridddddddddddddddddd: $cashier");
      print("   DATE: $startDate → $endDate"); // ✅
      print("   selectedRoute: $selectedRoute");
      print("   selectedStaffId: $selectedStaffId");

      Query query = FirebaseFirestore.instance
          .collection('CASHIER_SETTLEMENT')
          .where('CASHIER_ID', isEqualTo: cashier)
          .where('CREATED_AT', isGreaterThanOrEqualTo: startStr) // ✅
          .where('CREATED_AT', isLessThanOrEqualTo: endStr) // ✅
          .where('STATUS', isEqualTo: 'Closed');

      if (selectedRoute != null && selectedRoute.isNotEmpty) {
        query = query.where('ROUTE_NUMBER', arrayContains: selectedRoute);
      }

      if (selectedStaffId != null && selectedStaffId.isNotEmpty) {
        query = query.where('STAFF_ID', isEqualTo: selectedStaffId);
      }

      QuerySnapshot snapshot = await query.get();
      print("DOCS FOUND: ${snapshot.docs.length}");

      if (snapshot.docs.isNotEmpty) {
        settlementReceivableAmount = 0.0;
        settlementCashReceived = 0.0;
        settlementCredit = 0.0;
        settlementExcessAmount = 0.0;

        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          settlementReceivableAmount +=
              data['RECEIVABLE_AMOUNT']?.toDouble() ?? 0.0;
          settlementCashReceived += data['CASH_RECEIVED']?.toDouble() ?? 0.0;
          settlementCredit += (data['PENDING_AMOUNT']?.toDouble() ?? 0.0) -
              (data['SHORTAGE_TAKEN_FROM_EXCESS']?.toDouble() ?? 0.0);
          settlementExcessAmount += data['EXCESS_AMOUNT']?.toDouble() ?? 0.0;
        }
        isSettlementDataLoaded = true;
      } else {
        print("❌ NO DOCS FOUND");
        isSettlementDataLoaded = false;
        settlementReceivableAmount = 0.0;
        settlementCashReceived = 0.0;
        settlementCredit = 0.0;
        settlementExcessAmount = 0.0;
      }
      notifyListeners();
    } catch (e) {
      print('Error: $e');
      isSettlementDataLoaded = false;
      notifyListeners();
    }
  }

  /// for credit sheet............

  List<CreditSheetModel> _creditSheetList = [];
  bool _isLoadingCreditSheet = false;

  List<CreditSheetModel> get creditSheetList => _creditSheetList;
  bool get isLoadingCreditSheet => _isLoadingCreditSheet;

  Future<void> fetchCreditSheetData(
    String regionId,
    DateTime? fromDate,
    DateTime? toDate,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCreditSheetData',
    );
    _isLoadingCreditSheet = true;
    notifyListeners();

    try {
      session.trackQuery('STAFF_DETAILS', 'regionId: $regionId');
      final List<CreditSheetModel> tempList = [];

      final staffSnapshot = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .where('STAFF_JOB_ROLE',
              whereIn: ["Sales Executive", "Driver", "Salesman"]).get();

      if (staffSnapshot.docs.isEmpty) {
        _creditSheetList = [];
        _isLoadingCreditSheet = false;
        notifyListeners();
        return;
      }

      final List<String> staffIds =
          staffSnapshot.docs.map((doc) => doc.id).toList();

      final Map<String, double> pendingAmountMap = {};

      for (int i = 0; i < staffIds.length; i += 10) {
        final chunk = staffIds.skip(i).take(10).toList();

        Query settlementQuery = FirebaseFirestore.instance
            .collection('CASHIER_SETTLEMENT')
            .where('STAFF_ID', whereIn: chunk);

        if (fromDate != null && toDate != null) {
          DateTime firstDate =
              DateTime(fromDate.year, fromDate.month, fromDate.day, 0, 0, 0);
          DateTime endDate =
              DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);

          settlementQuery = settlementQuery
              .where("ADDED_BY_DATE",
                  isGreaterThanOrEqualTo: Timestamp.fromDate(firstDate))
              .where("ADDED_BY_DATE",
                  isLessThanOrEqualTo: Timestamp.fromDate(endDate));
        }

        final settlementSnapshot = await settlementQuery.get();

        // print('Found ${settlementSnapshot.docs.length} settlements for chunk $i');

        for (var doc in settlementSnapshot.docs) {
          final staffId = doc['STAFF_ID'] as String?;
          final pending = (doc['PENDING_AMOUNT'] as num?)?.toDouble() ?? 0.0;
          final addedDate = doc['ADDED_BY_DATE'];

          // print('Settlement - Staff: $staffId, Pending: $pending, Date: $addedDate');

          if (staffId != null) {
            pendingAmountMap[staffId] =
                (pendingAmountMap[staffId] ?? 0.0) + pending;
          }
        }
      }

      for (var staffDoc in staffSnapshot.docs) {
        final staffId = staffDoc.id;
        final pendingAmount = pendingAmountMap[staffId] ?? 0.0;

        tempList.add(
          CreditSheetModel.fromMap(
            staffDoc.data(),
            staffId,
            pendingAmount,
          ),
        );
      }

      // print('Total staff in list: ${tempList.length}');
      // print('Staff with pending amounts: ${pendingAmountMap.length}');

      _creditSheetList = tempList;
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print('Error fetching credit sheet: $e');
      _creditSheetList = [];
    } finally {
      session.end();
      _isLoadingCreditSheet = false;
      notifyListeners();
    }
  }

  double getTotalCreditAmount() {
    return _creditSheetList.fold(0.0, (sum, item) => sum + item.amount);
  }

  void clearCreditSheetData() {
    _creditSheetList = [];
    notifyListeners();
  }

  /// Coup0ons all funtion................

  List<TransferModel> cashierCouponPendingList = [];
  List<TransferModel> cashierCouponApprovedList = [];
  List<TransferModel> cashierCouponRejectedList = [];

  bool isLoadingCouponPending = false;
  bool isLoadingCouponApproved = false;
  bool isLoadingCouponRejected = false;

  String selectedCouponTab = "Pending";

  void setSelectedCouponTab(String tab) {
    selectedCouponTab = tab;
    notifyListeners();
  }

  /// fetch section.........
  String formatTime(dynamic timestamp) {
    if (timestamp is Timestamp) {
      DateTime date = timestamp.toDate();
      return DateFormat('hh:mm a').format(date);
    }
    return 'No Time';
  }

  String formatDate(dynamic timestamp) {
    if (timestamp is Timestamp) {
      DateTime date = timestamp.toDate();
      return DateFormat('dd/MM/yy').format(date);
    }
    return 'No Date';
  }

  String formatTimeStr(dynamic timestamp) {
    DateTime? date;

    if (timestamp is Timestamp) {
      date = timestamp.toDate();
    } else if (timestamp is String && timestamp.isNotEmpty) {
      date = DateTime.tryParse(timestamp);
    }

    if (date != null) {
      return DateFormat('hh:mm a').format(date);
    }
    return 'No Time';
  }

  String formatDateStr(dynamic timestamp) {
    DateTime? date;

    if (timestamp is Timestamp) {
      date = timestamp.toDate();
    } else if (timestamp is String && timestamp.isNotEmpty) {
      date = DateTime.tryParse(timestamp);
    }

    if (date != null) {
      return DateFormat('dd/MM/yy').format(date);
    }
    return 'No Date';
  }

  Future<void> getCashierPendingCoupons(String cashierId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCashierPendingCoupons',
    );
    if (isLoadingCouponPending) {
      session.end();
      return;
    }
    isLoadingCouponPending = true;
    notifyListeners();
    try {
      session.trackQuery('STOCK_TRANSFER', 'cashierId: $cashierId');
      DateTime day = startCouponsDate ?? DateTime.now();
      DateTime end = endCouponsDate ?? DateTime.now();
      String firstDate =
          "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate =
          "${end.year}-${end.month.toString().padLeft(2, '0')}-${end.day.toString().padLeft(2, '0')} 23:59:59";

      final results = await Future.wait([
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("TRANSFER_TYPE", isEqualTo: "COUPON_TRANSFER")
            .where("TRANSFER_STATUS", isEqualTo: "Pending")
            .where("TRANSFER_TO_CASHIER_ID", isEqualTo: cashierId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .orderBy('ADDED_DATE', descending: true)
            .get(),
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("TRANSFER_TYPE", isEqualTo: "COUPON_TRANSFER")
            .where("TRANSFER_STATUS", isEqualTo: "Pending")
            .where("ADDED_BY", isEqualTo: cashierId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .orderBy('ADDED_DATE', descending: true)
            .get(),
      ]);

      cashierCouponPendingList.clear();
      cashierCouponPendingList.addAll(
        results.expand((snapshot) => snapshot.docs).map(
              (doc) =>
                  TransferModel.fromJson(doc.data() as Map<String, dynamic>),
            ),
      );
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("Error fetching pending coupons: $e");
    } finally {
      session.end();
      isLoadingCouponPending = false;
      notifyListeners();
    }
  }

  Future<void> getCashierApprovedCoupons(String cashierId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCashierApprovedCoupons',
    );
    if (isLoadingCouponApproved) {
      session.end();
      return;
    }
    isLoadingCouponApproved = true;
    notifyListeners();
    try {
      session.trackQuery('STOCK_TRANSFER', 'cashierId: $cashierId');
      DateTime day = startCouponsDate ?? DateTime.now();
      DateTime end = endCouponsDate ?? DateTime.now();
      String firstDate =
          "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate =
          "${end.year}-${end.month.toString().padLeft(2, '0')}-${end.day.toString().padLeft(2, '0')} 23:59:59";
      final results = await Future.wait([
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("TRANSFER_TYPE", isEqualTo: "COUPON_TRANSFER")
            .where("TRANSFER_STATUS", isEqualTo: "Approved")
            .where("TRANSFER_TO_CASHIER_ID", isEqualTo: cashierId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .orderBy('ADDED_DATE', descending: true)
            .get(),
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("TRANSFER_TYPE", isEqualTo: "COUPON_TRANSFER")
            .where("TRANSFER_STATUS", isEqualTo: "Approved")
            .where("ADDED_BY", isEqualTo: cashierId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .orderBy('ADDED_DATE', descending: true)
            .get(),
      ]);

      cashierCouponApprovedList.clear();
      cashierCouponApprovedList.addAll(
        results.expand((snapshot) => snapshot.docs).map(
              (doc) =>
                  TransferModel.fromJson(doc.data() as Map<String, dynamic>),
            ),
      );
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("Error fetching approved coupons: $e");
    } finally {
      session.end();
      isLoadingCouponApproved = false;
      notifyListeners();
    }
  }

  Future<void> getCashierRejectedCoupons(String cashierId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCashierRejectedCoupons',
    );
    if (isLoadingCouponRejected) {
      session.end();
      return;
    }
    isLoadingCouponRejected = true;
    notifyListeners();
    try {
      session.trackQuery('STOCK_TRANSFER', 'cashierId: $cashierId');
      DateTime day = startCouponsDate ?? DateTime.now();
      DateTime end = endCouponsDate ?? DateTime.now();
      String firstDate =
          "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate =
          "${end.year}-${end.month.toString().padLeft(2, '0')}-${end.day.toString().padLeft(2, '0')} 23:59:59";

      final results = await Future.wait([
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("TRANSFER_TYPE", isEqualTo: "COUPON_TRANSFER")
            .where("TRANSFER_STATUS", isEqualTo: "Rejected")
            .where("TRANSFER_TO_CASHIER_ID", isEqualTo: cashierId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .orderBy('ADDED_DATE', descending: true)
            .get(),
        FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where("TRANSFER_TYPE", isEqualTo: "COUPON_TRANSFER")
            .where("TRANSFER_STATUS", isEqualTo: "Rejected")
            .where("ADDED_BY", isEqualTo: cashierId)
            .where("ADDED_BY_TYPE", isEqualTo: "Cashier")
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .orderBy('ADDED_DATE', descending: true)
            .get(),
      ]);

      cashierCouponRejectedList.clear();
      cashierCouponRejectedList.addAll(
        results.expand((snapshot) => snapshot.docs).map(
              (doc) =>
                  TransferModel.fromJson(doc.data() as Map<String, dynamic>),
            ),
      );
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("Error fetching rejected coupons: $e");
    } finally {
      session.end();
      isLoadingCouponRejected = false;
      notifyListeners();
    }
  }

  /// Approve section.........
  Future<void> approveCouponTransfer(
    BuildContext context,
    TransferModel transfer,
    String currentCashierId,
  ) async {
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Confirm Approval'),
          content:
              Text('Are you sure you want to approve this coupon transfer?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text('OK'),
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => Center(child: CircularProgressIndicator()),
      );

      final batch = FirebaseFirestore.instance.batch();
      final transferDoc = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .doc(transfer.id);

      batch.set(
          transferDoc,
          {
            'TRANSFER_STATUS': 'Approved',
            'APPROVED_BY': currentCashierId,
            'APPROVED_DATE': FieldValue.serverTimestamp(),
          },
          SetOptions(merge: true));

      await batch.commit();

      final stockBatch = FirebaseFirestore.instance.batch();

      await updateRegionStock(
        stockBatch,
        transfer.regionId!,
        transfer.coupons as List,
      );

      await updateCashierStock(
        stockBatch,
        currentCashierId,
        transfer.regionId!,
        transfer.coupons as List,
      );

      await stockBatch.commit();

      Navigator.of(context).pop();

      cashierCouponPendingList.removeWhere((t) => t.id == transfer.id);
      transfer.transferStatus = 'Approved';
      transfer.approvedBy = currentCashierId;

      cashierCouponApprovedList.insert(0, transfer);

      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Coupon transfer approved successfully'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      Navigator.of(context).pop();
      print("Error approving transfer: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    }
  }

  Future<void> rejectCouponTransfer(
    BuildContext context,
    TransferModel transfer,
    String currentCashierId,
  ) async {
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Confirm Rejection'),
          content:
              Text('Are you sure you want to reject this coupon transfer?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text('OK'),
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => Center(child: CircularProgressIndicator()),
      );

      await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .doc(transfer.id)
          .set({
        'TRANSFER_STATUS': 'Rejected',
        'APPROVED_BY': currentCashierId,
        'APPROVED_DATE': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      Navigator.of(context).pop();

      cashierCouponPendingList.removeWhere((t) => t.id == transfer.id);
      transfer.transferStatus = 'Rejected';
      cashierCouponRejectedList.insert(0, transfer);

      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Coupon transfer rejected'),
          backgroundColor: Colors.red,
        ),
      );
    } catch (e) {
      Navigator.of(context).pop();
      print("Error rejecting transfer: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    }
  }

  Future<void> updateRegionStock(
    WriteBatch batch,
    String regionId,
    List coupons,
  ) async {
    // print("Starting region stock update for: $regionId");
    final stocksQuery = await FirebaseFirestore.instance
        .collection('STOCKS')
        .where('REGION_ID', isEqualTo: regionId)
        .where('TYPE', isEqualTo: 'WAREHOUSE')
        .limit(1)
        .get();

    if (stocksQuery.docs.isEmpty) {
      print("Region stock document not found!");
      return;
    }

    String stockDocId = stocksQuery.docs.first.id;
    // print(" Found stock doc ID: $stockDocId");

    final inventorySnapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where('REGION_ID', isEqualTo: regionId)
        .where('INVENTORY_STATUS', isEqualTo: 'Inventory In')
        .where('TRANSFER_TYPE', isEqualTo: 'COUPON')
        .get();

    final approvedSnapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where('REGION_ID', isEqualTo: regionId)
        .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
        .where('TRANSFER_STATUS', isEqualTo: 'Approved')
        .get();

    // print(" Inventory docs: ${inventorySnapshot.docs.length}");
    // print(" Approved transfers: ${approvedSnapshot.docs.length}");

    Map<String, int> inventoryTotals = {};
    Map<String, int> approvedTotals = {};

    for (var doc in inventorySnapshot.docs) {
      List? docCoupons = doc.data()['COUPONS'] as List?;
      if (docCoupons != null) {
        for (var coupon in docCoupons) {
          String couponId = coupon['couponId'] ?? '';
          int quantity = coupon['quantity'] ?? 0;
          inventoryTotals[couponId] =
              (inventoryTotals[couponId] ?? 0) + quantity;
        }
      }
    }

    for (var doc in approvedSnapshot.docs) {
      List? docCoupons = doc.data()['COUPONS'] as List?;
      if (docCoupons != null) {
        for (var coupon in docCoupons) {
          String couponId = coupon['couponId'] ?? '';
          int quantity = coupon['quantity'] ?? 0;
          approvedTotals[couponId] = (approvedTotals[couponId] ?? 0) + quantity;
        }
      }
    }

    for (var coupon in coupons) {
      String couponId = coupon['couponId'] ?? '';
      int totalInventory = inventoryTotals[couponId] ?? 0;
      int totalApproved = approvedTotals[couponId] ?? 0;
      int currentStock = totalInventory - totalApproved;

      // print(" Coupon $couponId: Inventory=$totalInventory, Approved=$totalApproved, Stock=$currentStock");

      final stockDoc = FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(stockDocId)
          .collection('PRODUCTS')
          .doc(couponId);

      batch.set(
        stockDoc,
        {
          'STOCK': currentStock,
          'LAST_UPDATE': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
    }
  }

  Future<void> updateCashierStock(
    WriteBatch batch,
    String cashierId,
    String regionId,
    List coupons,
  ) async {
    // print(" Updating cashier stock for: $cashierId");

    final approvedSnapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where('TRANSFER_TO_CASHIER_ID', isEqualTo: cashierId)
        .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
        .where('TRANSFER_STATUS', isEqualTo: 'Approved')
        .get();

    // print("Found ${approvedSnapshot.docs.length} approved transfers");

    Map<String, int> cashierStockTotals = {};

    for (var doc in approvedSnapshot.docs) {
      List? docCoupons = doc.data()['COUPONS'] as List?;
      if (docCoupons != null) {
        for (var coupon in docCoupons) {
          String couponId = coupon['couponId'] ?? '';
          int quantity = coupon['quantity'] ?? 0;
          cashierStockTotals[couponId] =
              (cashierStockTotals[couponId] ?? 0) + quantity;
        }
      }
    }

    // print("Cashier stock totals: $cashierStockTotals");

    for (var coupon in coupons) {
      String couponId = coupon['couponId'] ?? '';
      int totalStock = cashierStockTotals[couponId] ?? 0;

      final stockDoc = FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(cashierId)
          .collection('PRODUCTS')
          .doc(couponId);

      // print("Setting coupon $couponId stock to $totalStock");

      batch.set(
        stockDoc,
        {
          'STOCK': totalStock,
          'LAST_UPDATE': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
    }
  }

  /// fetch current stock ........
  Map<String, Map<String, dynamic>> cashierCouponsData = {};
  bool isLoadingCouponStock = false;
  Future<void> fetchCashierCouponStock(String cashierId) async {
    try {
      isLoadingCouponStock = true;
      notifyListeners();

      final stocksQuery = await db
          .collection("STOCKS")
          .where("TYPE_ID", isEqualTo: cashierId)
          .where("TYPE", isEqualTo: "Cashier")
          .limit(1)
          .get();

      if (stocksQuery.docs.isEmpty) {
        print("Cashier stock document not found");
        cashierCouponsData.clear();
        isLoadingCouponStock = false;
        notifyListeners();
        return;
      }

      String stockDocId = stocksQuery.docs.first.id;
      // print("Cashier stock doc ID: $stockDocId");

      final productsSnapshot = await db
          .collection("STOCKS")
          .doc(stockDocId)
          .collection("PRODUCTS")
          .get();

      Map<String, int> couponIndexMap = {};
      if (productsSnapshot.docs.isNotEmpty) {
        final Set<String> stockCouponIds = {};
        for (var doc in productsSnapshot.docs) {
          Map<dynamic, dynamic> map = doc.data();
          final String cId = (map["COUPON_ID"] ?? "").toString();
          if (cId.isNotEmpty) {
            stockCouponIds.add(cId);
          }
        }
        if (stockCouponIds.isNotEmpty) {
          try {
            final idsList = stockCouponIds.toList();
            for (var i = 0; i < idsList.length; i += 30) {
              final batch = idsList.sublist(
                  i, i + 30 > idsList.length ? idsList.length : i + 30);
              var masterCouponsSnap = await db
                  .collection("COUPONS")
                  .where("COUPON_ID", whereIn: batch)
                  .get();
              if (masterCouponsSnap.docs.isEmpty) {
                masterCouponsSnap = await db
                    .collection("COUPONS")
                    .where(FieldPath.documentId, whereIn: batch)
                    .get();
              }
              for (var cDoc in masterCouponsSnap.docs) {
                final cData = cDoc.data();
                final cId = (cData["COUPON_ID"] ?? cDoc.id).toString();
                final cName = (cData["NAME"] ?? cData["PRODUCT_NAME"] ?? "")
                    .toString()
                    .trim()
                    .toLowerCase();
                final rawIdx = cData["INDEX"] ??
                    cData["INDEX_NUMBER"] ??
                    cData["SORT_INDEX"];
                if (rawIdx != null) {
                  final int idxVal = rawIdx is num
                      ? rawIdx.toInt()
                      : (rawIdx is String ? int.tryParse(rawIdx) ?? 999 : 999);
                  couponIndexMap[cId] = idxVal;
                  couponIndexMap[cDoc.id] = idxVal;
                  if (cName.isNotEmpty) {
                    couponIndexMap[cName] = idxVal;
                  }
                }
              }
            }
          } catch (err) {
            print("Error fetching master coupons for index mapping: $err");
          }
        }
      }

      cashierCouponsData.clear();

      for (var productDoc in productsSnapshot.docs) {
        Map<String, dynamic> productData = productDoc.data();

        String rawCouponId = (productData['COUPON_ID'] ?? '').toString();
        String productName =
            (productData['NAME'] ?? productData['PRODUCT_NAME'] ?? '')
                .toString();
        String productNameKey = productName.trim().toLowerCase();

        String couponId = rawCouponId;
        if (couponId.isEmpty) {
          String candidateId =
              (productData['PRODUCT_ID'] ?? productDoc.id).toString();
          if (couponIndexMap.containsKey(candidateId) ||
              (productNameKey.isNotEmpty &&
                  couponIndexMap.containsKey(productNameKey))) {
            couponId = candidateId;
          } else {
            continue; // Skip non-coupon products
          }
        }

        int stock =
            (productData['STOCK'] ?? productData['QUANTITY'] ?? 0) is num
                ? (productData['STOCK'] ?? productData['QUANTITY'] ?? 0).toInt()
                : int.tryParse(
                        (productData['STOCK'] ?? productData['QUANTITY'] ?? 0)
                            .toString()) ??
                    0;

        String serialNumber = productData['SERIAL_NUMBER']?.toString() ?? '';
        int leafCount = (productData['LEAF_COUNT'] ?? 0) is num
            ? (productData['LEAF_COUNT'] ?? 0).toInt()
            : int.tryParse((productData['LEAF_COUNT'] ?? 0).toString()) ?? 0;
        int couponPrice = (productData['COUPON_PRICE'] ??
                productData['PRICE'] ??
                0) is num
            ? (productData['COUPON_PRICE'] ?? productData['PRICE'] ?? 0).toInt()
            : int.tryParse(
                    (productData['COUPON_PRICE'] ?? productData['PRICE'] ?? 0)
                        .toString()) ??
                0;
        String couponImage = productData['COUPON_IMAGE']?.toString() ??
            productData['IMAGE_URL']?.toString() ??
            '';

        int indexVal = couponIndexMap[couponId] ??
            couponIndexMap[productDoc.id] ??
            couponIndexMap[productNameKey] ??
            999;
        if (indexVal == 999) {
          final rawIndex = productData['INDEX'] ??
              productData['INDEX_NUMBER'] ??
              productData['SORT_INDEX'];
          indexVal = rawIndex is num
              ? rawIndex.toInt()
              : (rawIndex is String ? int.tryParse(rawIndex) ?? 999 : 999);
        }

        cashierCouponsData[couponId] = {
          'couponId': couponId,
          'productName': productName,
          'quantity': stock,
          'serialNumber': serialNumber,
          'leafCount': leafCount,
          'couponPrice': couponPrice,
          'couponImage': couponImage,
          'index': indexVal,
        };
      }

      final sortedEntries = cashierCouponsData.entries.toList()
        ..sort((a, b) {
          int idxA = (a.value['index'] is num)
              ? (a.value['index'] as num).toInt()
              : (int.tryParse(a.value['index']?.toString() ?? '') ?? 999);
          int idxB = (b.value['index'] is num)
              ? (b.value['index'] as num).toInt()
              : (int.tryParse(b.value['index']?.toString() ?? '') ?? 999);
          return idxA.compareTo(idxB);
        });

      cashierCouponsData = Map.fromEntries(sortedEntries);

      // print(" Fetched ${cashierCouponsData.length} coupons");
      isLoadingCouponStock = false;
      notifyListeners();
    } catch (e) {
      print(" Error fetching cashier coupon stock: $e");
      isLoadingCouponStock = false;
      notifyListeners();
    }
  }

  /// coupon transfer all codes................

  String selectedStaffType = 'Sales Man';
  List<StaffModel> salesManList = [];
  List<StaffModel> driverList = [];
  List<StaffModel> salesExecutiveList = [];
  StaffModel? selectedStaff;
  List<String> transferAvailableRoutes = [];
  List<String> selectedTransferRoutes = [];
  bool isFetchingStaff = false;
  bool isFetchingCoupons = false;
  bool isValidatingCouponStock = false;
  bool isSubmittingCouponTransfer = false;
  bool isFetchingStaffCoupons = false;
  List<CouponModel> couponList = [];
  Map<String, TextEditingController> couponControllers = {};
  Map<String, bool> couponStockWarnings = {};
  List<Map<String, dynamic>> selectedStaffCoupons = [];
  Map<String, TextEditingController> loadingCouponControllers = {};
  Map<String, TextEditingController> unloadingCouponControllers = {};
  String couponTransferType = 'LOADING';

  // --- Route & Executive Coupon Transfer Redesign ---
  String selectedTransferMainOption = 'ROUTE'; // 'ROUTE' or 'EXECUTIVE'
  String? selectedTransferRoute;
  StaffModel? selectedTransferExecutive;

  final Map<String, Map<String, TextEditingController>> staffCouponStartControllers = {};
  final Map<String, Map<String, TextEditingController>> staffCouponEndControllers = {};

  TextEditingController getStaffCouponStartController(String staffId, String couponId) {
    staffCouponStartControllers.putIfAbsent(staffId, () => {});
    return staffCouponStartControllers[staffId]!.putIfAbsent(
      couponId,
      () => TextEditingController(),
    );
  }

  TextEditingController getStaffCouponEndController(String staffId, String couponId) {
    staffCouponEndControllers.putIfAbsent(staffId, () => {});
    return staffCouponEndControllers[staffId]!.putIfAbsent(
      couponId,
      () => TextEditingController(),
    );
  }

  void clearAllStaffCouponControllers() {
    for (var staffMap in staffCouponStartControllers.values) {
      for (var ctrl in staffMap.values) {
        ctrl.clear();
      }
    }
    for (var staffMap in staffCouponEndControllers.values) {
      for (var ctrl in staffMap.values) {
        ctrl.clear();
      }
    }
    notifyListeners();
  }

  void selectTransferMainOption(String option) {
    selectedTransferMainOption = option;
    selectedTransferRoute = null;
    selectedTransferExecutive = null;
    clearAllStaffCouponControllers();
    notifyListeners();
  }

  void selectTransferRoute(String? route) {
    selectedTransferRoute = route;
    clearAllStaffCouponControllers();
    notifyListeners();
  }

  void selectTransferExecutive(StaffModel? exec) {
    selectedTransferExecutive = exec;
    clearAllStaffCouponControllers();
    notifyListeners();
  }

  List<StaffModel> getStaffForSelectedRoute() {
    if (selectedTransferRoute == null || selectedTransferRoute!.trim().isEmpty) {
      return [];
    }
    final routeStr = selectedTransferRoute!.trim();
    List<StaffModel> matched = [];

    for (var staff in salesManList) {
      if (staff.staffRoute != null &&
          staff.staffRoute!.any((r) => r.trim() == routeStr)) {
        matched.add(staff);
      }
    }

    for (var staff in driverList) {
      if (staff.staffRoute != null &&
          staff.staffRoute!.any((r) => r.trim() == routeStr)) {
        matched.add(staff);
      }
    }

    return matched;
  }

  ///focus coupons
  List<FocusNode> couponFocusNodes = [];
  int currentCouponFocusIndex = -1;

  FocusNode getCouponFocusNode(int index) {
    if (index >= 0 && index < couponFocusNodes.length) {
      return couponFocusNodes[index];
    }
    return FocusNode(); // safe fallback
  }

  void initializeCouponFocus(int count) {
    // Dispose old nodes first
    for (var node in couponFocusNodes) {
      node.dispose();
    }

    couponFocusNodes = List.generate(count, (index) => FocusNode());

    currentCouponFocusIndex = -1;
  }

  void handleCouponEnterKey({required int fieldIndex}) {
    int nextIndex = fieldIndex + 1;

    if (nextIndex < couponFocusNodes.length) {
      currentCouponFocusIndex = nextIndex;
      couponFocusNodes[nextIndex].requestFocus();
    } else {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }

  ///
  void selectStaffType(String type) async {
    selectedStaffType = type;
    selectedStaff = null;
    selectedStaffCoupons.clear();
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedStaffType', type);
  }

  Future<void> loadSelectedStaffType() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    selectedStaffType = prefs.getString('selectedStaffType') ?? 'Sales Man';
    notifyListeners();
  }

  void clearSelectedStaff() {
    selectedStaff = null;
    selectedStaffCoupons.clear();
    notifyListeners();
  }

  void toggleTransferRoute(String route) {
    if (selectedTransferRoutes.contains(route)) {
      selectedTransferRoutes.remove(route);
    } else {
      selectedTransferRoutes.add(route);
    }
    _validateSelectedStaffWithRoutes();
    notifyListeners();
  }

  void selectAllTransferRoutes() {
    selectedTransferRoutes = List.from(transferAvailableRoutes);
    _validateSelectedStaffWithRoutes();
    notifyListeners();
  }

  void clearTransferRoutes() {
    selectedTransferRoutes.clear();
    _validateSelectedStaffWithRoutes();
    notifyListeners();
  }

  void _validateSelectedStaffWithRoutes() {
    if (selectedStaff != null && selectedTransferRoutes.isNotEmpty) {
      bool hasMatchingRoute = selectedStaff!.staffRoute?.any(
            (r) => selectedTransferRoutes.contains(r.trim()),
          ) ?? false;
      if (!hasMatchingRoute) {
        selectedStaff = null;
        selectedStaffCoupons.clear();
      }
    }
  }

  List<StaffModel> getFilteredStaffList() {
    List<StaffModel> currentList = [];
    if (selectedStaffType == 'Sales Man') {
      currentList = salesManList;
    } else if (selectedStaffType == 'Driver') {
      currentList = driverList;
    } else {
      currentList = salesExecutiveList;
    }

    if (selectedTransferRoutes.isEmpty) {
      return currentList;
    }

    return currentList.where((staff) {
      if (staff.staffRoute == null || staff.staffRoute!.isEmpty) return false;
      return staff.staffRoute!.any((r) => selectedTransferRoutes.contains(r.trim()));
    }).toList();
  }

  Future<void> fetchAllStaff(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllStaff ',
    );
    await loadSelectedStaffType();
    if (isFetchingStaff) {
      session.end();
      return;
    }

    try {
      isFetchingStaff = true;
      notifyListeners();

      session.trackQuery('ROUTES', 'regionId: $regionId');
      QuerySnapshot routesSnapshot = await db
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();

      transferAvailableRoutes.clear();
      for (var doc in routesSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        String routeNo = (data['ROUTE_NO'] ?? '').toString().trim();
        if (routeNo.isNotEmpty && !transferAvailableRoutes.contains(routeNo)) {
          transferAvailableRoutes.add(routeNo);
        }
      }

      session.trackQuery('STAFF_DETAILS', 'regionId: $regionId');
      QuerySnapshot staffSnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .where('STATUS', isEqualTo: 'ACTIVE')
          .where('STAFF_JOB_ROLE',
              whereIn: ['Salesman', 'Driver', 'Sales Executive']).get();

      salesManList.clear();
      driverList.clear();
      salesExecutiveList.clear();

      for (var doc in staffSnapshot.docs) {
        StaffModel staff =
            StaffModel.fromJson(doc.data() as Map<String, dynamic>);

        if (staff.staffJobRole == 'Salesman') {
          salesManList.add(staff);
        } else if (staff.staffJobRole == 'Driver') {
          driverList.add(staff);
        } else if (staff.staffJobRole == 'Sales Executive') {
          salesExecutiveList.add(staff);
        }

        if (staff.staffRoute != null) {
          for (var r in staff.staffRoute!) {
            String trimmed = r.trim();
            if (trimmed.isNotEmpty && !transferAvailableRoutes.contains(trimmed)) {
              transferAvailableRoutes.add(trimmed);
            }
          }
        }
      }

      transferAvailableRoutes.sort((a, b) {
        int? aNum = int.tryParse(a);
        int? bNum = int.tryParse(b);
        if (aNum != null && bNum != null) {
          return aNum.compareTo(bNum);
        }
        return a.compareTo(b);
      });

      selectedTransferRoutes.clear();

      print('Routes: ${transferAvailableRoutes.length}');
      print('Sales Man: ${salesManList.length}');
      print('Driver: ${driverList.length}');
      print('Sales Executive: ${salesExecutiveList.length}');
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print('Error fetching staff: $e');
    } finally {
      session.end();
      isFetchingStaff = false;
      notifyListeners();
    }
  }

  Future<void> fetchCoupons(String cashierId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCoupons',
    );
    if (isFetchingCoupons) {
      session.end();
      return;
    }

    try {
      isFetchingCoupons = true;
      notifyListeners();
      session.trackQuery('STOCKS', 'cashierId: $cashierId');

      final stocksQuery = await db
          .collection("STOCKS")
          .where("TYPE_ID", isEqualTo: cashierId)
          .limit(1)
          .get();

      if (stocksQuery.docs.isEmpty) {
        print("Cashier stock document not found");
        couponList.clear();
        isFetchingCoupons = false;
        notifyListeners();
        return;
      }

      String stockDocId = stocksQuery.docs.first.id;
      final productsSnapshot = await db
          .collection("STOCKS")
          .doc(stockDocId)
          .collection("PRODUCTS")
          .get();

      couponList.clear();
      for (var productDoc in productsSnapshot.docs) {
        Map<String, dynamic> productData = productDoc.data();
        String couponId = productData['COUPON_ID'] ?? '';
        if (couponId.isNotEmpty) {
          final rawIndex = productData['INDEX'] ??
              productData['INDEX_NUMBER'] ??
              productData['SORT_INDEX'];
          int indexVal = rawIndex is num
              ? rawIndex.toInt()
              : (rawIndex is String ? int.tryParse(rawIndex) ?? 999 : 999);

          Map<String, dynamic> mergedData = Map.from(productData);
          mergedData['INDEX'] = indexVal;

          CouponModel coupon = CouponModel.fromJson(mergedData);
          couponList.add(coupon);
        }
      }
      couponList.sort((a, b) => a.index.compareTo(b.index));

      loadingCouponControllers.clear();
      unloadingCouponControllers.clear();
      for (var coupon in couponList) {
        if (coupon.couponId.isEmpty) continue;
        loadingCouponControllers[coupon.couponId] = TextEditingController();
        unloadingCouponControllers[coupon.couponId] = TextEditingController();
      }

      initializeCouponFocus(couponList.length);

      print("Fetched ${couponList.length} coupons for cashier");
      isFetchingCoupons = false;
      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("Error fetching coupons: $e");
      isFetchingCoupons = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> checkCouponStockRealTime(
    String couponId,
    String couponName,
    String enteredQuantity,
    BuildContext context,
    String cashierId,
  ) async {
    try {
      String warningKey = "${couponId}_$enteredQuantity";
      if (couponStockWarnings[warningKey] == true) return;

      if (enteredQuantity.isEmpty || enteredQuantity.trim().isEmpty) return;

      int requestedQty = int.tryParse(enteredQuantity.trim()) ?? 0;
      if (requestedQty <= 0) return;

      final stocksQuery = await db
          .collection("STOCKS")
          .where("TYPE_ID", isEqualTo: cashierId)
          .limit(1)
          .get();

      if (stocksQuery.docs.isEmpty) {
        print("Cashier stock document not found");
        return;
      }

      String stockDocId = stocksQuery.docs.first.id;
      final couponQuery = await db
          .collection("STOCKS")
          .doc(stockDocId)
          .collection("PRODUCTS")
          .where("COUPON_ID", isEqualTo: couponId)
          .get();

      if (couponQuery.docs.isNotEmpty) {
        int currentStock = couponQuery.docs.first.get('STOCK') ?? 0;

        if (currentStock < requestedQty) {
          couponStockWarnings[warningKey] = true;
          Timer(const Duration(seconds: 5), () {
            couponStockWarnings.remove(warningKey);
          });

          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Stock Warning!\n'
                  'Coupon: $couponName\n'
                  'Your Stock: $currentStock\n'
                  'Requested: $requestedQty',
                ),
                backgroundColor: Colors.orange,
                duration: const Duration(seconds: 4),
              ),
            );
          }
        }
      } else {
        // ✅ Coupon not found in cashier stock
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Coupon not available!\n'
                'You don\'t have "$couponName" in your stock.',
              ),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (e) {
      print('Error checking stock: $e');
    }
  }

  Future<bool> validateCouponStockBeforeSubmit(
    BuildContext context,
    String cashierId,
  ) async {
    try {
      isValidatingCouponStock = true;
      notifyListeners();

      List<Map<String, dynamic>> errors = [];

      final stocksQuery = await db
          .collection("STOCKS")
          .where("TYPE_ID", isEqualTo: cashierId)
          .limit(1)
          .get();

      if (stocksQuery.docs.isEmpty) {
        isValidatingCouponStock = false;
        notifyListeners();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Cashier stock not found'),
            backgroundColor: Colors.red,
          ),
        );
        return false;
      }

      String stockDocId = stocksQuery.docs.first.id;

      for (var coupon in couponList) {
        int loadingQty = int.tryParse(
                loadingCouponControllers[coupon.couponId]?.text.trim() ?? '') ??
            0;
        int unloadingQty = int.tryParse(
                unloadingCouponControllers[coupon.couponId]?.text.trim() ??
                    '') ??
            0;
        int enteredQty = loadingQty + unloadingQty;

        if (enteredQty > 0) {
          QuerySnapshot couponQuery = await db
              .collection('STOCKS')
              .doc(stockDocId)
              .collection('PRODUCTS')
              .where('COUPON_ID', isEqualTo: coupon.couponId)
              .get();

          int availableStock = 0;
          if (couponQuery.docs.isNotEmpty) {
            availableStock = couponQuery.docs.first.get('STOCK') ?? 0;
          }

          if (enteredQty > availableStock) {
            errors.add({
              'name': coupon.name,
              'available': availableStock,
              'entered': enteredQty,
              'shortage': enteredQty - availableStock,
            });
          }
        }
      }

      if (errors.isNotEmpty) {
        isValidatingCouponStock = false;
        notifyListeners();
        _showStockErrorDialog(context, errors);
        return false;
      }

      isValidatingCouponStock = false;
      notifyListeners();
      return true;
    } catch (e) {
      isValidatingCouponStock = false;
      notifyListeners();
      print('Error validating stock: $e');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error validating stock: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }
  }

  void _showStockErrorDialog(
      BuildContext context, List<Map<String, dynamic>> errors) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded,
                color: Colors.red, size: 30),
            const SizedBox(width: 10),
            Text('Stock Shortage!',
                style: TextStyle(color: Colors.red.shade700)),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: errors
                .map((error) => Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(8),
                        // border: Border.all(color: Colors.red.shade200),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(error['name'],
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Available:'),
                              Text('${error['available']}'),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Entered:'),
                              Text('${error['entered']}',
                                  style: TextStyle(color: Colors.red)),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Shortage:'),
                              Text('${error['shortage']}',
                                  style: TextStyle(
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ],
                      ),
                    ))
                .toList(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> submitCouponTransfer(
      BuildContext context, String cashierId) async {
    try {
      isSubmittingCouponTransfer = true;
      notifyListeners();
      List<Map<String, dynamic>> couponsData = [];
      for (var coupon in couponList) {
        int loadingQty = int.tryParse(
                loadingCouponControllers[coupon.couponId]?.text.trim() ?? '') ??
            0;
        int unloadingQty = int.tryParse(
                unloadingCouponControllers[coupon.couponId]?.text.trim() ??
                    '') ??
            0;

        if (loadingQty > 0 || unloadingQty > 0) {
          String itemCode = coupon.itemCode;
          if (itemCode.isEmpty) {
            try {
              final couponDoc =
                  await db.collection("COUPONS").doc(coupon.couponId).get();
              if (couponDoc.exists) {
                itemCode = couponDoc.data()?['ITEM_CODE'] ?? '';
              }
            } catch (e) {
              print("Error fetching coupon item code in cashier: $e");
            }
          }

          if (loadingQty > 0) {
            couponsData.add({
              'couponId': coupon.couponId,
              'couponName': coupon.name,
              'quantity': loadingQty,
              'serialNumber': coupon.serialNumber,
              'TYPE': 'LOADING',
              'ITEM_CODE': itemCode,
            });
          }

          if (unloadingQty > 0) {
            couponsData.add({
              'couponId': coupon.couponId,
              'couponName': coupon.name,
              'quantity': unloadingQty,
              'serialNumber': coupon.serialNumber,
              'TYPE': 'UNLOADING',
              'ITEM_CODE': itemCode,
            });
          }
        }
      }

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('regionId');
      String? regionName = prefs.getString('region');
      String? cashierName = prefs.getString('userName');

      String transferId = DateTime.now().millisecondsSinceEpoch.toString();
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

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";
      Map<String, dynamic> transferData = {
        'ID': transferId,
        'TRANSFER_TYPE': 'COUPON_TRANSFER',
        'TRANSFER_STATUS': 'Pending',
        'ADDED_BY': cashierId,
        'ADDED_BY_NAME': cashierName ?? '',
        'ADDED_BY_TYPE': 'Cashier',
        'ADDED_DATE': addedDate,
        'ADDED_DATE_MILLIS': ts.millisecondsSinceEpoch,
        'APPROVED_BY': '',
        'APPROVED_DATE': '',
        'REGION_ID': regionId,
        'REGION_NAME': regionName,
        'TRANSFER_TO_STAFF_ID': selectedStaff!.staffId,
        'TRANSFER_TO_STAFF_NAME': selectedStaff!.staffName,
        'TRANSFER_TO_STAFF_TYPE': selectedStaff!.staffJobRole,
        'TRANSFER_TO_STAFF_ROUTE': selectedStaff!.staffRoute,
        'TRANSFER_TO_STAFF_ROUTE_ID': selectedStaff!.staffRouteId,
        'COUPONS': couponsData,
        'TYPE': couponTransferType,
      };

      await db.collection('STOCK_TRANSFER').doc(transferId).set(transferData);

      await db
          .collection('STOCKS')
          .doc(cashierId)
          .collection('STOCK_TRANSFER')
          .doc(transferId)
          .set(transferData);
      await db
          .collection('STOCKS')
          .doc(selectedStaff!.staffId)
          .collection('STOCK_TRANSFER')
          .doc(transferId)
          .set(transferData);

      for (var c in loadingCouponControllers.values) {
        c.clear();
      }
      for (var c in unloadingCouponControllers.values) {
        c.clear();
      }
      selectedStaff = null;
      // selectedStaffType = 'Sales Man';

      isSubmittingCouponTransfer = false;
      notifyListeners();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Coupon transfer submitted successfully')),
        );
      }
      if (context.mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      isSubmittingCouponTransfer = false;
      notifyListeners();
      print('Error submitting transfer: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    }
  }

  // Serialized Coupon Transfer State (Cashier -> Staff)
  TextEditingController cashierStartBookController = TextEditingController();
  TextEditingController cashierEndBookController = TextEditingController();
  CouponModel? selectedCashierTransferCoupon;

  void selectCashierTransferCoupon(CouponModel? coupon) {
    selectedCashierTransferCoupon = coupon;
    notifyListeners();
  }

  void clearCashierSerializedTransferFields() {
    cashierStartBookController.clear();
    cashierEndBookController.clear();
    selectedCashierTransferCoupon = null;
    notifyListeners();
  }

  Future<bool> submitSerializedCouponTransferToStaff(BuildContext context, String cashierId) async {
    try {
      if (selectedStaff == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please select a staff member"), backgroundColor: Colors.red),
        );
        return false;
      }

      if (selectedCashierTransferCoupon == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please select a coupon"), backgroundColor: Colors.red),
        );
        return false;
      }

      final startText = cashierStartBookController.text.trim();
      final endText = cashierEndBookController.text.trim();
      final startBook = int.tryParse(startText);
      final endBook = int.tryParse(endText);

      if (startBook == null || endBook == null || startBook <= 0 || endBook < startBook) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please enter a valid start and end book range"), backgroundColor: Colors.red),
        );
        return false;
      }

      final totalBooks = endBook - startBook + 1;
      if (totalBooks > 500) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Maximum 500 books can be transferred in a single batch"), backgroundColor: Colors.orange),
        );
        return false;
      }

      final seriesName = selectedCashierTransferCoupon!.serialNumber.trim().isNotEmpty
          ? selectedCashierTransferCoupon!.serialNumber.trim().toUpperCase()
          : selectedCashierTransferCoupon!.name.split(' ').first.toUpperCase();

      isSubmittingCouponTransfer = true;
      notifyListeners();

      // Verify all books in range exist, are held by this cashier, and not already sold
      final booksSnapshot = await db
          .collection('COUPONBOOKS')
          .where('seriesname', isEqualTo: seriesName)
          .where('bookNumber', isGreaterThanOrEqualTo: startBook)
          .where('bookNumber', isLessThanOrEqualTo: endBook)
          .get();

      if (booksSnapshot.docs.length != totalBooks) {
        isSubmittingCouponTransfer = false;
        notifyListeners();
        if (context.mounted) {
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              title: const Row(
                children: [
                  Icon(Icons.warning_amber_rounded, color: Colors.orange),
                  SizedBox(width: 8),
                  Text("Missing Books in Inventory"),
                ],
              ),
              content: Text(
                "Found ${booksSnapshot.docs.length} books out of $totalBooks requested in the range $seriesName$startBook to $seriesName$endBook. Some books have not been received from the Store Manager yet.",
              ),
              actions: [
                ElevatedButton(
                  onPressed: () => Navigator.pop(ctx),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: const Text("OK", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          );
        }
        return false;
      }

      // Check ownership
      for (var doc in booksSnapshot.docs) {
        final data = doc.data();
        final holderId = data['currentHolderId'] ?? '';
        final isSold = data['salesStatus'] == true;
        if (isSold) {
          isSubmittingCouponTransfer = false;
          notifyListeners();
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Book ${doc.id} is already sold! Cannot transfer."),
                backgroundColor: Colors.red,
              ),
            );
          }
          return false;
        }
        if (holderId.isNotEmpty && holderId != cashierId) {
          isSubmittingCouponTransfer = false;
          notifyListeners();
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Book ${doc.id} is currently held by ${data['currentHolderName'] ?? 'another person'}. Cannot transfer."),
                backgroundColor: Colors.red,
              ),
            );
          }
          return false;
        }
      }

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('regionId');
      String? regionName = prefs.getString('region');
      String? cashierName = prefs.getString('userName');

      final transferId = DateTime.now().millisecondsSinceEpoch.toString();
      final batch = db.batch();

      // Update holder for each book
      for (var doc in booksSnapshot.docs) {
        final bookRef = db.collection('COUPONBOOKS').doc(doc.id);
        batch.update(bookRef, {
          'currentHolderId': selectedStaff!.staffId,
          'currentHolderName': selectedStaff!.staffName,
          'currentHolderRole': selectedStaff!.staffJobRole,
          'status': 'WITH_STAFF',
          'lastTransferredAt': FieldValue.serverTimestamp(),
        });

        // Add history
        final historyRef = bookRef.collection('history').doc(transferId);
        batch.set(historyRef, {
          'transferId': transferId,
          'fromHolderId': cashierId,
          'fromHolderName': cashierName ?? 'Cashier',
          'fromHolderRole': 'Cashier',
          'toHolderId': selectedStaff!.staffId,
          'toHolderName': selectedStaff!.staffName,
          'toHolderRole': selectedStaff!.staffJobRole,
          'timestamp': FieldValue.serverTimestamp(),
          'transferType': 'CASHIER_TO_STAFF',
        });
      }

      // Record COUPON_BOOK_TRANSFERS
      final transferDocRef = db.collection('COUPON_BOOK_TRANSFERS').doc(transferId);
      final transferData = {
        'id': transferId,
        'fromHolderId': cashierId,
        'fromHolderName': cashierName ?? 'Cashier',
        'fromHolderRole': 'Cashier',
        'toHolderId': selectedStaff!.staffId,
        'toHolderName': selectedStaff!.staffName,
        'toHolderRole': selectedStaff!.staffJobRole,
        'couponId': selectedCashierTransferCoupon!.couponId,
        'couponName': selectedCashierTransferCoupon!.name,
        'seriesName': seriesName,
        'startBookNumber': startBook,
        'endBookNumber': endBook,
        'totalBooks': totalBooks,
        'transferDate': FieldValue.serverTimestamp(),
        'transferType': 'CASHIER_TO_STAFF',
        'regionId': regionId ?? '',
        'regionName': regionName ?? '',
      };
      batch.set(transferDocRef, transferData);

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

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";

      // Also create standard STOCK_TRANSFER for existing ledger
      final stockTransferData = {
        'ID': transferId,
        'TRANSFER_TYPE': 'COUPON_TRANSFER',
        'TRANSFER_STATUS': 'Pending',
        'ADDED_BY': cashierId,
        'ADDED_BY_NAME': cashierName ?? '',
        'ADDED_BY_TYPE': 'Cashier',
        'ADDED_DATE': addedDate,
        'ADDED_DATE_MILLIS': ts.millisecondsSinceEpoch,
        'APPROVED_BY': '',
        'APPROVED_DATE': '',
        'REGION_ID': regionId ?? '',
        'REGION_NAME': regionName ?? '',
        'TRANSFER_TO_STAFF_ID': selectedStaff!.staffId,
        'TRANSFER_TO_STAFF_NAME': selectedStaff!.staffName,
        'TRANSFER_TO_STAFF_TYPE': selectedStaff!.staffJobRole,
        'TRANSFER_TO_STAFF_ROUTE': selectedStaff!.staffRoute,
        'TRANSFER_TO_STAFF_ROUTE_ID': selectedStaff!.staffRouteId,
        'COUPONS': [
          {
            'couponId': selectedCashierTransferCoupon!.couponId,
            'couponName': selectedCashierTransferCoupon!.name,
            'quantity': totalBooks,
            'serialNumber': seriesName,
            'startBookNumber': startBook,
            'endBookNumber': endBook,
            'TYPE': 'LOADING',
          }
        ],
        'TYPE': 'LOADING',
      };
      batch.set(db.collection('STOCK_TRANSFER').doc(transferId), stockTransferData);
      batch.set(db.collection('STOCKS').doc(cashierId).collection('STOCK_TRANSFER').doc(transferId), stockTransferData);
      batch.set(db.collection('STOCKS').doc(selectedStaff!.staffId).collection('STOCK_TRANSFER').doc(transferId), stockTransferData);

      await batch.commit();

      clearCashierSerializedTransferFields();
      selectedStaff = null;
      isSubmittingCouponTransfer = false;
      notifyListeners();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Successfully transferred $totalBooks books ($seriesName$startBook - $seriesName$endBook) to staff!"),
            backgroundColor: Colors.green,
          ),
        );
      }
      return true;
    } catch (e) {
      isSubmittingCouponTransfer = false;
      notifyListeners();
      debugPrint("Error in submitSerializedCouponTransferToStaff: $e");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
        );
      }
      return false;
    }
  }

  Future<bool> submitMultiStaffCouponTransfer(
    BuildContext context,
    String cashierId,
    List<StaffModel> targetStaffList,
  ) async {
    if (targetStaffList.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("No staff members available to transfer to."),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    final List<Map<String, dynamic>> itemsToTransfer = [];

    for (var staff in targetStaffList) {
      for (var coupon in couponList) {
        final startText = getStaffCouponStartController(staff.staffId, coupon.couponId).text.trim();
        final endText = getStaffCouponEndController(staff.staffId, coupon.couponId).text.trim();

        if (startText.isEmpty && endText.isEmpty) {
          continue;
        }

        if (startText.isEmpty || endText.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Please enter both Start and End book numbers for ${staff.staffName} (${coupon.name})"),
              backgroundColor: Colors.orange,
            ),
          );
          return false;
        }

        final startBook = int.tryParse(startText);
        final endBook = int.tryParse(endText);

        if (startBook == null || endBook == null || startBook <= 0 || endBook < startBook) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Invalid book range for ${staff.staffName} (${coupon.name}): $startText to $endText"),
              backgroundColor: Colors.red,
            ),
          );
          return false;
        }

        final totalBooks = endBook - startBook + 1;
        if (totalBooks > 500) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Maximum 500 books allowed per item (${staff.staffName} - ${coupon.name})"),
              backgroundColor: Colors.orange,
            ),
          );
          return false;
        }

        final seriesName = coupon.serialNumber.trim().isNotEmpty
            ? coupon.serialNumber.trim().toUpperCase()
            : coupon.name.split(' ').first.toUpperCase();

        itemsToTransfer.add({
          'staff': staff,
          'coupon': coupon,
          'startBook': startBook,
          'endBook': endBook,
          'totalBooks': totalBooks,
          'seriesName': seriesName,
        });
      }
    }

    if (itemsToTransfer.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter at least one coupon book range (Start & End)"),
          backgroundColor: Colors.orange,
        ),
      );
      return false;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.check_circle_outline, color: Color(0xff2C3F9D)),
            SizedBox(width: 8),
            Text('Confirm Coupon Transfers'),
          ],
        ),
        content: SizedBox(
          width: 500,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'You are transferring coupons to ${itemsToTransfer.map((e) => (e['staff'] as StaffModel).staffName).toSet().length} staff member(s):',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 12),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: itemsToTransfer.length,
                  separatorBuilder: (_, __) => const Divider(height: 12),
                  itemBuilder: (context, idx) {
                    final item = itemsToTransfer[idx];
                    final staff = item['staff'] as StaffModel;
                    final coupon = item['coupon'] as CouponModel;
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${staff.staffJobRole}: ${staff.staffName}',
                                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                              ),
                              Text(
                                '${coupon.name} (${item['seriesName']})',
                                style: const TextStyle(fontSize: 12, color: Colors.black54),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.blue.shade200),
                          ),
                          child: Text(
                            'Books ${item['startBook']} - ${item['endBook']} (${item['totalBooks']} bks)',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue.shade800,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xff2C3F9D)),
            child: const Text('Confirm & Transfer', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirmed != true) return false;

    try {
      isSubmittingCouponTransfer = true;
      notifyListeners();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('regionId');
      String? regionName = prefs.getString('region');
      String? cashierName = prefs.getString('userName');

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
      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";

      int totalTransferredBooksAll = 0;

      for (var item in itemsToTransfer) {
        final staff = item['staff'] as StaffModel;
        final coupon = item['coupon'] as CouponModel;
        final int startBook = item['startBook'];
        final int endBook = item['endBook'];
        final int totalBooks = item['totalBooks'];
        final String seriesName = item['seriesName'];

        final booksSnapshot = await db
            .collection('COUPONBOOKS')
            .where('seriesname', isEqualTo: seriesName)
            .where('bookNumber', isGreaterThanOrEqualTo: startBook)
            .where('bookNumber', isLessThanOrEqualTo: endBook)
            .get();

        if (booksSnapshot.docs.length != totalBooks) {
          isSubmittingCouponTransfer = false;
          notifyListeners();
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "Found ${booksSnapshot.docs.length} of $totalBooks books for $seriesName ($startBook to $endBook). Transfer aborted.",
                ),
                backgroundColor: Colors.red,
              ),
            );
          }
          return false;
        }

        for (var doc in booksSnapshot.docs) {
          final data = doc.data();
          if (data['salesStatus'] == true) {
            isSubmittingCouponTransfer = false;
            notifyListeners();
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Book ${doc.id} is already sold!"),
                  backgroundColor: Colors.red,
                ),
              );
            }
            return false;
          }
          final holderId = data['currentHolderId'] ?? '';
          if (holderId.isNotEmpty && holderId != cashierId) {
            isSubmittingCouponTransfer = false;
            notifyListeners();
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Book ${doc.id} is held by ${data['currentHolderName'] ?? 'someone else'}!"),
                  backgroundColor: Colors.red,
                ),
              );
            }
            return false;
          }
        }

        final transferId = DateTime.now().millisecondsSinceEpoch.toString();
        final batch = db.batch();

        for (var doc in booksSnapshot.docs) {
          final bookRef = db.collection('COUPONBOOKS').doc(doc.id);
          batch.update(bookRef, {
            'currentHolderId': staff.staffId,
            'currentHolderName': staff.staffName,
            'currentHolderRole': staff.staffJobRole,
            'status': 'WITH_STAFF',
            'lastTransferredAt': FieldValue.serverTimestamp(),
          });

          final historyRef = bookRef.collection('history').doc(transferId);
          batch.set(historyRef, {
            'transferId': transferId,
            'fromHolderId': cashierId,
            'fromHolderName': cashierName ?? 'Cashier',
            'fromHolderRole': 'Cashier',
            'toHolderId': staff.staffId,
            'toHolderName': staff.staffName,
            'toHolderRole': staff.staffJobRole,
            'timestamp': FieldValue.serverTimestamp(),
            'transferType': 'CASHIER_TO_STAFF',
          });
        }

        final transferDocRef = db.collection('COUPON_BOOK_TRANSFERS').doc(transferId);
        batch.set(transferDocRef, {
          'id': transferId,
          'fromHolderId': cashierId,
          'fromHolderName': cashierName ?? 'Cashier',
          'fromHolderRole': 'Cashier',
          'toHolderId': staff.staffId,
          'toHolderName': staff.staffName,
          'toHolderRole': staff.staffJobRole,
          'couponId': coupon.couponId,
          'couponName': coupon.name,
          'seriesName': seriesName,
          'startBookNumber': startBook,
          'endBookNumber': endBook,
          'totalBooks': totalBooks,
          'transferDate': FieldValue.serverTimestamp(),
          'transferType': 'CASHIER_TO_STAFF',
          'regionId': regionId ?? '',
          'regionName': regionName ?? '',
        });

        final stockTransferData = {
          'ID': transferId,
          'TRANSFER_TYPE': 'COUPON_TRANSFER',
          'TRANSFER_STATUS': 'Pending',
          'ADDED_BY': cashierId,
          'ADDED_BY_NAME': cashierName ?? '',
          'ADDED_BY_TYPE': 'Cashier',
          'ADDED_DATE': addedDate,
          'ADDED_DATE_MILLIS': ts.millisecondsSinceEpoch,
          'APPROVED_BY': '',
          'APPROVED_DATE': '',
          'REGION_ID': regionId ?? '',
          'REGION_NAME': regionName ?? '',
          'TRANSFER_TO_STAFF_ID': staff.staffId,
          'TRANSFER_TO_STAFF_NAME': staff.staffName,
          'TRANSFER_TO_STAFF_TYPE': staff.staffJobRole,
          'TRANSFER_TO_STAFF_ROUTE': staff.staffRoute,
          'TRANSFER_TO_STAFF_ROUTE_ID': staff.staffRouteId,
          'COUPONS': [
            {
              'couponId': coupon.couponId,
              'couponName': coupon.name,
              'quantity': totalBooks,
              'serialNumber': seriesName,
              'startBookNumber': startBook,
              'endBookNumber': endBook,
              'TYPE': 'LOADING',
            }
          ],
          'TYPE': 'LOADING',
        };

        batch.set(db.collection('STOCK_TRANSFER').doc(transferId), stockTransferData);
        batch.set(db.collection('STOCKS').doc(cashierId).collection('STOCK_TRANSFER').doc(transferId), stockTransferData);
        batch.set(db.collection('STOCKS').doc(staff.staffId).collection('STOCK_TRANSFER').doc(transferId), stockTransferData);

        await batch.commit();
        totalTransferredBooksAll += totalBooks;
      }

      clearAllStaffCouponControllers();
      isSubmittingCouponTransfer = false;
      notifyListeners();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Successfully transferred $totalTransferredBooksAll books across ${itemsToTransfer.length} items!"),
            backgroundColor: Colors.green,
          ),
        );
      }
      return true;
    } catch (e) {
      isSubmittingCouponTransfer = false;
      notifyListeners();
      debugPrint("Error in submitMultiStaffCouponTransfer: $e");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
        );
      }
      return false;
    }
  }

  Future<void> fetchSelectedStaffCoupons(String staffId) async {
    if (isFetchingStaffCoupons) return;

    try {
      isFetchingStaffCoupons = true;
      selectedStaffCoupons.clear();
      notifyListeners();

      final stocksQuery = await db
          .collection("STOCKS")
          .where("TYPE_ID", isEqualTo: staffId)
          .limit(1)
          .get();

      if (stocksQuery.docs.isEmpty) {
        print("Staff stock document not found");
        isFetchingStaffCoupons = false;
        notifyListeners();
        return;
      }

      String stockDocId = stocksQuery.docs.first.id;
      final productsSnapshot = await db
          .collection("STOCKS")
          .doc(stockDocId)
          .collection("PRODUCTS")
          .get();

      for (var productDoc in productsSnapshot.docs) {
        Map<String, dynamic> productData = productDoc.data();
        String couponId = productData['COUPON_ID'] ?? '';
        if (couponId.isNotEmpty) {
          int stock = productData['STOCK'] ?? 0;
          if (stock > 0) {
            selectedStaffCoupons.add({
              'name': productData['NAME'] ?? 'Unknown',
              'stock': stock,
            });
          }
        }
      }

      print("Fetched ${selectedStaffCoupons.length} coupons for staff");
      isFetchingStaffCoupons = false;
      notifyListeners();
    } catch (e) {
      print("Error fetching staff coupons: $e");
      isFetchingStaffCoupons = false;
      notifyListeners();
    }
  }

  /// OPTIMIZED report code...................
  DateTime? startCashierTransferDate = DateTime.now();
  DateTime? endCashierTransferDate = DateTime.now();
  DateTime? startCouponsDate = DateTime.now();
  DateTime? endCouponsDate = DateTime.now();

  DateTime? selectedReportDate;
  String selectedReportTab = 'All';
  String selectedReportCoupon = 'All';
  String? selectedReportStaff = 'All';
  List<Map<String, dynamic>> reportCouponList = [];
  List<Map<String, dynamic>> allReportData = [];
  List<Map<String, dynamic>> filteredReportData = [];
  bool isLoadingReport = false;

  void selectReportDate(DateTime date) {
    selectedReportDate = date;
    notifyListeners();
  }

  void selectReportTab(String tab) {
    selectedReportTab = tab;
    selectedReportStaff = 'All';
    notifyListeners();
  }

  void selectReportCoupon(String couponId) {
    selectedReportCoupon = couponId;
    notifyListeners();
  }

  void selectReportStaff(String staffId) {
    selectedReportStaff = staffId;
    notifyListeners();
  }

  Future<void> fetchCouponTransferReport(
      String cashierId, String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCouponTransferReport',
    );
    if (isLoadingReport) {
      session.end();
      return;
    }

    isLoadingReport = true;
    notifyListeners();

    try {
      session.trackQuery(
          'STOCK_TRANSFER', 'cashierId: $cashierId, regionId: $regionId');
      DateTime targetDate = startCashierTransferDate ?? DateTime.now();
      DateTime startDate =
          DateTime(targetDate.year, targetDate.month, targetDate.day);
      DateTime endDate = DateTime(
        endCashierTransferDate!.year,
        endCashierTransferDate!.month,
        endCashierTransferDate!.day,
        23,
        59,
        59,
        999,
      );

      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
      // String startDateStr = formatter.format(startDate);
      // String endDateStr = formatter.format(endDate);
      String startDateStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
      String endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
          .where('REGION_ID', isEqualTo: regionId)
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDateStr)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDateStr)
          .orderBy('ADDED_DATE', descending: true)
          .get();

      allReportData.clear();
      Set<String> couponIds = {};

      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        List coupons = data['COUPONS'] ?? [];

        for (var coupon in coupons) {
          couponIds.add(coupon['couponId']);
          DateTime? addedDate;
          var addedDateRaw = data['ADDED_DATE'];
          if (addedDateRaw is Timestamp) {
            addedDate = addedDateRaw.toDate();
          } else if (addedDateRaw is String && addedDateRaw.isNotEmpty) {
            addedDate = DateTime.tryParse(addedDateRaw);
          }
          allReportData.add({
            // 'date': DateFormat('dd/MM/yyyy')
            //     .format((data['ADDED_DATE'] as Timestamp).toDate()),
            // 'time': DateFormat('hh:mm a')
            //     .format((data['ADDED_DATE'] as Timestamp).toDate()),
            'date': addedDate != null
                ? DateFormat('dd/MM/yyyy').format(addedDate)
                : '',
            'time': addedDate != null
                ? DateFormat('hh:mm a').format(addedDate)
                : '',
            'particular': data['TRANSFER_TO_STAFF_NAME'] ??
                data['ADDED_BY_TYPE'] ??
                'Unknown',
            'jobRole': data['ADDED_BY_TYPE'] ?? '',
            'transferToStaffType': data['TRANSFER_TO_STAFF_TYPE'] ?? '',
            'staffId':
                data['TRANSFER_TO_STAFF_ID'] ?? data['TRANSFER_TO_CASHIER_ID'],
            'count': coupon['quantity'],
            'couponId': coupon['couponId'],
            'couponName': coupon['couponName'],
          });
        }
      }

      reportCouponList.clear();

      if (couponIds.isNotEmpty) {
        List<String> couponIdsList = couponIds.toList();

        List<Future<DocumentSnapshot>> futures = [];
        for (String couponId in couponIdsList) {
          futures.add(db.collection('COUPONS').doc(couponId).get());
        }

        List<DocumentSnapshot> couponDocs = await Future.wait(futures);

        for (var couponDoc in couponDocs) {
          if (couponDoc.exists) {
            Map<String, dynamic> couponData =
                couponDoc.data() as Map<String, dynamic>;
            reportCouponList.add({
              'couponId': couponDoc.id,
              'name': couponData['NAME'] ?? '',
            });
          }
        }
      }

      filterReportData();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print('Error fetching report: $e');
    } finally {
      session.end();
      isLoadingReport = false;
      notifyListeners();
    }
  }

  void filterReportData() {
    List<Map<String, dynamic>> tempFiltered = allReportData.where((data) {
      bool tabMatch = true;

      if (selectedReportTab == 'Warehouse') {
        tabMatch = data['jobRole'] == 'Store Manager';
      } else if (selectedReportTab == 'Driver') {
        tabMatch = data['transferToStaffType'] == 'Driver';
        if (selectedReportStaff != 'All') {
          tabMatch = tabMatch && data['staffId'] == selectedReportStaff;
        }
      } else if (selectedReportTab == 'Salesman') {
        tabMatch = data['transferToStaffType'] == 'Salesman';
        if (selectedReportStaff != 'All') {
          tabMatch = tabMatch && data['staffId'] == selectedReportStaff;
        }
      } else if (selectedReportTab == 'Sales Executive') {
        tabMatch = data['transferToStaffType'] == 'Sales Executive';
        if (selectedReportStaff != 'All') {
          tabMatch = tabMatch && data['staffId'] == selectedReportStaff;
        }
      }

      bool couponMatch = selectedReportCoupon == 'All' ||
          data['couponId'] == selectedReportCoupon;

      return tabMatch && couponMatch;
    }).toList();

    // STEP 2: GROUP DATA
    Map<String, Map<String, dynamic>> groupedMap = {};

    for (var item in tempFiltered) {
      String key = item['particular'] ?? 'Unknown';

      if (!groupedMap.containsKey(key)) {
        String transferType = 'Unknown';
        if (item['jobRole'] == 'Store Manager') {
          transferType = 'Warehouse';
        } else if (item['transferToStaffType'] != null &&
            item['transferToStaffType'].toString().isNotEmpty) {
          transferType = item['transferToStaffType'];
        }

        groupedMap[key] = {
          'particular': item['particular'],
          'transferType': transferType,
          'coupons': <String, dynamic>{}
        };
      }

      String couponId = item['couponId'];
      int count = item['count'] ?? 0;
      groupedMap[key]!['coupons'][couponId] =
          (groupedMap[key]!['coupons'][couponId] ?? 0) + count;
    }

    // STEP 3: ASSIGN GROUPED RESULT
    filteredReportData = groupedMap.values.toList();
    notifyListeners();
  }

  ///coupon transfer pdf and excel
  Future<List<Map<String, dynamic>>> fetchCouponTransferRawData(
      String regionId) async {
    DateTime targetDate = selectedReportDate ?? DateTime.now();
    DateTime startDate =
        DateTime(targetDate.year, targetDate.month, targetDate.day);
    DateTime endDate =
        startDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
        .where('ADDED_BY_TYPE', isEqualTo: 'Cashier')
        .where('TRANSFER_STATUS', isEqualTo: 'Approved')
        .where('REGION_ID', isEqualTo: regionId)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .orderBy('ADDED_DATE', descending: true)
        .get();

    List<Map<String, dynamic>> result = [];

    for (var doc in snapshot.docs) {
      result.add(doc.data() as Map<String, dynamic>);
    }

    return result;
  }

  Future<String> fetchRegionName(String regionId) async {
    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('REGIONS') // 👈 your region collection name
          .where('REGION_ID', isEqualTo: regionId)
          .limit(1)
          .get();

      if (snapshot.docs.isNotEmpty) {
        return (snapshot.docs.first['REGION_NAME'] ?? regionId).toString();
      }
    } catch (e) {
      print("Region fetch error: $e");
    }

    return regionId; // fallback if not found
  }

  Future<Map<String, dynamic>> processCouponReport(String regionId) async {
    List<Map<String, dynamic>> rawData =
        await fetchCouponTransferRawData(regionId);

    String regionName = await fetchRegionName(regionId);

    Map<String, Map<String, int>> routeData = {};
    Map<String, Map<String, int>> executiveData = {};
    Set<String> couponTypes = {};

    for (var data in rawData) {
      /// SAFE ROUTE
      dynamic routeRaw = data['TRANSFER_TO_STAFF_ROUTE'];
      String route = '';

      if (routeRaw is String) {
        route = routeRaw;
      } else if (routeRaw is List && routeRaw.isNotEmpty) {
        route = routeRaw.first.toString();
      } else if (routeRaw != null) {
        route = routeRaw.toString();
      }

      /// STAFF TYPE
      String staffType = (data['TRANSFER_TO_STAFF_TYPE'] ?? '').toString();

      /// STAFF NAME
      String staffName = (data['TRANSFER_TO_STAFF_NAME'] ?? '').toString();

      /// COUPON LIST
      List<dynamic> coupons = (data['COUPONS'] as List?) ?? [];

      for (var coupon in coupons) {
        if (coupon is! Map) continue;

        String couponName = (coupon['couponName'] ?? '').toString();

        int qty = 0;

        if (coupon['quantity'] is int) {
          qty = coupon['quantity'];
        } else {
          qty = int.tryParse(coupon['quantity'].toString()) ?? 0;
        }

        couponTypes.add(couponName);

        /// ROUTE DATA
        if (staffType == "Driver" || staffType == "Salesman") {
          routeData.putIfAbsent(route, () => {});
          routeData[route]![couponName] =
              (routeData[route]![couponName] ?? 0) + qty;
        }

        /// EXECUTIVE DATA
        else if (staffType == "Sales Executive") {
          executiveData.putIfAbsent(staffName, () => {});
          executiveData[staffName]![couponName] =
              (executiveData[staffName]![couponName] ?? 0) + qty;
        }
      }
    }

    return {
      "regionName": regionName, // ✅ added
      "routes": routeData,
      "executives": executiveData,
      "couponTypes": couponTypes.toList()
    };
  }

  Future<void> generateRouteExecutiveCouponPDF(
    String regionId,
    String dateRangeStr,
  ) async {
    Map<String, dynamic> reportData = await processCouponReport(regionId);
    String regionName = reportData['regionName'] ?? regionId;
    Map<String, Map<String, int>> routes =
        Map<String, Map<String, int>>.from(reportData['routes'] ?? {});
    Map<String, Map<String, int>> executives =
        Map<String, Map<String, int>>.from(reportData['executives'] ?? {});
    List<String> couponTypes =
        List<String>.from(reportData['couponTypes'] ?? []);
    couponTypes.sort();

    final pdf = pw.Document();
    final boldFont = await PdfGoogleFonts.notoSansBold();
    final normalFont = await PdfGoogleFonts.notoSansRegular();

    PdfColor headerBg = PdfColor.fromInt(0xffAFDDF3);

    pw.Widget tableCell(String text, pw.Font font,
        {bool isBold = false, bool isCenter = true}) {
      return pw.Container(
        padding: const pw.EdgeInsets.all(6),
        alignment: isCenter ? pw.Alignment.center : pw.Alignment.centerLeft,
        child: pw.Text(
          text,
          style: pw.TextStyle(
            font: font,
            fontSize: 9,
            fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
          ),
        ),
      );
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.portrait.copyWith(
          marginLeft: 20,
          marginRight: 20,
          marginTop: 20,
          marginBottom: 20,
        ),
        build: (context) => [
          // Header box
          pw.Container(
            padding: const pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              color: headerBg,
              border: pw.Border.all(width: 1),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      "Route / Executive Coupon Report",
                      style: pw.TextStyle(font: boldFont, fontSize: 16),
                    ),
                    pw.Text(
                      "Region: $regionName",
                      style: pw.TextStyle(font: boldFont, fontSize: 12),
                    ),
                  ],
                ),
                pw.SizedBox(height: 5),
                pw.Text(
                  "Selected Date: $dateRangeStr",
                  style: pw.TextStyle(font: normalFont, fontSize: 10),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 20),

          // Route Wise Section Header
          pw.Text("Route-Wise Coupon Transfer Summary",
              style: pw.TextStyle(font: boldFont, fontSize: 12)),
          pw.SizedBox(height: 10),

          // Route Wise Table
          if (routes.isEmpty)
            pw.Text("No route data available for this range.",
                style: pw.TextStyle(font: normalFont, fontSize: 10))
          else
            pw.Table(
              border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
              children: [
                // Header Row
                pw.TableRow(
                  decoration: const pw.BoxDecoration(color: PdfColors.grey200),
                  children: [
                    tableCell("Sl", boldFont, isBold: true),
                    tableCell("Route Name / Code", boldFont,
                        isBold: true, isCenter: false),
                    ...couponTypes
                        .map((col) => tableCell(col, boldFont, isBold: true)),
                  ],
                ),
                // Data Rows
                ...routes.keys.toList().asMap().entries.map((entry) {
                  int idx = entry.key;
                  String routeKey = entry.value;
                  Map<String, int> routeCoupons = routes[routeKey] ?? {};
                  return pw.TableRow(
                    children: [
                      tableCell("${idx + 1}", normalFont),
                      tableCell(routeKey, normalFont, isCenter: false),
                      ...couponTypes.map((col) {
                        int qty = routeCoupons[col] ?? 0;
                        return tableCell("$qty", normalFont);
                      }),
                    ],
                  );
                }),
                // Total Row
                pw.TableRow(
                  decoration: const pw.BoxDecoration(color: PdfColors.grey100),
                  children: [
                    tableCell("", boldFont),
                    tableCell("TOTAL", boldFont, isBold: true, isCenter: false),
                    ...couponTypes.map((col) {
                      int colTotal = 0;
                      for (var routeKey in routes.keys) {
                        colTotal += routes[routeKey]![col] ?? 0;
                      }
                      return tableCell("$colTotal", boldFont, isBold: true);
                    }),
                  ],
                ),
              ],
            ),

          pw.SizedBox(height: 30),

          // Executive Wise Section Header
          pw.Text("Executive-Wise Coupon Transfer Summary",
              style: pw.TextStyle(font: boldFont, fontSize: 12)),
          pw.SizedBox(height: 10),

          // Executive Wise Table
          if (executives.isEmpty)
            pw.Text("No executive data available for this range.",
                style: pw.TextStyle(font: normalFont, fontSize: 10))
          else
            pw.Table(
              border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
              children: [
                // Header Row
                pw.TableRow(
                  decoration: const pw.BoxDecoration(color: PdfColors.grey200),
                  children: [
                    tableCell("Sl", boldFont, isBold: true),
                    tableCell("Executive Name", boldFont,
                        isBold: true, isCenter: false),
                    ...couponTypes
                        .map((col) => tableCell(col, boldFont, isBold: true)),
                  ],
                ),
                // Data Rows
                ...executives.keys.toList().asMap().entries.map((entry) {
                  int idx = entry.key;
                  String execKey = entry.value;
                  Map<String, int> execCoupons = executives[execKey] ?? {};
                  return pw.TableRow(
                    children: [
                      tableCell("${idx + 1}", normalFont),
                      tableCell(execKey, normalFont, isCenter: false),
                      ...couponTypes.map((col) {
                        int qty = execCoupons[col] ?? 0;
                        return tableCell("$qty", normalFont);
                      }),
                    ],
                  );
                }),
                // Total Row
                pw.TableRow(
                  decoration: const pw.BoxDecoration(color: PdfColors.grey100),
                  children: [
                    tableCell("", boldFont),
                    tableCell("TOTAL", boldFont, isBold: true, isCenter: false),
                    ...couponTypes.map((col) {
                      int colTotal = 0;
                      for (var execKey in executives.keys) {
                        colTotal += executives[execKey]![col] ?? 0;
                      }
                      return tableCell("$colTotal", boldFont, isBold: true);
                    }),
                  ],
                ),
              ],
            ),
        ],
      ),
    );

    final Uint8List bytes = await pdf.save();
    final String fileName =
        "Route_Executive_Coupon_Report_${DateTime.now().millisecondsSinceEpoch}.pdf";

    if (kIsWeb) {
      final blob = html.Blob([bytes], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.AnchorElement(href: url)
        ..setAttribute("download", fileName)
        ..click();
      html.Url.revokeObjectUrl(url);
    } else {
      final XFile xFile = XFile.fromData(
        bytes,
        name: fileName,
        mimeType: 'application/pdf',
      );
      await Share.shareXFiles([xFile]);
    }
  }

  Future<void> generateRouteExecutiveCouponExcel(
    String regionId,
    String dateRangeStr,
  ) async {
    Map<String, dynamic> reportData = await processCouponReport(regionId);
    String regionName = reportData['regionName'] ?? regionId;
    Map<String, Map<String, int>> routes =
        Map<String, Map<String, int>>.from(reportData['routes'] ?? {});
    Map<String, Map<String, int>> executives =
        Map<String, Map<String, int>>.from(reportData['executives'] ?? {});
    List<String> couponTypes =
        List<String>.from(reportData['couponTypes'] ?? []);
    couponTypes.sort();

    final workbook = xlsio.Workbook();

    // Sheet 1: Routes
    final sheet1 = workbook.worksheets[0];
    sheet1.name = "Route Wise Summary";
    int row = 1;

    sheet1.getRangeByIndex(row, 1)
      ..setText("Region : $regionName")
      ..cellStyle.bold = true;
    row++;
    sheet1.getRangeByIndex(row, 1)
      ..setText("Date Range : $dateRangeStr")
      ..cellStyle.bold = true;
    row += 2;

    int totalColumns = couponTypes.length + 2;
    final headerRange = sheet1.getRangeByIndex(row, 1, row, totalColumns);
    headerRange.merge();
    headerRange.setText("ROUTE WISE COUPON SUMMARY");
    headerRange.cellStyle.backColor = '#C5D9F1';
    headerRange.cellStyle.bold = true;
    headerRange.cellStyle.hAlign = xlsio.HAlignType.center;
    headerRange.cellStyle.vAlign = xlsio.VAlignType.center;
    headerRange.cellStyle.fontSize = 14;
    headerRange.cellStyle.borders.all.lineStyle = xlsio.LineStyle.medium;

    row += 2;
    int tableStartRow = row;

    sheet1.getRangeByIndex(row, 1)
      ..setText("Sl")
      ..cellStyle.bold = true
      ..cellStyle.hAlign = xlsio.HAlignType.center;
    sheet1.getRangeByIndex(row, 2)
      ..setText("Route Name / Code")
      ..cellStyle.bold = true
      ..cellStyle.hAlign = xlsio.HAlignType.center;
    for (int i = 0; i < couponTypes.length; i++) {
      final cell = sheet1.getRangeByIndex(row, i + 3);
      cell.setText(couponTypes[i]);
      cell.cellStyle.bold = true;
      cell.cellStyle.hAlign = xlsio.HAlignType.center;
    }
    row++;

    int sl = 1;
    for (var routeKey in routes.keys) {
      sheet1.getRangeByIndex(row, 1)
        ..setNumber(sl.toDouble())
        ..cellStyle.hAlign = xlsio.HAlignType.center;
      sheet1.getRangeByIndex(row, 2).setText(routeKey);

      Map<String, int> routeCoupons = routes[routeKey] ?? {};
      for (int i = 0; i < couponTypes.length; i++) {
        double count = (routeCoupons[couponTypes[i]] ?? 0).toDouble();
        sheet1.getRangeByIndex(row, i + 3)
          ..setNumber(count)
          ..cellStyle.hAlign = xlsio.HAlignType.center;
      }
      row++;
      sl++;
    }

    // Total row
    sheet1.getRangeByIndex(row, 2)
      ..setText("TOTAL")
      ..cellStyle.bold = true;
    for (int i = 0; i < couponTypes.length; i++) {
      int colTotal = 0;
      for (var routeKey in routes.keys) {
        colTotal += routes[routeKey]![couponTypes[i]] ?? 0;
      }
      sheet1.getRangeByIndex(row, i + 3)
        ..setNumber(colTotal.toDouble())
        ..cellStyle.bold = true
        ..cellStyle.hAlign = xlsio.HAlignType.center;
    }

    final fullTableRange =
        sheet1.getRangeByIndex(tableStartRow, 1, row, totalColumns);
    fullTableRange.cellStyle.borders.all.lineStyle = xlsio.LineStyle.thin;
    sheet1.getRangeByIndex(1, 1).columnWidth = 6;
    sheet1.getRangeByIndex(1, 2).columnWidth = 25;
    for (int i = 0; i < couponTypes.length; i++) {
      sheet1.getRangeByIndex(1, i + 3).columnWidth = 15;
    }

    // Sheet 2: Executives
    final sheet2 = workbook.worksheets.add();
    sheet2.name = "Executive Wise Summary";
    row = 1;

    sheet2.getRangeByIndex(row, 1)
      ..setText("Region : $regionName")
      ..cellStyle.bold = true;
    row++;
    sheet2.getRangeByIndex(row, 1)
      ..setText("Date Range : $dateRangeStr")
      ..cellStyle.bold = true;
    row += 2;

    final headerRange2 = sheet2.getRangeByIndex(row, 1, row, totalColumns);
    headerRange2.merge();
    headerRange2.setText("EXECUTIVE WISE COUPON SUMMARY");
    headerRange2.cellStyle.backColor = '#E2EFDA';
    headerRange2.cellStyle.bold = true;
    headerRange2.cellStyle.hAlign = xlsio.HAlignType.center;
    headerRange2.cellStyle.vAlign = xlsio.VAlignType.center;
    headerRange2.cellStyle.fontSize = 14;
    headerRange2.cellStyle.borders.all.lineStyle = xlsio.LineStyle.medium;

    row += 2;
    tableStartRow = row;

    sheet2.getRangeByIndex(row, 1)
      ..setText("Sl")
      ..cellStyle.bold = true
      ..cellStyle.hAlign = xlsio.HAlignType.center;
    sheet2.getRangeByIndex(row, 2)
      ..setText("Executive Name")
      ..cellStyle.bold = true
      ..cellStyle.hAlign = xlsio.HAlignType.center;
    for (int i = 0; i < couponTypes.length; i++) {
      final cell = sheet2.getRangeByIndex(row, i + 3);
      cell.setText(couponTypes[i]);
      cell.cellStyle.bold = true;
      cell.cellStyle.hAlign = xlsio.HAlignType.center;
    }
    row++;

    sl = 1;
    for (var execKey in executives.keys) {
      sheet2.getRangeByIndex(row, 1)
        ..setNumber(sl.toDouble())
        ..cellStyle.hAlign = xlsio.HAlignType.center;
      sheet2.getRangeByIndex(row, 2).setText(execKey);

      Map<String, int> execCoupons = executives[execKey] ?? {};
      for (int i = 0; i < couponTypes.length; i++) {
        double count = (execCoupons[couponTypes[i]] ?? 0).toDouble();
        sheet2.getRangeByIndex(row, i + 3)
          ..setNumber(count)
          ..cellStyle.hAlign = xlsio.HAlignType.center;
      }
      row++;
      sl++;
    }

    // Total row
    sheet2.getRangeByIndex(row, 2)
      ..setText("TOTAL")
      ..cellStyle.bold = true;
    for (int i = 0; i < couponTypes.length; i++) {
      int colTotal = 0;
      for (var execKey in executives.keys) {
        colTotal += executives[execKey]![couponTypes[i]] ?? 0;
      }
      sheet2.getRangeByIndex(row, i + 3)
        ..setNumber(colTotal.toDouble())
        ..cellStyle.bold = true
        ..cellStyle.hAlign = xlsio.HAlignType.center;
    }

    final fullTableRange2 =
        sheet2.getRangeByIndex(tableStartRow, 1, row, totalColumns);
    fullTableRange2.cellStyle.borders.all.lineStyle = xlsio.LineStyle.thin;
    sheet2.getRangeByIndex(1, 1).columnWidth = 6;
    sheet2.getRangeByIndex(1, 2).columnWidth = 25;
    for (int i = 0; i < couponTypes.length; i++) {
      sheet2.getRangeByIndex(1, i + 3).columnWidth = 15;
    }

    final List<int> bytes = workbook.saveAsStream();
    workbook.dispose();
    final String fileName =
        "Route_Executive_Coupon_Report_${DateTime.now().millisecondsSinceEpoch}.xlsx";

    if (kIsWeb) {
      final blob = html.Blob([bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.AnchorElement(href: url)
        ..setAttribute("download", fileName)
        ..click();
      html.Url.revokeObjectUrl(url);
    } else {
      final XFile xFile = XFile.fromData(
        Uint8List.fromList(bytes),
        name: fileName,
        mimeType:
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
      );
      await Share.shareXFiles([xFile]);
    }
  }

  Future<List<Map<String, dynamic>>> fetchCashierCouponStockReport(
      String cashierId, String regionId) async {
    await fetchAllStaff(regionId);

    List<Map<String, dynamic>> allCoupons = [];
    try {
      QuerySnapshot couponsSnapshot = await db.collection('COUPONS').get();
      for (var doc in couponsSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        allCoupons.add({
          'couponId': doc.id,
          'itemCode': data['ITEM_CODE'] ?? '',
          'description': data['NAME'] ?? 'N/A',
          'routeExecQty': 0,
          'cashierQty': 0,
          'total': 0,
        });
      }
    } catch (e) {
      print("Error fetching coupons list: $e");
    }

    Map<String, Map<String, dynamic>> reportMap = {
      for (var c in allCoupons) c['couponId']: c
    };

    try {
      final stocksQuery = await db
          .collection("STOCKS")
          .where("TYPE_ID", isEqualTo: cashierId)
          .where("TYPE", isEqualTo: "Cashier")
          .limit(1)
          .get();

      if (stocksQuery.docs.isNotEmpty) {
        String stockDocId = stocksQuery.docs.first.id;
        final productsSnapshot = await db
            .collection("STOCKS")
            .doc(stockDocId)
            .collection("PRODUCTS")
            .get();

        for (var productDoc in productsSnapshot.docs) {
          Map<String, dynamic> productData = productDoc.data();
          String couponId = productData['COUPON_ID'] ?? '';
          int stock = productData['STOCK'] ?? 0;
          if (couponId.isNotEmpty && reportMap.containsKey(couponId)) {
            reportMap[couponId]!['cashierQty'] = stock;
          }
        }
      }
    } catch (e) {
      print("Error fetching cashier stock for report: $e");
    }

    Set<String> routeAndExecDocIds = {};
    for (var staff in driverList) {
      if (staff.staffRouteId != null) {
        routeAndExecDocIds.addAll(staff.staffRouteId!);
      }
    }
    for (var staff in salesManList) {
      if (staff.staffRouteId != null) {
        routeAndExecDocIds.addAll(staff.staffRouteId!);
      }
    }
    for (var staff in salesExecutiveList) {
      routeAndExecDocIds.add(staff.staffId);
    }

    List<Future<QuerySnapshot>> futures = [];
    List<String> docIdsList = routeAndExecDocIds.toList();
    for (String docId in docIdsList) {
      if (docId.isEmpty) continue;
      futures.add(
        db.collection("STOCKS").doc(docId).collection("PRODUCTS").get(),
      );
    }

    try {
      List<QuerySnapshot> snapshots = await Future.wait(futures);
      for (var snapshot in snapshots) {
        for (var productDoc in snapshot.docs) {
          Map<String, dynamic> productData =
              productDoc.data() as Map<String, dynamic>;
          String couponId = productData['COUPON_ID'] ?? '';
          int stock = productData['STOCK'] ?? 0;
          if (couponId.isNotEmpty && reportMap.containsKey(couponId)) {
            reportMap[couponId]!['routeExecQty'] =
                (reportMap[couponId]!['routeExecQty'] as int) + stock;
          }
        }
      }
    } catch (e) {
      print("Error fetching route/exec stock: $e");
    }

    List<Map<String, dynamic>> resultList = [];
    for (var coupon in allCoupons) {
      String cid = coupon['couponId'];
      int cashierQty = reportMap[cid]!['cashierQty'] ?? 0;
      int routeExecQty = reportMap[cid]!['routeExecQty'] ?? 0;
      int total = cashierQty + routeExecQty;

      reportMap[cid]!['total'] = total;
      if (total > 0) {
        resultList.add(reportMap[cid]!);
      }
    }

    return resultList;
  }

  Future<void> downloadCashierCouponStockPDF(
    BuildContext context,
    String cashierId,
    String regionId,
  ) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    try {
      List<Map<String, dynamic>> reportItems =
          await fetchCashierCouponStockReport(cashierId, regionId);
      String regionName = await fetchRegionName(regionId);
      Navigator.pop(context);

      final pdf = pw.Document();
      final boldFont = await PdfGoogleFonts.notoSansBold();
      final normalFont = await PdfGoogleFonts.notoSansRegular();

      PdfColor headerBg = PdfColor.fromInt(0xffAFDDF3);

      pw.Widget tableCell(String text, pw.Font font,
          {bool isBold = false, bool isCenter = true}) {
        return pw.Container(
          padding: const pw.EdgeInsets.all(8),
          alignment: isCenter ? pw.Alignment.center : pw.Alignment.centerLeft,
          child: pw.Text(
            text,
            style: pw.TextStyle(
              font: font,
              fontSize: 10,
              fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
            ),
          ),
        );
      }

      int grandRouteExecTotal = 0;
      int grandCashierTotal = 0;
      int grandTotal = 0;

      for (var item in reportItems) {
        grandRouteExecTotal += (item['routeExecQty'] as int);
        grandCashierTotal += (item['cashierQty'] as int);
        grandTotal += (item['total'] as int);
      }

      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4.portrait,
          margin: const pw.EdgeInsets.all(24),
          build: (context) => [
            pw.Container(
              padding: const pw.EdgeInsets.all(12),
              decoration: pw.BoxDecoration(
                color: headerBg,
                border: pw.Border.all(width: 1),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        "Cashier Coupon Stock Report",
                        style: pw.TextStyle(font: boldFont, fontSize: 16),
                      ),
                      pw.Text(
                        "Region: $regionName",
                        style: pw.TextStyle(font: boldFont, fontSize: 12),
                      ),
                    ],
                  ),
                  pw.SizedBox(height: 5),
                  pw.Text(
                    "Date: ${DateFormat('dd-MM-yyyy HH:mm').format(DateTime.now())}",
                    style: pw.TextStyle(font: normalFont, fontSize: 10),
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 20),
            pw.Table(
              border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
              columnWidths: {
                0: const pw.FlexColumnWidth(1),
                1: const pw.FlexColumnWidth(2),
                2: const pw.FlexColumnWidth(4),
                3: const pw.FlexColumnWidth(3),
                4: const pw.FlexColumnWidth(3),
                5: const pw.FlexColumnWidth(2),
              },
              children: [
                pw.TableRow(
                  decoration: const pw.BoxDecoration(color: PdfColors.grey200),
                  children: [
                    tableCell("Sl.No", boldFont, isBold: true),
                    tableCell("Item Code", boldFont, isBold: true),
                    tableCell("Description", boldFont,
                        isBold: true, isCenter: false),
                    tableCell("Route & executive in hand", boldFont,
                        isBold: true),
                    tableCell("cashier in hand", boldFont, isBold: true),
                    tableCell("total", boldFont, isBold: true),
                  ],
                ),
                ...reportItems.asMap().entries.map((entry) {
                  int idx = entry.key;
                  var item = entry.value;
                  return pw.TableRow(
                    children: [
                      tableCell("${idx + 1}", normalFont),
                      tableCell(item['itemCode'] ?? 'N/A', normalFont),
                      tableCell(item['description'] ?? 'N/A', normalFont,
                          isCenter: false),
                      tableCell("${item['routeExecQty']}", normalFont),
                      tableCell("${item['cashierQty']}", normalFont),
                      tableCell("${item['total']}", normalFont),
                    ],
                  );
                }),
                pw.TableRow(
                  decoration: const pw.BoxDecoration(color: PdfColors.grey100),
                  children: [
                    tableCell("", boldFont),
                    tableCell("", boldFont),
                    tableCell("TOTAL", boldFont, isBold: true, isCenter: false),
                    tableCell("$grandRouteExecTotal", boldFont, isBold: true),
                    tableCell("$grandCashierTotal", boldFont, isBold: true),
                    tableCell("$grandTotal", boldFont, isBold: true),
                  ],
                ),
              ],
            ),
          ],
        ),
      );

      final Uint8List bytes = await pdf.save();
      final String fileName =
          "Cashier_Coupon_Stock_Report_${DateTime.now().millisecondsSinceEpoch}.pdf";

      if (kIsWeb) {
        final blob = html.Blob([bytes], 'application/pdf');
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);
      } else {
        final XFile xFile = XFile.fromData(
          bytes,
          name: fileName,
          mimeType: 'application/pdf',
        );
        await Share.shareXFiles([xFile]);
      }
    } catch (e) {
      Navigator.pop(context);
      print("Error generating Cashier Coupon Stock PDF: $e");
    }
  }

  Future<void> downloadCashierCouponStockExcel(
    BuildContext context,
    String cashierId,
    String regionId,
  ) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    try {
      List<Map<String, dynamic>> reportItems =
          await fetchCashierCouponStockReport(cashierId, regionId);
      String regionName = await fetchRegionName(regionId);
      Navigator.pop(context);

      final workbook = xlsio.Workbook();
      final sheet = workbook.worksheets[0];
      sheet.name = "Coupon Stock Report";

      int row = 1;
      sheet.getRangeByIndex(row, 1)
        ..setText("Region : $regionName")
        ..cellStyle.bold = true;
      row++;
      sheet.getRangeByIndex(row, 1)
        ..setText(
            "Date : ${DateFormat('dd-MM-yyyy HH:mm').format(DateTime.now())}")
        ..cellStyle.bold = true;
      row += 2;

      final headerRange = sheet.getRangeByIndex(row, 1, row, 6);
      headerRange.merge();
      headerRange.setText("Cashier Coupon Stock Report");
      headerRange.cellStyle.backColor = '#C5D9F1';
      headerRange.cellStyle.bold = true;
      headerRange.cellStyle.hAlign = xlsio.HAlignType.center;
      headerRange.cellStyle.vAlign = xlsio.VAlignType.center;
      headerRange.cellStyle.fontSize = 14;
      headerRange.cellStyle.borders.all.lineStyle = xlsio.LineStyle.medium;

      row += 2;
      int tableStartRow = row;

      sheet.getRangeByIndex(row, 1)
        ..setText("Sl.No")
        ..cellStyle.bold = true
        ..cellStyle.hAlign = xlsio.HAlignType.center;
      sheet.getRangeByIndex(row, 2)
        ..setText("Item Code")
        ..cellStyle.bold = true
        ..cellStyle.hAlign = xlsio.HAlignType.center;
      sheet.getRangeByIndex(row, 3)
        ..setText("Description")
        ..cellStyle.bold = true
        ..cellStyle.hAlign = xlsio.HAlignType.center;
      sheet.getRangeByIndex(row, 4)
        ..setText("Route & executive in hand")
        ..cellStyle.bold = true
        ..cellStyle.hAlign = xlsio.HAlignType.center;
      sheet.getRangeByIndex(row, 5)
        ..setText("cashier in hand")
        ..cellStyle.bold = true
        ..cellStyle.hAlign = xlsio.HAlignType.center;
      sheet.getRangeByIndex(row, 6)
        ..setText("total")
        ..cellStyle.bold = true
        ..cellStyle.hAlign = xlsio.HAlignType.center;
      row++;

      int sl = 1;
      int grandRouteExecTotal = 0;
      int grandCashierTotal = 0;
      int grandTotal = 0;

      for (var item in reportItems) {
        int rQty = item['routeExecQty'] as int;
        int cQty = item['cashierQty'] as int;
        int tot = item['total'] as int;

        grandRouteExecTotal += rQty;
        grandCashierTotal += cQty;
        grandTotal += tot;

        sheet.getRangeByIndex(row, 1)
          ..setNumber(sl.toDouble())
          ..cellStyle.hAlign = xlsio.HAlignType.center;
        sheet.getRangeByIndex(row, 2).setText(item['itemCode'] ?? 'N/A');
        sheet.getRangeByIndex(row, 3).setText(item['description'] ?? 'N/A');
        sheet.getRangeByIndex(row, 4)
          ..setNumber(rQty.toDouble())
          ..cellStyle.hAlign = xlsio.HAlignType.center;
        sheet.getRangeByIndex(row, 5)
          ..setNumber(cQty.toDouble())
          ..cellStyle.hAlign = xlsio.HAlignType.center;
        sheet.getRangeByIndex(row, 6)
          ..setNumber(tot.toDouble())
          ..cellStyle.hAlign = xlsio.HAlignType.center;

        row++;
        sl++;
      }

      sheet.getRangeByIndex(row, 3)
        ..setText("TOTAL")
        ..cellStyle.bold = true;
      sheet.getRangeByIndex(row, 4)
        ..setNumber(grandRouteExecTotal.toDouble())
        ..cellStyle.bold = true
        ..cellStyle.hAlign = xlsio.HAlignType.center;
      sheet.getRangeByIndex(row, 5)
        ..setNumber(grandCashierTotal.toDouble())
        ..cellStyle.bold = true
        ..cellStyle.hAlign = xlsio.HAlignType.center;
      sheet.getRangeByIndex(row, 6)
        ..setNumber(grandTotal.toDouble())
        ..cellStyle.bold = true
        ..cellStyle.hAlign = xlsio.HAlignType.center;

      final fullTableRange = sheet.getRangeByIndex(tableStartRow, 1, row, 6);
      fullTableRange.cellStyle.borders.all.lineStyle = xlsio.LineStyle.thin;

      sheet.getRangeByIndex(1, 1).columnWidth = 8;
      sheet.getRangeByIndex(1, 2).columnWidth = 15;
      sheet.getRangeByIndex(1, 3).columnWidth = 25;
      sheet.getRangeByIndex(1, 4).columnWidth = 25;
      sheet.getRangeByIndex(1, 5).columnWidth = 20;
      sheet.getRangeByIndex(1, 6).columnWidth = 15;

      final List<int> bytes = workbook.saveAsStream();
      workbook.dispose();
      final String fileName =
          "Cashier_Coupon_Stock_Report_${DateTime.now().millisecondsSinceEpoch}.xlsx";

      if (kIsWeb) {
        final blob = html.Blob([
          bytes
        ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);
      } else {
        final XFile xFile = XFile.fromData(
          Uint8List.fromList(bytes),
          name: fileName,
          mimeType:
              'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        await Share.shareXFiles([xFile]);
      }
    } catch (e) {
      Navigator.pop(context);
      print("Error generating Cashier Coupon Stock Excel: $e");
    }
  }

  Future<void> generateCouponDistributionExcel(
      String regionId, String dateRangeStr) async {
    String regionName = await fetchRegionName(regionId);

    List<String> couponColumns = [];
    if (selectedReportCoupon == 'All') {
      couponColumns =
          reportCouponList.map((c) => c['name'].toString()).toList();
    } else {
      var selectedCoupon = reportCouponList.firstWhere(
        (c) => c['couponId'] == selectedReportCoupon,
        orElse: () => {'name': 'Unknown'},
      );
      couponColumns = [selectedCoupon['name'].toString()];
    }
    couponColumns.sort();

    Map<String, int> columnTotals = {};
    for (var col in couponColumns) {
      columnTotals[col] = 0;
    }

    for (var reportItem in filteredReportData) {
      for (var col in couponColumns) {
        var coupon = reportCouponList.firstWhere(
          (c) => c['name'] == col,
          orElse: () => {'couponId': ''},
        );
        var couponId = coupon['couponId'];
        if (reportItem['coupons'] != null &&
            reportItem['coupons'][couponId] != null) {
          int count =
              int.tryParse(reportItem['coupons'][couponId].toString()) ?? 0;
          columnTotals[col] = columnTotals[col]! + count;
        }
      }
    }

    final workbook = xlsio.Workbook();
    final sheet = workbook.worksheets[0];

    int row = 1;

    // Header info
    sheet.getRangeByIndex(row, 1)
      ..setText("Region : $regionName")
      ..cellStyle.bold = true;
    row++;
    sheet.getRangeByIndex(row, 1)
      ..setText("Date Range : $dateRangeStr")
      ..cellStyle.bold = true;
    row += 2;

    int totalColumns = couponColumns.length + 3;

    final headerRange = sheet.getRangeByIndex(row, 1, row, totalColumns);
    headerRange.merge();
    headerRange.setText("COUPON TRANSFER REPORT");
    headerRange.cellStyle.backColor = '#C5D9F1';
    headerRange.cellStyle.bold = true;
    headerRange.cellStyle.hAlign = xlsio.HAlignType.center;
    headerRange.cellStyle.vAlign = xlsio.VAlignType.center;
    headerRange.cellStyle.fontSize = 14;
    headerRange.cellStyle.borders.all.lineStyle = xlsio.LineStyle.medium;

    row += 2;
    int tableStartRow = row;

    // Table headers
    sheet.getRangeByIndex(row, 1)
      ..setText("Sl")
      ..cellStyle.bold = true
      ..cellStyle.hAlign = xlsio.HAlignType.center;

    int colIdx = 2;
    sheet.getRangeByIndex(row, colIdx)
      ..setText("Transfer Type")
      ..cellStyle.bold = true
      ..cellStyle.hAlign = xlsio.HAlignType.center;
    colIdx++;

    sheet.getRangeByIndex(row, colIdx)
      ..setText("Staff Name")
      ..cellStyle.bold = true
      ..cellStyle.hAlign = xlsio.HAlignType.center;
    colIdx++;

    for (int i = 0; i < couponColumns.length; i++) {
      final cell = sheet.getRangeByIndex(row, colIdx + i);
      cell.setText(couponColumns[i]);
      cell.cellStyle.bold = true;
      cell.cellStyle.hAlign = xlsio.HAlignType.center;
    }

    row++;

    // Data rows
    int sl = 1;
    for (var reportItem in filteredReportData) {
      sheet.getRangeByIndex(row, 1)
        ..setNumber(sl.toDouble())
        ..cellStyle.hAlign = xlsio.HAlignType.center;

      int dataColIdx = 2;
      sheet
          .getRangeByIndex(row, dataColIdx)
          .setText(reportItem['transferType'] ?? 'N/A');
      dataColIdx++;

      sheet
          .getRangeByIndex(row, dataColIdx)
          .setText(reportItem['particular'] ?? 'N/A');
      dataColIdx++;

      for (int i = 0; i < couponColumns.length; i++) {
        var coupon = reportCouponList.firstWhere(
          (c) => c['name'] == couponColumns[i],
          orElse: () => {'couponId': ''},
        );
        var couponId = coupon['couponId'];
        double count = 0;
        if (reportItem['coupons'] != null &&
            reportItem['coupons'][couponId] != null) {
          count =
              double.tryParse(reportItem['coupons'][couponId].toString()) ?? 0;
        }
        sheet.getRangeByIndex(row, dataColIdx + i)
          ..setNumber(count)
          ..cellStyle.hAlign = xlsio.HAlignType.center;
      }
      row++;
      sl++;
    }

    // Total row
    int totalColIdx = 3;
    sheet.getRangeByIndex(row, totalColIdx)
      ..setText("TOTAL")
      ..cellStyle.bold = true;

    for (int i = 0; i < couponColumns.length; i++) {
      sheet.getRangeByIndex(row, totalColIdx + 1 + i)
        ..setNumber(columnTotals[couponColumns[i]]!.toDouble())
        ..cellStyle.bold = true
        ..cellStyle.hAlign = xlsio.HAlignType.center;
    }

    // Borders & widths
    final fullTableRange =
        sheet.getRangeByIndex(tableStartRow, 1, row, totalColumns);
    fullTableRange.cellStyle.borders.all.lineStyle = xlsio.LineStyle.thin;

    sheet.getRangeByIndex(1, 1).columnWidth = 6;
    int widthColIdx = 2;
    sheet.getRangeByIndex(1, widthColIdx).columnWidth = 15;
    widthColIdx++;
    sheet.getRangeByIndex(1, widthColIdx).columnWidth = 25;
    widthColIdx++;
    for (int i = 0; i < couponColumns.length; i++) {
      sheet.getRangeByIndex(1, widthColIdx + i).columnWidth = 15;
    }

    final List<int> bytes = workbook.saveAsStream();
    workbook.dispose();

    final String fileName =
        "Coupon_Transfer_Report_${DateTime.now().millisecondsSinceEpoch}.xlsx";
    final String mimeType =
        'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

    if (kIsWeb) {
      final blob = html.Blob([bytes], mimeType);
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.AnchorElement(href: url)
        ..setAttribute("download", fileName)
        ..click();
      html.Url.revokeObjectUrl(url);
    } else {
      final XFile xFile = XFile.fromData(
        Uint8List.fromList(bytes),
        name: fileName,
        mimeType: mimeType,
      );
      await Share.shareXFiles([xFile]);
    }
  }

  Future<void> generateCouponDistributionPDF(
    String regionId,
    String dateRangeStr,
  ) async {
    String regionName = await fetchRegionName(regionId);

    List<String> couponColumns = [];
    if (selectedReportCoupon == 'All') {
      couponColumns =
          reportCouponList.map((c) => c['name'].toString()).toList();
    } else {
      var selectedCoupon = reportCouponList.firstWhere(
        (c) => c['couponId'] == selectedReportCoupon,
        orElse: () => {'name': 'Unknown'},
      );
      couponColumns = [selectedCoupon['name'].toString()];
    }
    couponColumns.sort();

    Map<String, int> columnTotals = {};
    for (var col in couponColumns) {
      columnTotals[col] = 0;
    }

    for (var reportItem in filteredReportData) {
      for (var col in couponColumns) {
        var coupon = reportCouponList.firstWhere(
          (c) => c['name'] == col,
          orElse: () => {'couponId': ''},
        );
        var couponId = coupon['couponId'];
        if (reportItem['coupons'] != null &&
            reportItem['coupons'][couponId] != null) {
          int count =
              int.tryParse(reportItem['coupons'][couponId].toString()) ?? 0;
          columnTotals[col] = columnTotals[col]! + count;
        }
      }
    }

    final pdf = pw.Document();
    final boldFont = await PdfGoogleFonts.notoSansBold();
    final normalFont = await PdfGoogleFonts.notoSansRegular();

    PdfColor headerBg = PdfColor.fromInt(0xffAFDDF3);

    pw.Widget tableCell(String text, pw.Font font,
        {bool isBold = false, bool isCenter = true}) {
      return pw.Container(
        padding: const pw.EdgeInsets.all(6),
        alignment: isCenter ? pw.Alignment.center : pw.Alignment.centerLeft,
        child: pw.Text(
          text,
          style: pw.TextStyle(
            font: font,
            fontSize: 9,
            fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
          ),
        ),
      );
    }

    Map<int, pw.TableColumnWidth> buildColumnWidths() {
      Map<int, pw.TableColumnWidth> widths = {};
      widths[0] = const pw.FlexColumnWidth(1); // Sl
      widths[1] = const pw.FlexColumnWidth(2); // Transfer Type
      widths[2] = const pw.FlexColumnWidth(3); // Staff Name
      for (int i = 0; i < couponColumns.length; i++) {
        widths[i + 3] = const pw.FlexColumnWidth(2);
      }
      return widths;
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.portrait.copyWith(
          marginLeft: 20,
          marginRight: 20,
          marginTop: 20,
          marginBottom: 20,
        ),
        build: (context) => [
          // Header box
          pw.Container(
            padding: const pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              color: headerBg,
              border: pw.Border.all(width: 1),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      "Coupon Transfer Report",
                      style: pw.TextStyle(font: boldFont, fontSize: 16),
                    ),
                    pw.Text(
                      "Region: $regionName",
                      style: pw.TextStyle(font: boldFont, fontSize: 12),
                    ),
                  ],
                ),
                pw.SizedBox(height: 5),
                pw.Text(
                  "Selected Date: $dateRangeStr",
                  style: pw.TextStyle(font: normalFont, fontSize: 10),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 20),

          // Table
          pw.Table(
            border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
            columnWidths: buildColumnWidths(),
            children: [
              // Header Row
              pw.TableRow(
                decoration: const pw.BoxDecoration(color: PdfColors.grey200),
                children: [
                  tableCell("Sl", boldFont, isBold: true),
                  tableCell("Transfer Type", boldFont, isBold: true),
                  tableCell("Staff Name", boldFont,
                      isBold: true, isCenter: false),
                  ...couponColumns
                      .map((col) => tableCell(col, boldFont, isBold: true)),
                ],
              ),
              // Data Rows
              ...filteredReportData.asMap().entries.map((entry) {
                int idx = entry.key;
                var reportItem = entry.value;
                return pw.TableRow(
                  children: [
                    tableCell("${idx + 1}", normalFont),
                    tableCell(reportItem['transferType'] ?? 'N/A', normalFont),
                    tableCell(reportItem['particular'] ?? 'N/A', normalFont,
                        isCenter: false),
                    ...couponColumns.map((col) {
                      var coupon = reportCouponList.firstWhere(
                        (c) => c['name'] == col,
                        orElse: () => {'couponId': ''},
                      );
                      var couponId = coupon['couponId'];
                      String count = '0';
                      if (reportItem['coupons'] != null &&
                          reportItem['coupons'][couponId] != null) {
                        count = reportItem['coupons'][couponId].toString();
                      }
                      return tableCell(count, normalFont);
                    }),
                  ],
                );
              }),
              // Total Row
              pw.TableRow(
                decoration: const pw.BoxDecoration(color: PdfColors.grey100),
                children: [
                  tableCell("", boldFont),
                  tableCell("", boldFont),
                  tableCell("TOTAL", boldFont, isBold: true, isCenter: false),
                  ...couponColumns.map((col) => tableCell(
                      "${columnTotals[col]}", boldFont,
                      isBold: true)),
                ],
              ),
            ],
          ),
        ],
      ),
    );

    final Uint8List bytes = await pdf.save();
    final String fileName =
        "Coupon_Transfer_Report_${DateTime.now().millisecondsSinceEpoch}.pdf";

    if (kIsWeb) {
      final blob = html.Blob([bytes], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.AnchorElement(href: url)
        ..setAttribute("download", fileName)
        ..click();
      html.Url.revokeObjectUrl(url);
    } else {
      final XFile xFile = XFile.fromData(
        bytes,
        name: fileName,
        mimeType: 'application/pdf',
      );
      await Share.shareXFiles([xFile]);
    }
  }

  bool _isDownloadingPdf = false;

  bool get isDownloadingPdf => _isDownloadingPdf;

  Future<void> downloadCreditSheetAsPDF(
    BuildContext context,
    DateTime? fromDate,
    DateTime? toDate,
  ) async {
    // 🚫 Prevent multiple clicks
    if (_isDownloadingPdf) return;

    _isDownloadingPdf = true;
    notifyListeners();

    try {
      final pdf = pw.Document();

      final font = await PdfGoogleFonts.poppinsRegular();
      final boldFont = await PdfGoogleFonts.poppinsBold();

      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return [
              pw.Header(
                level: 0,
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text('Credit Sheet',
                        style: pw.TextStyle(font: boldFont, fontSize: 24)),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        fromDate != null
                            ? pw.Text(
                                'From: ${DateFormat('dd/MM/yyyy').format(fromDate)}',
                                style: pw.TextStyle(font: font, fontSize: 12),
                              )
                            : pw.Text(
                                'Filtered: Overall',
                                style: pw.TextStyle(font: font, fontSize: 12),
                              ),
                        if (toDate != null)
                          pw.Text(
                            'To: ${DateFormat('dd/MM/yyyy').format(toDate)}',
                            style: pw.TextStyle(font: font, fontSize: 12),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 20),
              pw.Table(
                border: pw.TableBorder.all(),
                columnWidths: {
                  0: const pw.FlexColumnWidth(1),
                  1: const pw.FlexColumnWidth(2),
                  2: const pw.FlexColumnWidth(5),
                  3: const pw.FlexColumnWidth(3),
                },
                children: [
                  pw.TableRow(
                    decoration:
                        const pw.BoxDecoration(color: PdfColors.grey300),
                    children: [
                      _pdfHeaderCell('SL NO', boldFont),
                      _pdfHeaderCell('ROUTE', boldFont),
                      _pdfHeaderCell('NAME', boldFont),
                      _pdfHeaderCell('AMOUNT', boldFont),
                    ],
                  ),
                  ...creditSheetList.asMap().entries.map((entry) {
                    int index = entry.key;
                    var item = entry.value;

                    return pw.TableRow(
                      children: [
                        _pdfDataCell((index + 1).toString(), font),
                        _pdfDataCell(item.routes, font),
                        _pdfDataCell(item.staffName.toUpperCase(), font),
                        _pdfDataCell(
                          item.amount > 0
                              ? 'AED ${item.amount.toStringAsFixed(2)}'
                              : 'AED -',
                          font,
                        ),
                      ],
                    );
                  }).toList(),
                ],
              ),
              pw.SizedBox(height: 10),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.end,
                children: [
                  pw.Text('Total: ',
                      style: pw.TextStyle(font: boldFont, fontSize: 16)),
                  pw.Text(
                    'AED ${getTotalCreditAmount().toStringAsFixed(2)}',
                    style: pw.TextStyle(font: boldFont, fontSize: 16),
                  ),
                ],
              ),
            ];
          },
        ),
      );

      final bytes = await pdf.save();

      // final blob = html.Blob([bytes], 'application/pdf');
      // final url = html.Url.createObjectUrlFromBlob(blob);
      //
      // final anchor = html.AnchorElement()
      //   ..href = url
      //   ..style.display = 'none'
      //   ..download =
      //       'Credit_Sheet_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.pdf';
      //
      // html.document.body?.children.add(anchor);
      // anchor.click();
      // html.document.body?.children.remove(anchor);
      // html.Url.revokeObjectUrl(url);
    } finally {
      _isDownloadingPdf = false;
      notifyListeners();
    }
  }

  pw.Widget _pdfHeaderCell(String text, pw.Font font) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(5),
      child: pw.Text(
        text,
        style: pw.TextStyle(font: font, fontWeight: pw.FontWeight.bold),
      ),
    );
  }

  pw.Widget _pdfDataCell(String text, pw.Font font) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(5),
      child: pw.Text(text, style: pw.TextStyle(font: font)),
    );
  }

  bool isDownloadingExcel = false;

  Future<void> downloadCreditSheetAsExcel(
    BuildContext context,
    DateTime? fromDate,
    DateTime? toDate,
  ) async {
    // 🚫 Prevent multiple downloads
    if (isDownloadingExcel) return;

    isDownloadingExcel = true;

    try {
      final excel = Excel.createExcel();
      final String sheetName = excel.getDefaultSheet()!;
      final Sheet sheetObject = excel[sheetName];

      int rowIndex = 0;

      sheetObject
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
          .value = 'Credit Sheet';
      rowIndex++;

      sheetObject
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
          .value = fromDate !=
              null
          ? 'From: ${DateFormat('dd/MM/yyyy').format(fromDate)}'
          : 'Filtered: Overall';
      rowIndex++;

      if (toDate != null) {
        sheetObject
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
            .value = 'To: ${DateFormat('dd/MM/yyyy').format(toDate)}';
        rowIndex++;
      }

      rowIndex++;

      final headers = ['SL NO', 'ROUTE', 'NAME', 'AMOUNT'];

      for (int col = 0; col < headers.length; col++) {
        sheetObject
            .cell(CellIndex.indexByColumnRow(
                columnIndex: col, rowIndex: rowIndex))
            .value = headers[col];
      }

      rowIndex++;

      for (int i = 0; i < creditSheetList.length; i++) {
        final item = creditSheetList[i];

        sheetObject
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
            .value = i + 1;

        sheetObject
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIndex))
            .value = item.routes;

        sheetObject
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIndex))
            .value = item.staffName.toUpperCase();

        sheetObject
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIndex))
            .value = item.amount;

        rowIndex++;
      }

      rowIndex++;

      sheetObject
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIndex))
          .value = 'Total';

      sheetObject
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIndex))
          .value = getTotalCreditAmount();

      final List<int>? fileBytes = excel.save();

      // if (fileBytes != null) {
      //   final blob = html.Blob(
      //     [Uint8List.fromList(fileBytes)],
      //     'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
      //   );
      //
      //   final url = html.Url.createObjectUrlFromBlob(blob);
      //
      //   final anchor = html.AnchorElement()
      //     ..href = url
      //     ..style.display = 'none'
      //     ..download =
      //         'Credit_Sheet_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx';
      //
      //   html.document.body?.children.add(anchor);
      //   anchor.click();
      //   html.document.body?.children.remove(anchor);
      //   html.Url.revokeObjectUrl(url);
      // }
    } finally {
      // ✅ Reset flag after finishing
      isDownloadingExcel = false;
    }
  }

  /// route tab , coupon book sale

  Future<void> generateCouponBookSaleExcel({
    required List<SalesReportModelForSe> reports,
    required String dateText,
    required String routeNumber,
  }) async {
    // 1️⃣ Extract Unique Coupons and Process Data
    final Set<String> uniqueCoupons = {};
    final Map<String, Map<String, int>> staffData = {};

    for (var report in reports) {
      final staffName =
          report.addedByName.isNotEmpty ? report.addedByName : "-";

      staffData.putIfAbsent(staffName, () => {});

      if (report.couponData.isNotEmpty) {
        final couponMap = Map<String, dynamic>.from(report.couponData);

        for (var entry in couponMap.entries) {
          final data = Map<String, dynamic>.from(entry.value);
          final name = (data['NAME'] ?? '').toString();
          final quantity = _toInt(data['QUANTITY']);

          if (name.isNotEmpty) {
            uniqueCoupons.add(name);
            staffData[staffName]![name] =
                (staffData[staffName]![name] ?? 0) + quantity;
          }
        }
      }
    }

    final sortedCoupons = uniqueCoupons.toList()..sort();

    // 2️⃣ Calculate Column Totals
    final Map<String, int> columnTotals = {};
    for (var coupon in sortedCoupons) {
      columnTotals[coupon] = 0;
    }

    int grandTotal = 0;

    staffData.forEach((staff, coupons) {
      coupons.forEach((coupon, count) {
        columnTotals[coupon] = (columnTotals[coupon] ?? 0) + count;
        grandTotal += count;
      });
    });

    // 3️⃣ Create Excel
    final excel = Excel.createExcel();
    final sheet = excel['Coupon Sale'];

    // Define Center Style
    final centerStyle = CellStyle(
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    int rowIndex = 0;

    // Header Title
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
      ..value = "RIVIERE MINERAL WATER"
      ..cellStyle = centerStyle;
    rowIndex++;

    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
      ..value = "Date: $dateText - Route: $routeNumber"
      ..cellStyle = centerStyle;
    rowIndex += 2;

    // Table Header Row
    int colIndex = 0;

    sheet.cell(
        CellIndex.indexByColumnRow(columnIndex: colIndex++, rowIndex: rowIndex))
      ..value = "Sl No"
      ..cellStyle = centerStyle;

    sheet.cell(
        CellIndex.indexByColumnRow(columnIndex: colIndex++, rowIndex: rowIndex))
      ..value = "Staff Name"
      ..cellStyle = centerStyle;

    for (var coupon in sortedCoupons) {
      sheet.cell(CellIndex.indexByColumnRow(
          columnIndex: colIndex++, rowIndex: rowIndex))
        ..value = _getInitials(coupon)
        ..cellStyle = centerStyle;
    }

    sheet.cell(
        CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: rowIndex))
      ..value = "Total"
      ..cellStyle = centerStyle;

    rowIndex++;

    // 4️⃣ Data Rows
    int slNo = 1;

    for (var entry in staffData.entries) {
      colIndex = 0;
      final staffName = entry.key;
      final coupons = entry.value;
      int staffTotal = 0;

      sheet.cell(CellIndex.indexByColumnRow(
          columnIndex: colIndex++, rowIndex: rowIndex))
        ..value = slNo++
        ..cellStyle = centerStyle;

      sheet.cell(CellIndex.indexByColumnRow(
          columnIndex: colIndex++, rowIndex: rowIndex))
        ..value = staffName
        ..cellStyle = centerStyle;

      for (var coupon in sortedCoupons) {
        final count = coupons[coupon] ?? 0;
        staffTotal += count;

        sheet.cell(CellIndex.indexByColumnRow(
            columnIndex: colIndex++, rowIndex: rowIndex))
          ..value = count == 0 ? "" : count
          ..cellStyle = centerStyle;
      }

      sheet.cell(
          CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: rowIndex))
        ..value = staffTotal
        ..cellStyle = centerStyle;

      rowIndex++;
    }

    // 5️⃣ Footer Row (Totals)
    colIndex = 0;

    sheet.cell(
        CellIndex.indexByColumnRow(columnIndex: colIndex++, rowIndex: rowIndex))
      ..value = ""
      ..cellStyle = centerStyle;

    sheet.cell(
        CellIndex.indexByColumnRow(columnIndex: colIndex++, rowIndex: rowIndex))
      ..value = "Total Coupon"
      ..cellStyle = centerStyle;

    for (var coupon in sortedCoupons) {
      sheet.cell(CellIndex.indexByColumnRow(
          columnIndex: colIndex++, rowIndex: rowIndex))
        ..value = columnTotals[coupon]
        ..cellStyle = centerStyle;
    }

    sheet.cell(
        CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: rowIndex))
      ..value = grandTotal
      ..cellStyle = centerStyle;

    // 6️⃣ Save / Download (Web)
    final fileBytes = excel.save();

    // final blob = html.Blob(
    //   [Uint8List.fromList(fileBytes!)],
    //   'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    // );

    // final url = html.Url.createObjectUrlFromBlob(blob);
    //
    // final anchor = html.AnchorElement()
    //   ..href = url
    //   ..style.display = 'none'
    //   ..download = 'Coupon_Sale_${dateText.replaceAll('/', '-')}.xlsx';
    //
    // html.document.body?.children.add(anchor);
    // anchor.click();
    // html.document.body?.children.remove(anchor);
    // html.Url.revokeObjectUrl(url);
  }

  int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  String _getInitials(String name) {
    if (name.trim().isEmpty) return "";
    return name.trim()[0].toUpperCase();
  }

  /// route tab , sales by coupon pdf & excel

  Future<void> downloadSaleByCouponPDF(
    Map<String, CouponReportModelNew> data,
    String dateText,
    String routeNumber,
  ) async {
    final pdf = pw.Document();
    final font = await PdfGoogleFonts.poppinsRegular();
    final fontBold = await PdfGoogleFonts.poppinsBold();

    final List<CouponReportModelNew> reportList = data.values.toList();

    int totalQty = 0;
    double totalAmount = 0.0;

    for (var item in reportList) {
      totalQty += item.couponCount;
      totalAmount += item.totalPrice;
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(20),
        build: (context) => [
          pw.Column(
            children: [
              pw.Text("RIVIERE MINERAL WATER",
                  style: pw.TextStyle(font: fontBold, fontSize: 18)),
              pw.SizedBox(height: 5),
              pw.Text("Coupon Sales Report (Leaf Wise)",
                  style: pw.TextStyle(font: fontBold, fontSize: 14)),
              pw.SizedBox(height: 5),
              pw.Text("Date: $dateText - Route: $routeNumber",
                  style: pw.TextStyle(font: font, fontSize: 12)),
              pw.SizedBox(height: 20),
              pw.Table(
                border: pw.TableBorder.all(width: 0.5),
                children: [
                  pw.TableRow(
                    decoration: pw.BoxDecoration(color: PdfColors.grey300),
                    children: [
                      _cell('Sl No', fontBold, align: pw.TextAlign.center),
                      _cell('Coupon Name', fontBold,
                          align: pw.TextAlign.center),
                      _cell('Unit Price', fontBold, align: pw.TextAlign.center),
                      _cell('Qty', fontBold, align: pw.TextAlign.center),
                      _cell('Total', fontBold, align: pw.TextAlign.center),
                    ],
                  ),
                  ...List.generate(reportList.length, (index) {
                    final item = reportList[index];
                    return pw.TableRow(
                      children: [
                        _cell('${index + 1}', font, align: pw.TextAlign.center),
                        _cell(item.couponName, font,
                            align: pw.TextAlign.center),
                        _cell(item.unitPrice.toStringAsFixed(2), font,
                            align: pw.TextAlign.center),
                        _cell('${item.couponCount}', font,
                            align: pw.TextAlign.center),
                        _cell(item.totalPrice.toStringAsFixed(2), font,
                            align: pw.TextAlign.center),
                      ],
                    );
                  }),
                  pw.TableRow(
                    decoration: pw.BoxDecoration(color: PdfColors.grey200),
                    children: [
                      _cell('', fontBold),
                      _cell('Total', fontBold, align: pw.TextAlign.center),
                      _cell('', fontBold),
                      _cell('$totalQty', fontBold, align: pw.TextAlign.center),
                      _cell(totalAmount.toStringAsFixed(2), fontBold,
                          align: pw.TextAlign.center),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );

    /// Convert PDF to bytes
    // Uint8List bytes = await pdf.save();

    /// === ===== ===== ==== ===== ======
    /// 🌐 WEB DOWNLOAD
    /// === ===== ===== ==== ===== ======
    // if (kIsWeb) {
    //   final blob = html.Blob([bytes], 'application/pdf');
    //   final url = html.Url.createObjectUrlFromBlob(blob);
    //
    //   final anchor = html.AnchorElement(href: url)
    //     ..setAttribute("download", "Coupon_Sales_Report_$routeNumber.pdf")
    //     ..click();
    //
    //   html.Url.revokeObjectUrl(url);
    //
    //   print("PDF Downloaded in Browser");
    // }

    /// ============================
    /// 📱 MOBILE SAVE
    /// ============================
    // else {
    //   final directory = await getApplicationDocumentsDirectory();
    //
    //   final file =
    //       File("${directory.path}/Coupon_Sales_Report_$routeNumber.pdf");
    //
    //   await file.writeAsBytes(bytes);
    //
    //   print("PDF Saved at: ${file.path}");
    // }
  }

  pw.Widget _cell(
    String text,
    pw.Font font, {
    pw.TextAlign align = pw.TextAlign.left,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(5),
      child: pw.Text(
        text,
        textAlign: align,
        style: pw.TextStyle(font: font, fontSize: 10),
      ),
    );
  }

  Future<void> downloadSaleByCouponExcel(
    Map<String, CouponReportModelNew> data,
    String dateText,
    String routeNumber,
  ) async {
    /// ================================
    /// CREATE EXCEL (WEB SAFE)
    /// ================================
    var excel = Excel.createExcel();

    // IMPORTANT:
    // Do NOT delete sheet
    // Do NOT rename sheet
    // Just use default sheet
    String sheetName = excel.getDefaultSheet() ?? "Sheet1";
    Sheet sheetObject = excel[sheetName];

    /// ================================
    /// STYLES
    /// ================================

    CellStyle titleStyle = CellStyle(
      bold: true,
      fontSize: 18,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    CellStyle subTitleStyle = CellStyle(
      bold: true,
      fontSize: 14,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    CellStyle headerStyle = CellStyle(
      bold: true,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    CellStyle boldStyle = CellStyle(
      bold: true,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    CellStyle centerStyle = CellStyle(
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    /// ================================
    /// TITLE SECTION
    /// ================================

    sheetObject.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("E1"),
      customValue: "RIVIERE MINERAL WATER",
    );
    sheetObject.cell(CellIndex.indexByString("A1")).cellStyle = titleStyle;

    sheetObject.merge(
      CellIndex.indexByString("A2"),
      CellIndex.indexByString("E2"),
      customValue: "",
    );
    sheetObject.cell(CellIndex.indexByString("A2")).cellStyle = subTitleStyle;

    sheetObject.merge(
      CellIndex.indexByString("A3"),
      CellIndex.indexByString("E3"),
      customValue: "Date: $dateText - Route: $routeNumber",
    );
    sheetObject.cell(CellIndex.indexByString("A3")).cellStyle =
        CellStyle(bold: true, horizontalAlign: HorizontalAlign.Left);

    sheetObject.appendRow(['']); // Empty Row

    /// ================================
    /// HEADERS
    /// ================================

    List<String> headers = [
      'Sl No',
      'Coupon Name',
      'Unit Price',
      'Qty',
      'Total'
    ];

    sheetObject.appendRow(headers);

    for (int i = 0; i < headers.length; i++) {
      var cell = sheetObject.cell(
        CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 4),
      );
      cell.cellStyle = headerStyle;
    }

    final List<CouponReportModelNew> reportList = data.values.toList();

    int totalQty = 0;
    double totalAmount = 0.0;

    for (int i = 0; i < reportList.length; i++) {
      var item = reportList[i];

      totalQty += item.couponCount;
      totalAmount += item.totalPrice;

      sheetObject.appendRow([
        (i + 1).toString(),
        item.couponName,
        item.unitPrice.toStringAsFixed(2),
        item.couponCount.toString(),
        item.totalPrice.toStringAsFixed(2),
      ]);

      int currentRow = 5 + i;

      for (int col = 0; col < 5; col++) {
        var cell = sheetObject.cell(
          CellIndex.indexByColumnRow(columnIndex: col, rowIndex: currentRow),
        );
        cell.cellStyle = centerStyle;
      }
    }

    sheetObject.appendRow([
      '',
      'Total',
      '',
      totalQty.toString(),
      totalAmount.toStringAsFixed(2),
    ]);

    int lastRowIndex = sheetObject.maxRows - 1;

    for (int i = 0; i < 5; i++) {
      var cell = sheetObject.cell(
        CellIndex.indexByColumnRow(columnIndex: i, rowIndex: lastRowIndex),
      );
      cell.cellStyle = boldStyle;
    }

    sheetObject.setColWidth(0, 8);
    sheetObject.setColWidth(1, 25);
    sheetObject.setColWidth(2, 15);
    sheetObject.setColWidth(3, 10);
    sheetObject.setColWidth(4, 15);

    var fileBytes = excel.save();

    if (fileBytes != null) {
      // if (kIsWeb) {
      //   final blob = html.Blob(
      //     [fileBytes],
      //     'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
      //   );
      //
      //   final url = html.Url.createObjectUrlFromBlob(blob);
      //
      //   html.AnchorElement(href: url)
      //     ..setAttribute("download", "Coupon_Sales_Report_$routeNumber.xlsx")
      //     ..click();
      //
      //   html.Url.revokeObjectUrl(url);
      //
      //   print("Excel Downloaded in Browser");
      // } else {
      //   final directory = await getApplicationDocumentsDirectory();
      //
      //   final file = File(
      //     "${directory.path}/Coupon_Sales_Report_$routeNumber.xlsx",
      //   );
      //
      //   await file.writeAsBytes(fileBytes);
      //
      //   print("Excel Saved at: ${file.path}");
      // }
    }
  }

  //
  // Future<void> prepareSalesByCashSummaryForScreen({
  //   String? staffName,
  //   List<String>? staffRoutes,
  //   String? fromWhere,
  //   String? staffId,
  // }) async {
  //   if (staffName != null) searchStaffName = staffName;
  //   if (staffRoutes != null) searchStaffRoute = staffRoutes;
  //
  //   try {
  //     final Map<String, Map<String, dynamic>> salesmanGroups = {};
  //
  //     void updateSalesmanData(
  //         String id, String name, String route, String field, double value) {
  //       if (!salesmanGroups.containsKey(id)) {
  //         salesmanGroups[id] = {
  //           'sl': salesmanGroups.length + 1,
  //           'name': name,
  //           'route': route,
  //           'CASH_SALE_QTY': 0.0,
  //           'CR_SALE_QTY': 0.0,
  //           'FREE': 0.0,
  //           'M_FOC': 0.0,
  //           'COUPON_FOC': 0.0,
  //           'COUPON_LEAF': 0.0,
  //           'TOTAL_BOTTLE': 0.0,
  //           'TOTAL_5GLN_CASH': 0.0,
  //           'BOTTLE_DEPOSIT': 0.0,
  //           'LOSS_CHARGE': 0.0,
  //           'COOLER_SALE': 0.0,
  //           'PUMP_AMNT': 0.0,
  //           'DISPENSER_AMNT': 0.0,
  //           'COUPON_BOOK_SALE': 0.0,
  //           'PET_TISSUE_AMNT': 0.0,
  //           'TOTAL_CASH_NO_VAT': 0.0,
  //           'VAT_COLLECTED': 0.0,
  //           'CARD_SALES': 0.0,
  //           'TOTAL_CASH': 0.0,
  //           'ROUND_OFF': 0.0,
  //           'EXCESS_SHORT': 0.0,
  //         };
  //       }
  //
  //       salesmanGroups[id]![field] =
  //           (salesmanGroups[id]![field] ?? 0.0) + value;
  //     }
  //
  //     // ================= PRELOAD STAFF =================
  //     List<SearchSalesmanDetailsModel> staffToProcess = [];
  //
  //     if (fromWhere == "SALES_EXECUTIVE" && staffId != null) {
  //       // Create a mock staff details object for the single executive
  //       final mockStaff = SearchSalesmanDetailsModel(staffId, staffId,
  //           searchStaffName, '', [], [], '', '', true, 0.0, '');
  //       staffToProcess = [mockStaff];
  //     } else {
  //       staffToProcess = isRouteReportSelected
  //           ? searchedSalesMansList
  //           : searchedSalesMansList.where((s) => s.isSelected).toList();
  //     }
  //
  //     for (var staff in staffToProcess) {
  //       final sid = staff.staffId;
  //       final sname = staff.staffName;
  //       final sroute = staff.routeNumber.isNotEmpty
  //           ? staff.routeNumber.first.toString()
  //           : '';
  //       updateSalesmanData(sid, sname, sroute, 'CASH_SALE_QTY', 0);
  //     }
  //
  //     // ================= PROCESS BILLS =================
  //
  //     todayBillsMap.forEach((billId, billData) {
  //       final String sid = (billData['ADDED_BY_ID'] ?? 'Unknown').toString();
  //       final String sname =
  //           (billData['ADDED_BY_NAME'] ?? billData['STAFF_NAME'] ?? 'Unknown')
  //               .toString();
  //       final String sroute = (billData['ROUTE_NUMBER'] ?? '').toString();
  //
  //       /// 🔥 FIXED PAYMENT TYPE HANDLING
  //       List<String> paymentList = [];
  //       final paymentTypeRaw = billData['PAYMENT_TYPE'];
  //
  //       if (paymentTypeRaw is List) {
  //         paymentList = List<String>.from(paymentTypeRaw);
  //       } else if (paymentTypeRaw is String) {
  //         paymentList = [paymentTypeRaw];
  //       }
  //
  //       bool isCash = paymentList.any((p) => p.toUpperCase() == 'CASH');
  //       bool isCredit = paymentList.any((p) => p.toUpperCase() == 'CREDIT');
  //       bool isCard = paymentList.any((p) => p.toUpperCase() == 'CARD');
  //
  //       final String billTaxCategory =
  //           (billData['TAX_CATEGORY'] ?? 'EXCLUDING').toString().toUpperCase();
  //
  //       final List<dynamic> couponDetailsList =
  //           (billData['COUPON_DETAILS'] as List?) ?? [];
  //
  //       double filled = (billData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toDouble();
  //
  //       double couponCount = couponDetailsList.fold(
  //           0.0,
  //           (sum, entry) =>
  //               sum +
  //               ((entry is Map ? (entry['redeemed_count'] ?? 0) : 0) as num)
  //                   .toDouble());
  //
  //       double foc = (billData['FOC_BOTTLES'] ?? 0).toDouble();
  //       double mfoc = (billData['M_FOC_BOTTLES'] ?? 0).toDouble();
  //
  //       if (isCash) {
  //         updateSalesmanData(
  //             sid, sname, sroute, 'CASH_SALE_QTY', filled - couponCount);
  //       }
  //
  //       if (isCredit) {
  //         updateSalesmanData(
  //             sid, sname, sroute, 'CR_SALE_QTY', filled - couponCount);
  //       }
  //
  //       updateSalesmanData(sid, sname, sroute, 'FREE', foc);
  //       updateSalesmanData(sid, sname, sroute, 'M_FOC', mfoc);
  //       updateSalesmanData(sid, sname, sroute, 'COUPON_LEAF', couponCount);
  //
  //       double vat = (billData['VAT_AMOUNT_TOTAL'] ?? 0).toDouble();
  //
  //       updateSalesmanData(sid, sname, sroute, 'VAT_COLLECTED', vat);
  //
  //       if (isCash) {
  //         updateSalesmanData(sid, sname, sroute, 'TOTAL_CASH',
  //             (billData['CASH'] ?? 0).toDouble());
  //
  //         // double cash5g = 0;
  //         //
  //         // if (billTaxCategory == 'INCLUDING') {
  //         //   cash5g =
  //         //       ((filled - couponCount) * (billData['CUSTOMER_PRICE'] ?? 0)) /
  //         //           1.05;
  //         // } else {
  //         //   cash5g = (filled - couponCount) * (billData['CUSTOMER_PRICE'] ?? 0);
  //         // }
  //         //
  //         // updateSalesmanData(sid, sname, sroute, 'TOTAL_5GLN_CASH', cash5g);
  //
  //
  //         double unitPrice =
  //         (billData['UNIT_PRICE'] ?? billData['CUSTOMER_PRICE'] ?? 0).toDouble();
  //
  //         double qty = filled - couponCount;
  //
  //         if (isCash) {
  //           updateSalesmanData(
  //               sid,
  //               sname,
  //               sroute,
  //               'TOTAL_5GLN_CASH',
  //               qty * unitPrice
  //           );
  //         }
  //       }
  //       if (isCard) {
  //         updateSalesmanData(
  //             sid, sname, sroute, 'CARD_SALES', filled - couponCount);
  //       }
  //
  //       // ============ PRODUCT CATEGORY SALES =============
  //
  //       if (billData['PRODUCTS'] is Map) {
  //         (billData['PRODUCTS'] as Map).forEach((key, product) {
  //           if (product is Map) {
  //             String name = (product['NAME'] ?? '').toString().toUpperCase();
  //
  //             double qty = (product['QUANTITY'] ?? 0).toDouble();
  //             double price = (product['PRICE'] ?? 0).toDouble();
  //
  //             if (name.contains('COOLER')) {
  //               updateSalesmanData(sid, sname, sroute, 'COOLER_SALE', qty);
  //             } else if (name.contains('PUMP')) {
  //               updateSalesmanData(sid, sname, sroute, 'PUMP_AMNT', qty);
  //             } else if (name.contains('DISPENSER')) {
  //               updateSalesmanData(sid, sname, sroute, 'DISPENSER_AMNT', qty);
  //             } else if (name.contains('COUPON BOOK')) {
  //               updateSalesmanData(sid, sname, sroute, 'COUPON_BOOK_SALE', qty);
  //             } else if (name.contains('PET') ||
  //                 name.contains('TISSUE') ||
  //                 name.contains('330ML')) {
  //               updateSalesmanData(sid, sname, sroute, 'PET_TISSUE_AMNT', qty);
  //             }
  //           }
  //         });
  //       }
  //       // ============ BOTTLE DEPOSIT =============
  //
  //       if (billData['FIVE_GALLON_BOTTLE'] is Map) {
  //         double depQty =
  //             (billData['FIVE_GALLON_BOTTLE']['DEPOSIT'] ?? 0).toDouble();
  //         double depPrice =
  //             (billData['FIVE_GALLON_BOTTLE']['DEPOSIT_PRICE'] ?? 0).toDouble();
  //
  //         updateSalesmanData(sid, sname, sroute, 'BOTTLE_DEPOSIT', depQty);
  //       }
  //     });
  //
  //     // ================= LOST ADJUSTMENTS =================
  //
  //     todayLostAdjustmentMap.forEach((id, data) {
  //       final sid = (data['ADDED_BY_ID'] ?? 'Unknown').toString();
  //       final sname = (data['ADDED_BY_NAME'] ?? 'Unknown').toString();
  //       final sroute = (data['ROUTE_NUMBER'] ?? '').toString();
  //
  //       updateSalesmanData(sid, sname, sroute, 'LOSS_CHARGE',
  //           (data['TOTAL_PRICE'] ?? 0).toDouble());
  //     });
  //
  //     // ================= FINALIZE TOTALS =================
  //
  //     salesByCashSummaryRows = [];
  //
  //     Map<String, double> totals = {
  //       'CASH_SALE_QTY': 0,
  //       'CR_SALE_QTY': 0,
  //       'FREE': 0,
  //       'M_FOC': 0,
  //       'COUPON_FOC': 0,
  //       'COUPON_LEAF': 0,
  //       'TOTAL_BOTTLE': 0,
  //       'TOTAL_5GLN_CASH': 0,
  //       'BOTTLE_DEPOSIT': 0,
  //       'LOSS_CHARGE': 0,
  //       'COOLER_SALE': 0,
  //       'PUMP_AMNT': 0,
  //       'DISPENSER_AMNT': 0,
  //       'COUPON_BOOK_SALE': 0,
  //       'PET_TISSUE_AMNT': 0,
  //       'TOTAL_CASH_NO_VAT': 0,
  //       'VAT_COLLECTED': 0,
  //       'CARD_SALES': 0,
  //       'TOTAL_CASH': 0,
  //     };
  //
  //     salesmanGroups.forEach((sid, data) {
  //       if (fromWhere == "SALES_EXECUTIVE" && staffId != null) {
  //         if (sid != staffId) return;
  //       } else if (!isRouteReportSelected &&
  //           searchStaffId.isNotEmpty &&
  //           searchStaffId != "All") {
  //         if (sid != searchStaffId) return;
  //       }
  //
  Future<void> prepareSalesByCashSummaryForScreen({
    String? staffName,
    List<String>? staffRoutes,
    String? fromWhere,
    String? staffId,
  }) async {
    if (staffName != null) searchStaffName = staffName;
    if (staffRoutes != null) searchStaffRoute = staffRoutes;

    try {
      Set<String> allProducts = {};
      todayBillsMap.forEach((billId, billData) {
        if (billData['PRODUCTS'] is Map) {
          (billData['PRODUCTS'] as Map).forEach((key, product) {
            if (product is Map) {
              String name =
                  (product['NAME'] ?? '').toString().toUpperCase().trim();
              final agreement = (product["AGREEMENT_TYPE"] ?? "").toString();
              final plan = (product["PLAN"] ?? "").toString();
              final category =
                  (product["CATEGORY"] ?? "").toString().toUpperCase();

              if (!(agreement == "NEW" ||
                  agreement == "EXTRA" ||
                  agreement == "NIL")) return;

              bool isFacility = category.toLowerCase() == "facility" ||
                  plan.toLowerCase() == "facility";
              if (isFacility) return;

              if (name.isNotEmpty) {
                allProducts.add(name);
              }
            }
          });
        }
      });
      List<String> sortedProductHeaders = allProducts.toList()..sort();
      salesByCashProductHeaders = sortedProductHeaders;

      final Map<String, Map<String, dynamic>> salesmanGroups = {};

      void updateSalesmanData(
          String id, String name, String route, String field, double value) {
        if (!salesmanGroups.containsKey(id)) {
          salesmanGroups[id] = {
            'sl': salesmanGroups.length + 1,
            'name': name,
            'route': route,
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
            'TOTAL_CASH': 0.0,
            'ROUND_OFF': 0.0,
            'EXCESS_SHORT': 0.0,
          };
          for (var prod in sortedProductHeaders) {
            salesmanGroups[id]!['${prod}_QTY'] = 0.0;
            salesmanGroups[id]!['${prod}_AMT'] = 0.0;
          }
        }

        salesmanGroups[id]![field] =
            (salesmanGroups[id]![field] ?? 0.0) + value;
      }

      // Determine the resolved staff ID to filter on when in staff view.
      String resolvedFilterId =
          staffId != null && staffId.isNotEmpty ? staffId : searchStaffId;
      if (!isRouteReportSelected &&
          resolvedFilterId.isNotEmpty &&
          resolvedFilterId != "All") {
        try {
          final staff = searchedSalesMansList.firstWhere(
            (item) =>
                item.staffId == resolvedFilterId ||
                item.docId == resolvedFilterId,
          );
          resolvedFilterId = staff.staffId;
        } catch (_) {}
      }

      /// ================= PRELOAD STAFF =================
      List<SearchSalesmanDetailsModel> staffToProcess = [];
      if (fromWhere == "SALES_EXECUTIVE" && staffId != null) {
        final mockStaff = SearchSalesmanDetailsModel(staffId, staffId,
            searchStaffName, '', [], [], '', '', true, 0.0, '');
        staffToProcess = [mockStaff];
      } else {
        if (!isRouteReportSelected &&
            resolvedFilterId.isNotEmpty &&
            resolvedFilterId != "All") {
          staffToProcess = searchedSalesMansList
              .where((s) =>
                  s.staffId == resolvedFilterId || s.docId == resolvedFilterId)
              .toList();
        } else {
          staffToProcess = isRouteReportSelected
              ? searchedSalesMansList
              : searchedSalesMansList.where((s) => s.isSelected).toList();
        }
      }

      for (var staff in staffToProcess) {
        final sid = staff.staffId;
        final sname = staff.staffName;
        final sroute = staff.routeNumber.isNotEmpty
            ? staff.routeNumber.first.toString()
            : '';

        updateSalesmanData(sid, sname, sroute, 'CASH_SALE_QTY', 0);
      }

      /// ================= PROCESS BILLS =================

      todayBillsMap.forEach((billId, billData) {
        final String sid = (billData['ADDED_BY_ID'] ?? 'Unknown').toString();
        final String sname =
            (billData['ADDED_BY_NAME'] ?? billData['STAFF_NAME'] ?? 'Unknown')
                .toString();
        final String sroute = (billData['ROUTE_NUMBER'] ?? '').toString();

        /// PAYMENT TYPE
        List<String> paymentList = [];
        final paymentTypeRaw = billData['PAYMENT_TYPE'];

        if (paymentTypeRaw is List) {
          paymentList = List<String>.from(paymentTypeRaw);
        } else if (paymentTypeRaw is String) {
          paymentList = [paymentTypeRaw];
        }

        bool isCash = paymentList.any((p) => p.toUpperCase() == 'CASH');
        bool isCredit = paymentList.any((p) => p.toUpperCase() == 'CREDIT');
        bool isCard = paymentList.any((p) => p.toUpperCase() == 'CARD');

        final List<dynamic> couponDetailsList =
            (billData['COUPON_DETAILS'] as List?) ?? [];

        double filled = (billData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toDouble();

        double couponCount = couponDetailsList.fold(
            0.0,
            (sum, entry) =>
                sum +
                ((entry is Map ? (entry['redeemed_count'] ?? 0) : 0) as num)
                    .toDouble());

        double foc = (billData['FOC_BOTTLES'] ?? 0).toDouble();
        double mfoc = (billData['M_FOC_BOTTLES'] ?? 0).toDouble();

        if (isCash) {
          updateSalesmanData(
              sid, sname, sroute, 'CASH_SALE_QTY', filled - couponCount);
          updateSalesmanData(
              sid,
              sname,
              sroute,
              'CASH_SALE_AMT',
              (filled - couponCount) *
                  (billData['UNIT_PRICE'] ?? billData['CUSTOMER_PRICE'] ?? 0.0)
                      .toDouble());
        }

        if (isCredit) {
          updateSalesmanData(
              sid, sname, sroute, 'CR_SALE_QTY', filled - couponCount);
          updateSalesmanData(
              sid,
              sname,
              sroute,
              'CR_SALE_AMT',
              (filled - couponCount) *
                  (billData['UNIT_PRICE'] ?? billData['CUSTOMER_PRICE'] ?? 0.0)
                      .toDouble());
        }

        updateSalesmanData(sid, sname, sroute, 'FREE_QTY', foc);
        updateSalesmanData(sid, sname, sroute, 'FREE_AMT', 0.0);

        updateSalesmanData(sid, sname, sroute, 'M_FOC_QTY', mfoc);
        updateSalesmanData(sid, sname, sroute, 'M_FOC_AMT', 0.0);

        updateSalesmanData(sid, sname, sroute, 'COUPON_LEAF_QTY', couponCount);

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
        updateSalesmanData(sid, sname, sroute, 'COUPON_LEAF_AMT', couponAmt);

        double customerPrice = (billData['CUSTOMER_PRICE'] ?? 0).toDouble();
        double unitPrice = (billData['UNIT_PRICE'] ?? customerPrice).toDouble();
        double qty = filled - couponCount;

        /// VAT collected from customer
        double vat = (customerPrice - unitPrice) * qty;

        updateSalesmanData(sid, sname, sroute, 'VAT_COLLECTED', vat);

        /// Total cash without VAT
        updateSalesmanData(
            sid, sname, sroute, 'TOTAL_CASH_NO_VAT', unitPrice * qty);

        double cashFromBill = (billData['CASH'] ?? 0).toDouble();
        if (cashFromBill > 0) {
          updateSalesmanData(sid, sname, sroute, 'TOTAL_CASH', cashFromBill);
        }

        if (isCash) {
          updateSalesmanData(
              sid, sname, sroute, 'TOTAL_5GLN_CASH', qty * unitPrice);
        }

        if (isCard) {
          updateSalesmanData(
              sid, sname, sroute, 'CARD_SALE_QTY', filled - couponCount);
          updateSalesmanData(
              sid, sname, sroute, 'CARD_SALE_AMT', qty * unitPrice);
        }

        /// PRODUCT CATEGORY SALES
        if (billData['PRODUCTS'] is Map) {
          (billData['PRODUCTS'] as Map).forEach((key, product) {
            if (product is Map) {
              String name =
                  (product['NAME'] ?? '').toString().toUpperCase().trim();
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

              if (name.isNotEmpty && qty > 0) {
                updateSalesmanData(sid, sname, sroute, '${name}_QTY', qty);
                updateSalesmanData(
                    sid, sname, sroute, '${name}_AMT', netAmount);
              }

              if (name.contains('MANUAL PUMP')) {
                updateSalesmanData(sid, sname, sroute, 'PUMP_AMNT', netAmount);
              } else if (name.contains('HOT & COOL DISPENSER')) {
                updateSalesmanData(
                    sid, sname, sroute, 'COOLER_SALE', netAmount);
              } else if (name.contains('MINI WATER DISPENSER')) {
                updateSalesmanData(
                    sid, sname, sroute, 'DISPENSER_AMNT', netAmount);
              } else if (name.contains('COUPON BOOK')) {
                double price = (product['PRICE'] ?? 0).toDouble();
                double lineAmount = vatAmount > 0 ? vatAmount : price * qty;
                updateSalesmanData(
                    sid, sname, sroute, 'COUPON_BOOK_SALE', lineAmount);
              } else if (category.contains('PET BOTTLE') ||
                  category.contains('TISSUE') ||
                  name.contains('330ML')) {
                updateSalesmanData(
                    sid, sname, sroute, 'PET_TISSUE_AMNT', netAmount);
              }
            }
          });
        }

        /// BOTTLE DEPOSIT
        if (billData['FIVE_GALLON_BOTTLE'] is Map) {
          double depQty =
              (billData['FIVE_GALLON_BOTTLE']['DEPOSIT'] ?? 0).toDouble();
          double depPrice =
              (billData['FIVE_GALLON_BOTTLE']['DEPOSIT_PRICE'] ?? 0).toDouble();
          updateSalesmanData(
              sid, sname, sroute, 'BOTTLE_DEPOSIT', depQty * depPrice);
        }
      });

      /// ================= LOST ADJUSTMENTS =================

      todayLostAdjustmentMap.forEach((id, data) {
        final sid = (data['ADDED_BY_ID'] ?? 'Unknown').toString();
        final sname = (data['ADDED_BY_NAME'] ?? 'Unknown').toString();
        final sroute = (data['ROUTE_NUMBER'] ?? '').toString();

        updateSalesmanData(sid, sname, sroute, 'LOSS_CHARGE',
            (data['TOTAL_PRICE'] ?? 0).toDouble());
      });

      /// ================= FINALIZE TOTALS =================

      salesByCashSummaryRows = [];

      DateTime startDate = DateTime(selectedCashierDateTime.year,
          selectedCashierDateTime.month, selectedCashierDateTime.day);
      DateTime endDate = DateTime(
          selectedCashierDateTime.year,
          selectedCashierDateTime.month,
          selectedCashierDateTime.day,
          23,
          59,
          59,
          999);

      final Set<String> validStaffIds =
          staffToProcess.map((s) => s.staffId).toSet();

      for (var sid in salesmanGroups.keys) {
        if (!validStaffIds.contains(sid)) continue;

        if (fromWhere == "SALES_EXECUTIVE" && staffId != null) {
          if (sid != staffId) continue;
        } else if (!isRouteReportSelected &&
            resolvedFilterId.isNotEmpty &&
            resolvedFilterId != "All") {
          if (sid != resolvedFilterId) continue;
        }

        var results = await Future.wait([
          db
              .collection("SHORTAGE_OR_EXCESS")
              .where("ADDED_BY_ID", isEqualTo: sid)
              .where("TYPE", isEqualTo: "Shortage")
              .where("APPROVAL_STATUS", whereIn: ["PENDING", 'REJECT'])
              .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
              .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
              .get(),
          db
              .collection("SHORTAGE_OR_EXCESS")
              .where("ADDED_BY_ID", isEqualTo: sid)
              .where("TYPE", isEqualTo: "COUPON_RECEIVED")
              .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
              .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
              .get(),
          db
              .collection("SERVICE_AGREEMENTS")
              .where("ADDED_BY_ID", isEqualTo: sid)
              .where("AGREEMENT_TYPE", isEqualTo: "RETURN")
              .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
              .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
              .get()
        ]);

        double shortage = 0;
        for (var doc in results[0].docs) {
          List<dynamic> prods = doc.data()["OTHER_PRODUCTS"] ?? [];
          for (var p in prods) {
            shortage += (p["PRICE"] ?? 0.0).toDouble() * (p["quantity"] ?? 0);
          }
        }

        double couponCash = 0;
        for (var doc in results[1].docs) {
          couponCash += (doc.data()["CASH"] ?? 0.0).toDouble();
        }

        double returnAmt = 0;
        for (var doc in results[2].docs) {
          returnAmt += (doc.data()["RETURN_AMOUNT"] ?? 0.0).toDouble();
        }

        salesmanGroups[sid]!['SHORTAGE_AMNT'] = shortage;
        salesmanGroups[sid]!['COUPON_REC_CASH'] = couponCash;
        salesmanGroups[sid]!['DEPOSIT_RETURN'] = returnAmt;
      }

      Map<String, double> totals = {
        'CASH_SALE_QTY': 0,
        'CASH_SALE_AMT': 0,
        'CARD_SALE_QTY': 0,
        'CARD_SALE_AMT': 0,
        'CR_SALE_QTY': 0,
        'CR_SALE_AMT': 0,
        'FREE_QTY': 0,
        'FREE_AMT': 0,
        'M_FOC_QTY': 0,
        'M_FOC_AMT': 0,
        'COUPON_FOC_QTY': 0,
        'COUPON_FOC_AMT': 0,
        'COUPON_LEAF_QTY': 0,
        'COUPON_LEAF_AMT': 0,
        'TOTAL_BOTTLE': 0,
        'TOTAL_5GLN_CASH': 0,
        'BOTTLE_DEPOSIT': 0,
        'LOSS_CHARGE': 0,
        'COOLER_SALE': 0,
        'PUMP_AMNT': 0,
        'DISPENSER_AMNT': 0,
        'COUPON_BOOK_SALE': 0,
        'PET_TISSUE_AMNT': 0,
        'TOTAL_CASH_NO_VAT': 0,
        'VAT_COLLECTED': 0,
        'TOTAL_CASH': 0,
      };

      for (var prod in sortedProductHeaders) {
        totals['${prod}_QTY'] = 0.0;
        totals['${prod}_AMT'] = 0.0;
      }

      salesmanGroups.forEach((sid, data) {
        if (fromWhere == "SALES_EXECUTIVE" && staffId != null) {
          if (sid != staffId) return;
        } else if (!isRouteReportSelected &&
            resolvedFilterId.isNotEmpty &&
            resolvedFilterId != "All") {
          if (sid != resolvedFilterId) return;
        }

        data['TOTAL_BOTTLE'] = data['CASH_SALE_QTY'] +
            data['CARD_SALE_QTY'] +
            data['CR_SALE_QTY'] +
            data['FREE_QTY'] +
            data['M_FOC_QTY'] +
            data['COUPON_FOC_QTY'] +
            data['COUPON_LEAF_QTY'];

        double totalCash = (data['TOTAL_CASH'] ?? 0.0).toDouble();
        double shortage = (data['SHORTAGE_AMNT'] ?? 0.0).toDouble();
        double couponCash = (data['COUPON_REC_CASH'] ?? 0.0).toDouble();
        double depReturn = (data['DEPOSIT_RETURN'] ?? 0.0).toDouble();

        data['LIQUID_CASH'] =
            (totalCash + couponCash + shortage) - depReturn.abs();

        salesByCashSummaryRows.add(data);

        totals.forEach((key, value) {
          totals[key] = value + (data[key] ?? 0.0);
        });
      });

      salesByCashSummaryTotals = totals;

      notifyListeners();
    } catch (e) {
      print("Error preparing Sales By Cash summary: $e");
    }
  }

  Future<void> downloadSalesByCashSummaryPDF({
    String? staffName,
    String? fromWhere,
    String? staffId,
    String? routeNumber,
    String? regionId,
  }) async {
    isSalesByCashPdfLoading = true;
    notifyListeners();
    try {
      DateTime now = selectedCashierDateTime;
      DateTime start = DateTime(now.year, now.month, now.day);
      DateTime end = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);

      String? effectiveStaffId = staffId;
      String? effectiveStaffName = staffName;

      if (staffId != null && !isRouteReportSelected) {
        if (fromWhere == "SALES_EXECUTIVE") {
          effectiveStaffId = staffId;
          effectiveStaffName = staffName;
        } else {
          effectiveStaffId = searchStaffId.isNotEmpty ? searchStaffId : staffId;
          effectiveStaffName =
              searchStaffName.isNotEmpty ? searchStaffName : staffName;
          try {
            final staff = searchedSalesMansList
                .cast<SearchSalesmanDetailsModel>()
                .firstWhere(
                  (item) =>
                      item.staffId == effectiveStaffId ||
                      item.docId == effectiveStaffId,
                );

            effectiveStaffId = staff.staffId;
            effectiveStaffName = staff.staffName;

            print("Staff Found:");
            print("staffId: ${staff.staffId}");
            print("docId: ${staff.staffName}");
            print("effectiveStaffId: $effectiveStaffId");
          } catch (e) {
            print("Staff not found for staffId: $staffId");
            print("Error: $e");
          }
        }
      }

      if (isRouteReportSelected && routeNumber != null && regionId != null) {
        await fetchTodayBillsToGlobalMapByRoute(
            routeNumber, regionId, start, end);
      } else if (!isRouteReportSelected && effectiveStaffId != null) {
        await fetchTodayBillsToGlobalMap(effectiveStaffId, start, end);
      }

      await prepareSalesByCashSummaryForScreen(
        staffName: effectiveStaffName ?? staffName,
        fromWhere: fromWhere,
        staffId: effectiveStaffId ?? staffId,
      );
      print("staff nameee " + staffName.toString());
      print("staff nameee " + searchStaffName.toString());
      if (salesByCashSummaryRows.isEmpty) {
        isSalesByCashPdfLoading = false;
        notifyListeners();
        return;
      }

      final service = SalesByCashSheetPdfService();
      await service.generateSalesByCashPDF(
        dateText: DateFormat('dd-MM-yyyy').format(selectedCashierDateTime),
        dataRows: salesByCashSummaryRows,
        columnTotals: salesByCashSummaryTotals,
        staffName: effectiveStaffName ?? staffName,
        fromWhere: fromWhere,
      );
    } catch (e) {
      print("Error exporting PDF: $e");
    } finally {
      isSalesByCashPdfLoading = false;
      notifyListeners();
    }
  }

  Future<void> downloadSalesByCashSummaryExcel({
    String? staffName,
    String? fromWhere,
    String? staffId,
    String? routeNumber,
    String? regionId,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'downloadSalesByCashSummaryExcel',
      customTag: fromWhere,
    );
    isSalesByCashExcelLoading = true;
    notifyListeners();
    try {
      DateTime now = selectedCashierDateTime;
      DateTime start = DateTime(now.year, now.month, now.day);
      DateTime end = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);

      String? effectiveStaffId = staffId;
      String? effectiveStaffName = staffName;

      if (staffId != null && !isRouteReportSelected) {
        if (fromWhere == "SALES_EXECUTIVE") {
          effectiveStaffId = staffId;
          effectiveStaffName = staffName;
        } else {
          effectiveStaffId = searchStaffId.isNotEmpty ? searchStaffId : staffId;
          effectiveStaffName =
              searchStaffName.isNotEmpty ? searchStaffName : staffName;
          try {
            final staff = searchedSalesMansList
                .cast<SearchSalesmanDetailsModel>()
                .firstWhere((item) =>
                    item.staffId == effectiveStaffId ||
                    item.docId == effectiveStaffId);
            effectiveStaffId = staff.staffId;
            effectiveStaffName = staff.staffName;
          } catch (_) {}
        }
      }

      if (isRouteReportSelected && routeNumber != null && regionId != null) {
        await fetchTodayBillsToGlobalMapByRoute(
            routeNumber, regionId, start, end);
      } else if (!isRouteReportSelected && effectiveStaffId != null) {
        await fetchTodayBillsToGlobalMap(effectiveStaffId, start, end);
      }

      await prepareSalesByCashSummaryForScreen(
        staffName: effectiveStaffName ?? staffName,
        fromWhere: fromWhere,
        staffId: effectiveStaffId ?? staffId,
      );
      if (salesByCashSummaryRows.isEmpty) {
        isSalesByCashExcelLoading = false;
        notifyListeners();
        return;
      }

      final service = SalesByCashSheetExcelService();
      await service.generateSalesByCashExcel(
        dateText: DateFormat('dd-MM-yyyy').format(selectedCashierDateTime),
        dataRows: salesByCashSummaryRows,
        columnTotals: salesByCashSummaryTotals,
        productHeaders: salesByCashProductHeaders,
        staffName: effectiveStaffName ?? staffName,
        fromWhere: fromWhere,
      );
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("Error exporting Excel: $e");
    } finally {
      session.end();
      isSalesByCashExcelLoading = false;
      notifyListeners();
    }
  }

  /// Coupon miss funtions.................

  Map<String, bool> couponReceivedEditDone = {};
  Map<String, int> couponReceivedQuantity = {};
  Future<void> saveCouponReceived({
    required BuildContext context,
    required CouponReportModelNew coupon,
    required String couponKey,
    required int receivedQty,
    required String staffName,
    required String staffId,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cashierName = prefs.getString('userName') ?? "Unknown";
      final cashierId = prefs.getString('userId') ?? "Unknown";
      String regionId = prefs.getString('regionId').toString();
      String region = prefs.getString('region').toString();
      notifyLoader(true);
      double waterPrice = 0.0;
      try {
        final priceDoc = await FirebaseFirestore.instance
            .collection('FIVE_GALLON_BOTTLE')
            .doc(region)
            .get();
        if (priceDoc.exists) {
          waterPrice = (priceDoc.data()?['WATER_PRICE'] ?? 0).toDouble();
        }
      } catch (e) {
        print('Water price fetch error: $e');
      }

      final int missingQty = coupon.couponCount - receivedQty;
      final double cashAmount = missingQty * waterPrice;
      final now = DateTime.now();
      final String docId = now.millisecondsSinceEpoch.toString();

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

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";

      print("Saving: $addedDate");

      DateTime fromMs = DateTime.fromMillisecondsSinceEpoch(
          ts.millisecondsSinceEpoch,
          isUtc: true);

      await FirebaseFirestore.instance.collection('BILLS').doc(docId).set({
        'TYPE': 'COUPON_RECEIVED',
        'COUPON_NAME': coupon.couponName,
        'COUPON_ID': coupon.couponId,
        'UNIT_PRICE': coupon.unitPrice,
        'RECEIVED_QUANTITY': receivedQty,
        'MISSING_QUANTITY': missingQty,
        'WATER_PRICE': waterPrice,
        'CASH': cashAmount,
        'PAYMENT_TYPE': 'CASH',
        'REGION_ID': regionId,
        'REGION': region,
        'STAFF_NAME': staffName,
        'STAFF_ID': staffId,
        'ADDED_BY_DESIGNATION': searchStaffType,
        'ROUTE_NUMBER':
            (searchStaffRoute != null && searchStaffRoute.isNotEmpty)
                ? searchStaffRoute[0].toString()
                : '',
        'CASHIER': cashierName,
        'CASHIER_ID': cashierId,
        'ADDED_DATE': addedDate,
        'ADDED_BY_DATE': addedDate,
      });

      couponReceivedEditDone[couponKey] = true;
      couponReceivedQuantity[couponKey] = receivedQty;

      notifyLoader(false);
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Received quantity saved successfully'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      notifyLoader(false);
      print('Save coupon received error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> fetchCouponReceivedData({
    required String staffId,
    required String cashierId,
    required DateTime startOfDay,
    required DateTime endOfDay,
  }) async {
    try {
      print("staffId.........." + staffId);
      print("cashierId.........." + cashierId);
      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
      String startOfDayStr = formatter.format(startOfDay);
      String endOfDayStr = formatter.format(endOfDay);
      couponReceivedEditDone.clear();
      couponReceivedQuantity.clear();

      final snap = await FirebaseFirestore.instance
          .collection('BILLS')
          .where('TYPE', isEqualTo: 'COUPON_RECEIVED')
          .where('STAFF_ID', isEqualTo: staffId)
          .where('CASHIER_ID', isEqualTo: cashierId)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDayStr)
          .where('ADDED_BY_DATE', isLessThan: endOfDayStr)
          .get();

      for (var doc in snap.docs) {
        final data = doc.data();
        final String couponName =
            (data['COUPON_NAME']?.toString() ?? '').toUpperCase();
        final double unitPrice = (data['UNIT_PRICE'] ?? 0).toDouble();
        final int receivedQty = (data['RECEIVED_QUANTITY'] ?? 0) as int;
        final String key = "${couponName}_${unitPrice.toStringAsFixed(2)}";
        couponReceivedEditDone[key] = true;
        couponReceivedQuantity[key] = receivedQty;
      }

      notifyListeners();
    } catch (e) {
      print('fetchCouponReceivedData error: $e');
    }
  }

  Future<void> fetchCouponReceivedDataRoute({
    required String routeNumber,
    required String regionId,
    required DateTime startOfDay,
    required DateTime endOfDay,
  }) async {
    try {
      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

      // ✅ Convert to String
      String startOfDayStr = formatter.format(startOfDay);
      String endOfDayStr = formatter.format(endOfDay);

      print("routeNumsdsdssdsdsber.........." + routeNumber);
      couponReceivedEditDone.clear();
      couponReceivedQuantity.clear();

      final snap = await FirebaseFirestore.instance
          .collection('BILLS')
          .where('TYPE', isEqualTo: 'COUPON_RECEIVED')
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('ADDED_BY_DESIGNATION', whereIn: ['Salesman', 'Driver'])
          .where('REGION_ID', isEqualTo: regionId)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDayStr)
          .where('ADDED_BY_DATE', isLessThan: endOfDayStr)
          .get();

      for (var doc in snap.docs) {
        final data = doc.data();
        final String couponName =
            (data['COUPON_NAME']?.toString() ?? '').toUpperCase();
        final double unitPrice = (data['UNIT_PRICE'] ?? 0).toDouble();
        final int receivedQty = (data['RECEIVED_QUANTITY'] ?? 0) as int;
        final String key = "${couponName}_${unitPrice.toStringAsFixed(2)}";
        couponReceivedEditDone[key] = true;
        couponReceivedQuantity[key] = receivedQty;
      }

      notifyListeners();
    } catch (e) {
      print('fetchCouponReceivedData error: $e');
    }
  }

  List<Map<String, dynamic>> couponReceivedList = [];

  Future<void> fetchCouponReceivedByStaff(
    String staffId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      couponReceivedList.clear();

      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
      String startStr = formatter.format(startDate);
      String endStr = formatter.format(endDate);

      final snap = await FirebaseFirestore.instance
          .collection('BILLS')
          .where('TYPE', isEqualTo: 'COUPON_RECEIVED')
          .where('STAFF_ID', isEqualTo: staffId)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
          .where('ADDED_BY_DATE', isLessThan: endStr)
          .get();

      for (var doc in snap.docs) {
        final data = doc.data();
        couponReceivedList.add({
          'customer name': '',
          'customer phone': '',
          'customer id': '',
          'products': [
            {
              'productName': 'Coupon Missing',
              'category': 'coupon_missing',
              'price': (data['WATER_PRICE'] ?? 0).toDouble(),
              'qty': (data['MISSING_QUANTITY'] ?? 0),
            }
          ],
          'by cash': (data['CASH'] ?? 0).toDouble(),
          'by card': 0.0,
          'by coupon': 0.0,
          'totalAmount': (data['CASH'] ?? 0).toDouble(),
          'time': data['ADDED_BY_DATE'] != null
              ? (data['ADDED_BY_DATE'] is Timestamp
                  ? (data['ADDED_BY_DATE'] as Timestamp).toDate()
                  : DateTime.tryParse(data['ADDED_BY_DATE'].toString()) ??
                      DateTime.now())
              : DateTime.now(),
          'WATER_PRICE': (data['WATER_PRICE'] ?? 0).toDouble(),
          'MISSING_QUANTITY': (data['MISSING_QUANTITY'] ?? 0),
          'CASH': (data['CASH'] ?? 0).toDouble(),
          'COUPON_NAME': data['COUPON_NAME'] ?? '',
        });
      }

      notifyListeners();
    } catch (e) {
      print('fetchCouponReceivedByStaff error: $e');
    }
  }

  Future<void> fetchCouponReceivedByRoute(
    String routeNumber,
    String regionId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

    // ✅ Convert to String
    String startDateStr = formatter.format(startDate);
    String endDateStr = formatter.format(endDate);

    try {
      couponReceivedList.clear();

      final snap = await FirebaseFirestore.instance
          .collection('BILLS')
          .where('TYPE', isEqualTo: 'COUPON_RECEIVED')
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('REGION_ID', isEqualTo: regionId)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
          .where('ADDED_BY_DATE', isLessThan: endDateStr)
          .get();

      for (var doc in snap.docs) {
        final data = doc.data();
        couponReceivedList.add({
          'customer name': '',
          'customer phone': '',
          'customer id': '',
          'products': [
            {
              'productName': 'Coupon Missing',
              'category': 'coupon_missing',
              'price': (data['WATER_PRICE'] ?? 0).toDouble(),
              'qty': (data['MISSING_QUANTITY'] ?? 0),
            }
          ],
          'by cash': (data['CASH'] ?? 0).toDouble(),
          'by card': 0.0,
          'by coupon': 0.0,
          'totalAmount': (data['CASH'] ?? 0).toDouble(),
          'time': data['ADDED_BY_DATE'] != null
              ? (data['ADDED_BY_DATE'] is Timestamp
                  ? (data['ADDED_BY_DATE'] as Timestamp).toDate()
                  : DateTime.tryParse(data['ADDED_BY_DATE'].toString()) ??
                      DateTime.now())
              : DateTime.now(),
          'WATER_PRICE': (data['WATER_PRICE'] ?? 0).toDouble(),
          'MISSING_QUANTITY': (data['MISSING_QUANTITY'] ?? 0),
          'CASH': (data['CASH'] ?? 0).toDouble(),
          'COUPON_NAME': data['COUPON_NAME'] ?? '',
        });
      }

      notifyListeners();
    } catch (e) {
      print('fetchCouponReceivedByStaff error: $e');
    }
  }

  /// =========================================================================
  /// REGION SALES REPORT CASH SHEET EXPORT
  /// =========================================================================
  List<Map<String, dynamic>> regionSalesCashSheetSummaryRows = [];
  Map<String, double> regionSalesCashSheetSummaryTotals = {};
  bool isRegionSalesCashSheetPdfLoading = false;
  bool isRegionSalesCashSheetExcelLoading = false;
  // old fucntion

  // Future<void> _prepareRegionSalesCashSheetSummaryData(
  //     BuildContext context, String regionId, String? selectedRoute) async {
  //   try {
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     String? cashierId = prefs.getString("userId");
  //
  //     final headDashPro = Provider.of<HeadCashierDashboardScreenProvider>(
  //         context,
  //         listen: false);
  //     DateTime start =
  //         headDashPro.startDateForRegionSalesReport ?? DateTime.now();
  //     DateTime end = headDashPro.endDateForRegionSalesReport ?? DateTime.now();
  //
  //     // start = DateTime(start.year, start.month, start.day, 0, 0, 0);
  //     // end = DateTime(end.year, end.month, end.day, 23, 59, 59, 999);
  //
  //     final startOfDay = "${start.year}-${start.month.toString().padLeft(2,'0')}-${start.day.toString().padLeft(2,'0')} 00:00:00";
  //     final endOfDay = "${end.year}-${end.month.toString().padLeft(2,'0')}-${end.day.toString().padLeft(2,'0')} 23:59:59";
  //
  //     var billsQuery = db
  //         .collection('BILLS')
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("SETTLED_BY", isEqualTo: cashierId)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
  //
  //     var lostQuery = db
  //         .collection('SERVICE_AGREEMENTS')
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("SETTLED_BY", isEqualTo: cashierId)
  //         .where("AGREEMENT_TYPE", isEqualTo: "LOST")
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
  //
  //     if (selectedRoute != null && selectedRoute.isNotEmpty && selectedRoute != "All") {
  //       billsQuery = billsQuery.where("ROUTE_NUMBER", isEqualTo: selectedRoute);
  //       lostQuery = lostQuery.where("ROUTE_NUMBER", isEqualTo: selectedRoute);
  //     }
  //
  //     if (selectedSalesExecutiveId.isNotEmpty && selectedSalesExecutiveId != "All") {
  //       billsQuery = billsQuery.where("ADDED_BY_ID", isEqualTo: selectedSalesExecutiveId);
  //       lostQuery = lostQuery.where("ADDED_BY_ID", isEqualTo: selectedSalesExecutiveId);
  //     }
  //
  //     final results = await Future.wait([billsQuery.get(), lostQuery.get()]);
  //
  //     QuerySnapshot<Map<String, dynamic>> billsSnapshot =
  //         results[0] as QuerySnapshot<Map<String, dynamic>>;
  //     QuerySnapshot<Map<String, dynamic>> lostSnapshot =
  //         results[1] as QuerySnapshot<Map<String, dynamic>>;
  //
  //     // We can't rely strictly on docs.isEmpty and routeList.isEmpty anymore because we pull routes from staff explicitly.
  //     // So we just proceed. If it's empty later, it will naturally return an empty list.
  //
  //     final Map<String, Map<String, dynamic>> salesmanGroups = {};
  //
  //     void updateSalesmanData(
  //         String id, String name, String route, String field, double value) {
  //       String uniqueId = "$route-$id";
  //
  //       if (!salesmanGroups.containsKey(uniqueId)) {
  //         salesmanGroups[uniqueId] = {
  //           'sl': salesmanGroups.length + 1,
  //           'name': name,
  //           'route': route,
  //           'CASH_SALE_QTY': 0.0,
  //           'CARD_SALE_QTY': 0.0,
  //           'CR_SALE_QTY': 0.0,
  //           'FREE': 0.0,
  //           'M_FOC': 0.0,
  //           'COUPON_FOC': 0.0,
  //           'COUPON_LEAF': 0.0,
  //           'TOTAL_BOTTLE': 0.0,
  //           'TOTAL_5GLN_CASH': 0.0,
  //           'BOTTLE_DEPOSIT': 0.0,
  //           'LOSS_CHARGE': 0.0,
  //           'COOLER_SALE': 0.0,
  //           'PUMP_AMNT': 0.0,
  //           'DISPENSER_AMNT': 0.0,
  //           'COUPON_BOOK_SALE': 0.0,
  //           'PET_TISSUE_AMNT': 0.0,
  //           'TOTAL_CASH_NO_VAT': 0.0,
  //           'VAT_COLLECTED': 0.0,
  //           'CARD_SALES': 0.0,
  //           'TOTAL_CASH': 0.0,
  //           'ROUND_OFF': 0.0,
  //           'EXCESS_SHORT': 0.0,
  //         };
  //       }
  //       salesmanGroups[uniqueId]![field] =
  //           (salesmanGroups[uniqueId]![field] ?? 0.0) + value;
  //     }
  //
  //     Map<String, String> executiveNames = {};
  //     Map<String, String> executiveIds = {};
  //
  //     try {
  //       final executivesSnapshot = await db
  //           .collection("STAFF_DETAILS")
  //           .where("STAFF_REGION_ID", isEqualTo: regionId)
  //           .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive")
  //           .get();
  //
  //       for (var doc in executivesSnapshot.docs) {
  //         final data = doc.data();
  //         final name = data['STAFF_NAME']?.toString() ?? '';
  //         final sid = data['STAFF_ID']?.toString() ?? '';
  //         final routes = data['STAFF_ROUTE'] ?? [];
  //
  //         if (routes is List) {
  //           for (var r in routes) {
  //             executiveNames[r.toString().trim()] = name;
  //             executiveIds[r.toString().trim()] = sid;
  //           }
  //         }
  //       }
  //     } catch (e) {
  //       print("Error fetching executives for region: $e");
  //     }
  //
  //     print("DEBUG Cash Sheet: selectedSalesExecutiveId = $selectedSalesExecutiveId");
  //     print("DEBUG Cash Sheet: executiveIds = $executiveIds");
  //
  //     for (var doc in billsSnapshot.docs) {
  //       final billData = doc.data();
  //       final String sroute = (billData['ROUTE_NUMBER'] ?? '').toString().trim();
  //
  //       final String originalId =
  //           (billData['ADDED_BY_ID'] ?? 'Unknown').toString();
  //       final String originalName =
  //           (billData['ADDED_BY_NAME'] ?? billData['STAFF_NAME'] ?? 'Unknown')
  //               .toString();
  //
  //       final String execId = executiveIds[sroute] ?? '';
  //       final String execName = executiveNames[sroute] ?? '';
  //
  //       String sid = execId.isNotEmpty ? execId : originalId;
  //       String sname = execName.isNotEmpty ? execName : originalName;
  //
  //       if (selectedSalesExecutiveId.isNotEmpty && selectedSalesExecutiveId != "All") {
  //         if (originalId == selectedSalesExecutiveId) {
  //           sid = originalId;
  //           sname = originalName;
  //         }
  //       }
  //
  //       print("DEBUG Cash Sheet Bill: sroute = $sroute, execId = $execId, originalId = $originalId, sid = $sid, selectedSalesExecutiveId = $selectedSalesExecutiveId");
  //
  //       if (selectedSalesExecutiveId.isNotEmpty && selectedSalesExecutiveId != "All" && sid != selectedSalesExecutiveId) {
  //         print("DEBUG Cash Sheet Bill skipped: sroute = $sroute");
  //         continue;
  //       }
  //
  //       final List<dynamic> paymentList = billData['PAYMENT_TYPE'] ?? [];
  //       final String billTaxCategory =
  //           (billData['TAX_CATEGORY'] ?? 'EXCLUDING').toString();
  //       final List<dynamic> couponDetailsList =
  //           (billData['COUPON_DETAILS'] as List<dynamic>?) ?? [];
  //
  //       bool isCash =
  //           paymentList.any((p) => p.toString().toUpperCase() == 'CASH');
  //       bool isCredit =
  //           paymentList.any((p) => p.toString().toUpperCase() == 'CREDIT');
  //       bool isCard =
  //           paymentList.any((p) => p.toString().toUpperCase() == 'CARD');
  //
  //       double filled = (billData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toDouble();
  //       double couponCount = couponDetailsList.fold(
  //           0.0,
  //           (sum, entry) =>
  //               sum +
  //               ((entry is Map ? (entry['redeemed_count'] ?? 0) : 0) as num)
  //                   .toDouble());
  //       double foc = (billData['FOC_BOTTLES'] ?? 0).toDouble();
  //       double mfoc = (billData['M_FOC_BOTTLES'] ?? 0).toDouble();
  //
  //       if (isCash)
  //         updateSalesmanData(sid, sname, sroute, 'CASH_SALE_QTY',
  //             (filled - couponCount).toDouble());
  //       if (isCard && execId.isNotEmpty)
  //         updateSalesmanData(sid, sname, sroute, 'CARD_SALE_QTY',
  //             (filled - couponCount).toDouble());
  //       if (isCredit)
  //         updateSalesmanData(sid, sname, sroute, 'CR_SALE_QTY',
  //             (filled - couponCount).toDouble());
  //
  //       updateSalesmanData(sid, sname, sroute, 'FREE', foc);
  //       updateSalesmanData(sid, sname, sroute, 'M_FOC', mfoc);
  //       updateSalesmanData(sid, sname, sroute, 'COUPON_LEAF', couponCount);
  //
  //       double vat = (billData['VAT_AMOUNT_TOTAL'] ?? 0).toDouble();
  //       updateSalesmanData(sid, sname, sroute, 'VAT_COLLECTED', vat);
  //
  //       if (isCash) {
  //         updateSalesmanData(sid, sname, sroute, 'TOTAL_CASH',
  //             (billData['CASH'] ?? 0).toDouble());
  //         double cash5g = 0;
  //         if (billTaxCategory == 'INCLUDING') {
  //           cash5g = ((filled - couponCount) *
  //               (billData['CUSTOMER_PRICE'] ?? 0) /
  //               1.05);
  //         } else {
  //           cash5g =
  //               ((filled - couponCount) * (billData['CUSTOMER_PRICE'] ?? 0));
  //         }
  //         updateSalesmanData(sid, sname, sroute, 'TOTAL_5GLN_CASH', cash5g);
  //       }
  //
  //       if (isCard && execId.isNotEmpty)
  //         updateSalesmanData(sid, sname, sroute, 'CARD_SALES',
  //             (filled - couponCount).toDouble());
  //
  //       if (billData['PRODUCTS'] != null && billData['PRODUCTS'] is Map) {
  //         (billData['PRODUCTS'] as Map).forEach((key, product) {
  //           if (product is Map) {
  //             String name = (product['NAME'] ?? '').toString().toUpperCase();
  //             double vatAmount =
  //                 (product['PRODUCT_VAT_AMOUNT_TOTAL'] ?? 0).toDouble();
  //             final category =
  //                 (product['CATEGORY'] ?? "").toString().toUpperCase();
  //
  //             if (name.contains('MANUAL PUMP'))
  //               updateSalesmanData(sid, sname, sroute, 'PUMP_AMNT', vatAmount);
  //             else if (name.contains('HOT & COOL DISPENSER'))
  //               updateSalesmanData(
  //                   sid, sname, sroute, 'COOLER_SALE', vatAmount);
  //             else if (name.contains('MINI WATER DISPENSER'))
  //               updateSalesmanData(
  //                   sid, sname, sroute, 'DISPENSER_AMNT', vatAmount);
  //             else if (name.contains('COUPON BOOK'))
  //               updateSalesmanData(
  //                   sid, sname, sroute, 'COUPON_BOOK_SALE', vatAmount);
  //             else if (category.contains('PET BOTTLE') ||
  //                 category.contains('TISSUE'))
  //               updateSalesmanData(
  //                   sid, sname, sroute, 'PET_TISSUE_AMNT', vatAmount);
  //           }
  //         });
  //       }
  //
  //       if (billData['COUPON_DATA'] != null && billData['COUPON_DATA'] is Map) {
  //         final couponDataMap = billData['COUPON_DATA'] as Map<String, dynamic>;
  //         couponDataMap.forEach((key, value) {
  //           if (value is Map) {
  //             final price = (value['PRICE'] ?? 0).toDouble();
  //             final qty = (value['QUANTITY'] ?? 0).toDouble();
  //             updateSalesmanData(
  //                 sid, sname, sroute, 'COUPON_BOOK_SALE', price * qty);
  //           }
  //         });
  //       }
  //
  //       if (billData['FIVE_GALLON_BOTTLE'] != null &&
  //           billData['FIVE_GALLON_BOTTLE'] is Map) {
  //         final agreementType = (billData['AGREEMENT_TYPE'] ?? "").toString();
  //         if (agreementType == "NEW" || agreementType == "EXTRA") {
  //           double depQty =
  //               (billData['FIVE_GALLON_BOTTLE']['DEPOSIT'] ?? 0).toDouble();
  //           double depPrice =
  //               (billData['FIVE_GALLON_BOTTLE']['DEPOSIT_PRICE'] ?? 0)
  //                   .toDouble();
  //           updateSalesmanData(
  //               sid, sname, sroute, 'BOTTLE_DEPOSIT', depQty * depPrice);
  //         }
  //       }
  //     }
  //
  //     for (var doc in lostSnapshot.docs) {
  //       final data = doc.data();
  //       final String sroute = (data['ROUTE_NUMBER'] ?? '').toString().trim();
  //
  //       final String originalId = (data['ADDED_BY_ID'] ?? 'Unknown').toString();
  //       final String originalName =
  //           (data['ADDED_BY_NAME'] ?? 'Unknown').toString();
  //
  //       final String execId = executiveIds[sroute] ?? '';
  //       final String execName = executiveNames[sroute] ?? '';
  //
  //       String sid = execId.isNotEmpty ? execId : originalId;
  //       String sname = execName.isNotEmpty ? execName : originalName;
  //
  //       if (selectedSalesExecutiveId.isNotEmpty && selectedSalesExecutiveId != "All") {
  //         if (originalId == selectedSalesExecutiveId) {
  //           sid = originalId;
  //           sname = originalName;
  //         }
  //       }
  //
  //       if (selectedSalesExecutiveId.isNotEmpty && selectedSalesExecutiveId != "All" && sid != selectedSalesExecutiveId) {
  //         continue;
  //       }
  //
  //       updateSalesmanData(sid, sname, sroute, 'LOSS_CHARGE',
  //           (data['TOTAL_PRICE'] ?? 0).toDouble());
  //     }
  //
  //     // Post-populate missing routes so they still show up if no bills existed
  //     // Post-populate missing routes so they still show up if no bills existed
  //     Future<void> _populateMissingRoute(String r) async {
  //       bool hasRoute = salesmanGroups.keys.any((key) => key.startsWith("${r.trim()}-"));
  //       if (!hasRoute) {
  //         String sname = executiveNames[r.trim()] ?? '';
  //         String sid = executiveIds[r.trim()] ?? '';
  //
  //         if (selectedSalesExecutiveId.isNotEmpty && selectedSalesExecutiveId != "All" && sid != selectedSalesExecutiveId) {
  //           return;
  //         }
  //
  //         updateSalesmanData(sid, sname, r.trim(), 'CASH_SALE_QTY', 0);
  //       }
  //     }
  //
  //     if (selectedRoute == null || selectedRoute.isEmpty || selectedRoute == "All") {
  //       final List<String> availableRoutes = headDashPro.routeList.isNotEmpty
  //           ? headDashPro.routeList
  //           : executiveNames.keys.toList();
  //       for (var route in availableRoutes) {
  //         await _populateMissingRoute(route.trim());
  //       }
  //     } else {
  //       await _populateMissingRoute(selectedRoute.trim());
  //     }
  //
  //     regionSalesCashSheetSummaryRows = [];
  //     regionSalesCashSheetSummaryTotals = {
  //       'CASH_SALE_QTY': 0,
  //       'CARD_SALE_QTY': 0,
  //       'CR_SALE_QTY': 0,
  //       'FREE': 0,
  //       'M_FOC': 0,
  //       'COUPON_FOC': 0,
  //       'COUPON_LEAF': 0,
  //       'TOTAL_BOTTLE': 0,
  //       'TOTAL_5GLN_CASH': 0,
  //       'BOTTLE_DEPOSIT': 0,
  //       'LOSS_CHARGE': 0,
  //       'COOLER_SALE': 0,
  //       'PUMP_AMNT': 0,
  //       'DISPENSER_AMNT': 0,
  //       'COUPON_BOOK_SALE': 0,
  //       'PET_TISSUE_AMNT': 0,
  //       'TOTAL_CASH_NO_VAT': 0,
  //       'VAT_COLLECTED': 0,
  //       'CARD_SALES': 0,
  //       'TOTAL_CASH': 0,
  //     };
  //
  //     salesmanGroups.forEach((uid, data) {
  //       data['TOTAL_BOTTLE'] = data['CASH_SALE_QTY'] +
  //           data['CARD_SALE_QTY'] +
  //           data['CR_SALE_QTY'] +
  //           data['FREE'] +
  //           data['M_FOC'] +
  //           data['COUPON_FOC'] +
  //           data['COUPON_LEAF'];
  //       data['TOTAL_CASH_NO_VAT'] = data['TOTAL_CASH'] - data['VAT_COLLECTED'];
  //       data['LIQUID_CASH'] = data['TOTAL_CASH'];
  //
  //       regionSalesCashSheetSummaryRows.add(data);
  //       regionSalesCashSheetSummaryTotals.forEach((key, value) {
  //         regionSalesCashSheetSummaryTotals[key] = value + (data[key] ?? 0.0);
  //       });
  //     });
  //
  //     // Sort rows by route number
  //     regionSalesCashSheetSummaryRows.sort((a, b) {
  //       String routeA = (a['route'] ?? '').toString();
  //       String routeB = (b['route'] ?? '').toString();
  //       return routeA.compareTo(routeB);
  //     });
  //
  //     // Reassign serial numbers after sorting
  //     for (int i = 0; i < regionSalesCashSheetSummaryRows.length; i++) {
  //       regionSalesCashSheetSummaryRows[i]['sl'] = i + 1;
  //     }
  //   } catch (e) {
  //     print("Error preparing Region Sales Cash Sheet summary: $e");
  //   }
  // }
  /// function changed into backend

  Future<void> _prepareRegionSalesCashSheetSummaryData(
      BuildContext context, String regionId, String? selectedRoute) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? cashierId = prefs.getString("userId");

      final headDashPro = Provider.of<HeadCashierDashboardScreenProvider>(
          context,
          listen: false);
      DateTime start =
          headDashPro.startDateForRegionSalesReport ?? DateTime.now();
      DateTime end = headDashPro.endDateForRegionSalesReport ?? DateTime.now();

      String startDateStr = start.toIso8601String();
      String endDateStr = end.toIso8601String();

      // Convert available routes list to comma-separated string
      String routeListParam = headDashPro.routeList.join(',');

      // API Call to Node.js backend
      // Replace YOUR_BACKEND_URL with your actual server base URL (e.g. http://10.0.2.2:8080 or cloud run URL)
      final uri = Uri.parse(
        "$backendUrl/api/region-sales-cash-sheet-summary",
      ).replace(
        queryParameters: {
          "regionId": regionId,
          "cashierId": cashierId ?? "",
          "startDate": startDateStr,
          "endDate": endDateStr,
          if (selectedRoute != null && selectedRoute.isNotEmpty)
            "selectedRoute": selectedRoute,
          if (selectedSalesExecutiveId != null &&
              selectedSalesExecutiveId.isNotEmpty)
            "selectedSalesExecutiveId": selectedSalesExecutiveId,
          if (routeListParam.isNotEmpty) "routeList": routeListParam,
        },
      );

      final response = await http.get(uri);
      if (response.statusCode != 200) {
        throw Exception("Failed to fetch Cash Sheet Summary: ${response.body}");
      }

      final Map<String, dynamic> responseData = json.decode(response.body);
      if (responseData['success'] != true) {
        throw Exception(
            "API returned success false: ${responseData['message']}");
      }

      final data = responseData['data'] as Map<String, dynamic>;

      // Map JSON rows back to Dart list of Maps
      final List<dynamic> rawRows = data['dataRows'] ?? [];
      final Map<String, dynamic> rawTotals = data['columnTotals'] ?? {};

      regionSalesCashSheetSummaryRows = rawRows.map((row) {
        final Map<String, dynamic> rowMap = Map<String, dynamic>.from(row);
        final double val = ((rowMap['EXCESS_SHORT'] ?? 0.0) as num).toDouble();
        if (val > 0) {
          rowMap['EXCESS'] = val;
          rowMap['SHORTAGE'] = 0.0;
        } else if (val < 0) {
          rowMap['EXCESS'] = 0.0;
          rowMap['SHORTAGE'] = val.abs();
        } else {
          rowMap['EXCESS'] = 0.0;
          rowMap['SHORTAGE'] = 0.0;
        }
        return rowMap;
      }).toList();

      // Convert rawTotals to Map<String, double>
      regionSalesCashSheetSummaryTotals = rawTotals.map(
        (key, value) => MapEntry(key, (value as num).toDouble()),
      );

      double totalExcess = 0.0;
      double totalShortage = 0.0;
      for (var row in regionSalesCashSheetSummaryRows) {
        totalExcess += (row['EXCESS'] ?? 0.0) as double;
        totalShortage += (row['SHORTAGE'] ?? 0.0) as double;
      }
      regionSalesCashSheetSummaryTotals['EXCESS'] = totalExcess;
      regionSalesCashSheetSummaryTotals['SHORTAGE'] = totalShortage;

      // If you also need to display or store executiveRows:
      // regionSalesCashSheetExecutiveRows = List<Map<String, dynamic>>.from(data['executiveRows'] ?? []);
    } catch (e, stackTrace) {
      print("Error preparing Region Sales Cash Sheet summary: $e");
      print(stackTrace);
      rethrow;
    }
  }

  Future<void> downloadRegionSalesReportCashSheetPDF(BuildContext context,
      {required String regionId, String? selectedRoute}) async {
    isRegionSalesCashSheetPdfLoading = true;
    notifyListeners();
    try {
      await _prepareRegionSalesCashSheetSummaryData(
          context, regionId, selectedRoute);
      if (regionSalesCashSheetSummaryRows.isEmpty) return;

      final headDashPro = Provider.of<HeadCashierDashboardScreenProvider>(
          context,
          listen: false);
      DateTime start =
          headDashPro.startDateForRegionSalesReport ?? DateTime.now();
      DateTime end = headDashPro.endDateForRegionSalesReport ?? DateTime.now();
      String dateText =
          "${DateFormat('dd/MM/yyyy').format(start)} - ${DateFormat('dd/MM/yyyy').format(end)}";

      final service = RegionSalesReportCashSheetPdfService();
      await service.generateRegionSalesReportCashSheetPDF(
        dateText: dateText,
        dataRows: regionSalesCashSheetSummaryRows,
        columnTotals: regionSalesCashSheetSummaryTotals,
      );
    } catch (e) {
      print('Error downloading Region Sales Cash Sheet PDF: $e');
    } finally {
      isRegionSalesCashSheetPdfLoading = false;
      notifyListeners();
    }
  }

  Future<void> downloadRegionSalesReportCashSheetExcel(BuildContext context,
      {required String regionId, String? selectedRoute}) async {
    isRegionSalesCashSheetExcelLoading = true;
    notifyListeners();
    try {
      await _prepareRegionSalesCashSheetSummaryData(
          context, regionId, selectedRoute);
      if (regionSalesCashSheetSummaryRows.isEmpty) return;
      final headDashPro = Provider.of<HeadCashierDashboardScreenProvider>(
          context,
          listen: false);
      DateTime start =
          headDashPro.startDateForRegionSalesReport ?? DateTime.now();
      DateTime end = headDashPro.endDateForRegionSalesReport ?? DateTime.now();
      String dateText =
          "${DateFormat('dd/MM/yyyy').format(start)} - ${DateFormat('dd/MM/yyyy').format(end)}";
      final service = RegionSalesReportCashSheetExcelService();
      await service.generateRegionSalesReportCashSheetExcel(
        dateText: dateText,
        dataRows: regionSalesCashSheetSummaryRows,
        columnTotals: regionSalesCashSheetSummaryTotals,
      );
    } catch (e) {
      print('Error downloading Region Sales Cash Sheet Excel: $e');
    } finally {
      isRegionSalesCashSheetExcelLoading = false;
      notifyListeners();
    }
  }

  /// fetch sales executive
  List<StaffModel> RegionsalesExecutiveList = [];
  String selectedSalesExecutiveId = "";

  void setSelectedSalesExecutiveId(String id) {
    selectedSalesExecutiveId = id;
    notifyListeners();
  }

  String selectedRegionId = "All";

  Future<void> fetchSalesExecutive(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSalesExecutive',
    );
    print("🔥 [HC Telemetry] fetchSalesExecutive started (regionId=$regionId)");
    try {
      Query query = db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive");

      if (regionId != "All") {
        query = query.where("STAFF_REGION_ID", isEqualTo: regionId);
      }

      session.trackQuery(
          'STAFF_DETAILS', 'jobRole: Sales Executive, regionId: $regionId');
      final querySnapshot = await query.get();

      RegionsalesExecutiveList.clear();

      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final staff = StaffModel.fromJson(data);

        if (staff.staffId.isNotEmpty && staff.staffName.isNotEmpty) {
          RegionsalesExecutiveList.add(staff);
        }
      }

      print(
          "✅ [HC Telemetry] fetchSalesExecutive completed: ${RegionsalesExecutiveList.length} Sales Executives");
      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint("❌ [HC Telemetry] Error fetching sales executive: $e");
    } finally {
      session.end();
    }
  }

  /// The Card Cash trasnfer ....................

  final TextEditingController cashExcessAmountCt = TextEditingController();
  final TextEditingController cardExcessAmountCt = TextEditingController();
  double cashExcessTransferAmount = 0.0;
  double cardExcessTransferAmount = 0.0;

  void validateAndSetCashExcess(String value, BuildContext context) {
    final entered = double.tryParse(value.trim());
    final double maxCash = totalSalesByCashAmount + couponReceivedCash;

    if (entered != null && entered > maxCash) {
      cashExcessAmountCt.clear();
      cashExcessTransferAmount = 0.0;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Amount cannot exceed receivable cash: ${maxCash.toStringAsFixed(2)} AED",
          ),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      cashExcessTransferAmount = entered ?? 0.0;
    }
    notifyListeners();
  }

  void validateAndSetCardExcess(String value, BuildContext context) {
    final entered = double.tryParse(value.trim());
    final double maxCard = totalSalesByCardAmount;

    if (entered != null && entered > maxCard) {
      cardExcessAmountCt.clear();
      cardExcessTransferAmount = 0.0;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              "Amount cannot exceed receivable card: ${maxCard.toStringAsFixed(2)} AED"),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      cardExcessTransferAmount = entered ?? 0.0;
    }
    notifyListeners();
  }

  Future<bool> submitCashExcessToCard(
    DateTime selectedDate,
    SearchRouteAndSEModel? item,
  ) async {
    if (cashExcessTransferAmount <= 0) return false;
    final prefs = await SharedPreferences.getInstance();
    final cashierName = prefs.getString('userName') ?? "Unknown";
    final cashierId = prefs.getString('userId') ?? "Unknown";
    final cashierPhone = prefs.getString('phoneNumber') ?? "Unknown";

    try {
      final String docId = DateTime.now().millisecondsSinceEpoch.toString();
      await db.collection('BILLS').doc(docId).set({
        'DOC_ID': docId,
        'ADDED_BY_ID': searchStaffId,
        'ADDED_BY_DATE': Timestamp.fromDate(selectedDate),
        'TYPE': 'EXCESS_TRANSFER',
        'FROM_TYPE': 'CASH',
        'TO_TYPE': 'CARD',
        'TRANSFER_AMOUNT': cashExcessTransferAmount,
        'STATUS': 'COMPLETED',
        'ROUTE_NUMBER':
            (item?.routeNumber != null && item!.routeNumber.isNotEmpty)
                ? int.tryParse(item!.routeNumber.first.toString()) ?? 0
                : 0,
        'REGION': item?.region,
        'REGION_ID': item?.regionId,
        'SEARCH_TYPE': item?.searchType,
        'CASHIER': cashierName,
        'CASHIER_ID': cashierId,
        'CASHIER_PHONE': cashierPhone,
        'STAFF_NAME': searchStaffName,
        'STAFF_ID': searchStaffId,
        'STAFF_PHONE': searchStaffPhone,
        'STAFF_JOB_ROLE': searchStaffType,
      });

      totalSalesByCashAmount -= cashExcessTransferAmount;
      totalSalesByCardAmount += cashExcessTransferAmount;

      if (cashierSalesReportAmountList.length > 3) {
        cashierSalesReportAmountList[2] =
            totalSalesByCashAmount + couponReceivedCash;
        cashierSalesReportAmountList[3] = totalSalesByCardAmount;
      }

      cashExcessTransferAmount = 0.0;
      cashExcessAmountCt.clear();

      notifyListeners();
      return true;
    } catch (e) {
      debugPrint("submitCashExcessToCard error: $e");
      return false;
    }
  }

  Future<bool> submitCardExcessToCash(
    DateTime selectedDate,
    SearchRouteAndSEModel? item,
  ) async {
    if (cardExcessTransferAmount <= 0) return false;
    final prefs = await SharedPreferences.getInstance();
    final cashierName = prefs.getString('userName') ?? "Unknown";
    final cashierId = prefs.getString('userId') ?? "Unknown";
    final cashierPhone = prefs.getString('phoneNumber') ?? "Unknown";
    try {
      final String docId = DateTime.now().millisecondsSinceEpoch.toString();
      await db.collection('BILLS').doc(docId).set({
        'DOC_ID': docId,
        'ADDED_BY_ID': searchStaffId,
        'ADDED_BY_DATE': Timestamp.fromDate(selectedDate),
        'TYPE': 'EXCESS_TRANSFER',
        'FROM_TYPE': 'CARD',
        'TO_TYPE': 'CASH',
        'TRANSFER_AMOUNT': cardExcessTransferAmount,
        'STATUS': 'COMPLETED',
        'ROUTE_NUMBER':
            (item?.routeNumber != null && item!.routeNumber.isNotEmpty)
                ? int.tryParse(item!.routeNumber.first.toString()) ?? 0
                : 0,
        'REGION': item?.region,
        'REGION_ID': item?.regionId,
        'SEARCH_TYPE': item?.searchType,
        'CASHIER': cashierName,
        'CASHIER_ID': cashierId,
        'CASHIER_PHONE': cashierPhone,
        'STAFF_NAME': searchStaffName,
        'STAFF_ID': searchStaffId,
        'STAFF_PHONE': searchStaffPhone,
        'STAFF_JOB_ROLE': searchStaffType,
      });

      totalSalesByCardAmount -= cardExcessTransferAmount;
      totalSalesByCashAmount += cardExcessTransferAmount;

      if (cashierSalesReportAmountList.length > 3) {
        cashierSalesReportAmountList[2] =
            totalSalesByCashAmount + couponReceivedCash;
        cashierSalesReportAmountList[3] = totalSalesByCardAmount;
      }

      cardExcessTransferAmount = 0.0;
      cardExcessAmountCt.clear();

      notifyListeners();
      return true;
    } catch (e) {
      debugPrint("submitCardExcessToCash error: $e");
      return false;
    }
  }
}
