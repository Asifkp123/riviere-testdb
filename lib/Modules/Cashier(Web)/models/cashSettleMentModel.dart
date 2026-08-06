import 'package:cloud_firestore/cloud_firestore.dart';

class CashierSettlement {
  String docId;
  double creditLimit;
  List<dynamic> routeNumber;
  String region;
  String regionId;
  String searchType;
  DateTime addedDate;
  String addedTime;
  String cashier;
  String cashierId;
  String cashierPhone;
  String salesman;
  double penalty;
  double companyAdjustment;
  double cashReceived;
  double credit;
  double salesByCredit;
  double salesByOfflineCoupon;
  double salesByOnlineCoupon;
  double salesByCash;
  double salesByCard;
  String documentId;
  double salesByCashCount;
  double salesByCardCount;
  double salesByCreditCount;
  double PenaltyCount;
  double pendingAmount;
  double totalSalesAmount;
  double receivableAmount;
  final num? salesByCouponAmount;
  final num? salesByCouponCount;
  final num? depositReturnedAmount;
  final num? depositReturnedCount;
  final num? shortageAmount;
  final num? shortageCount;
  final num? couponBookSaleAmount;
  final num? couponBookSaleCount;
  String staffType;
  String staffName;
  double excessAmount;
  double shortageTakenFromExcess;
  double salesByOnline;
  double salesByOnlineCount;
  CashierSettlement({
    required this.docId,
    required this.creditLimit,
    required this.routeNumber,
    required this.region,
    required this.regionId,
    required this.searchType,
    required this.addedDate,
    required this.addedTime,
    required this.cashier,
    required this.cashierId,
    required this.cashierPhone,
    required this.salesman,
    required this.penalty,
    required this.companyAdjustment,
    required this.cashReceived,
    required this.credit,
    required this.salesByCredit,
    required this.salesByOfflineCoupon,
    required this.salesByOnlineCoupon,
    required this.salesByCash,
    required this.salesByCard,
    required this.documentId,
    required this.salesByCashCount,
    required this.salesByCardCount,
    required this.salesByCreditCount,
    required this.PenaltyCount,
    required this.pendingAmount,
    required this.totalSalesAmount,
    required this.receivableAmount,
    required this.salesByCouponAmount,
    required this.salesByCouponCount,
    required this.depositReturnedAmount,
    required this.depositReturnedCount,
    required this.shortageAmount,
    required this.shortageCount,
    required this.couponBookSaleAmount,
    required this.couponBookSaleCount,
    required this.staffType,
    required this.staffName,
    required this.excessAmount,
    required this.shortageTakenFromExcess,
    required this.salesByOnline,
    required this.salesByOnlineCount,

  });

  factory CashierSettlement.fromMap(Map<String, dynamic> data, String documentId) {
    return CashierSettlement(
      docId: data['DOC_ID'] ?? '',
      creditLimit: (data['CREDIT_LIMIT'] as num?)?.toDouble() ?? 0.0,
      routeNumber: data['ROUTE_NUMBER'] ?? [],
      region: data['REGION'] ?? '',
      regionId: data['REGION_ID'] ?? '',
      searchType: data['SEARCH_TYPE'] ?? '',
      addedDate: data['ADDED_DATE'] is Timestamp
          ? (data['ADDED_DATE'] as Timestamp).toDate()
          : data['ADDED_DATE'] is String
          ? DateTime.parse(data['ADDED_DATE'])
          : DateTime.fromMillisecondsSinceEpoch(data['ADDED_DATE'] ?? 0),
      addedTime: data['ADDED_TIME'] ?? '',
      cashier: data['CASHIER'] ?? '',
      cashierId: data['CASHIER_ID'] ?? '',
      cashierPhone: data['CASHIER_PHONE'] ?? '',
      salesman: data['STAFF_NAME'] ?? '',
      penalty: (data['PENALTY'] as num?)?.toDouble() ?? 0.0,
      companyAdjustment: (data['COMPANY_ADJUSTMENT'] as num?)?.toDouble() ?? 0.0,
      cashReceived: (data['CASH_RECEIVED'] as num?)?.toDouble() ?? 0.0,
      credit: (data['PENDING_AMOUNT'] as num?)?.toDouble() ?? 0.0,
      salesByCredit: (data['CREDIT_CUSTOMER_AMOUNT'] as num?)?.toDouble() ?? 0.0,
      salesByOfflineCoupon: (data['SALES_BY_OFFLINE_COUPON'] as num?)?.toDouble() ?? 0.0,
      salesByOnlineCoupon: (data['SALES_BY_ONLINE_COUPON'] as num?)?.toDouble() ?? 0.0,
      salesByCash: (data['SALES_BY_CASH'] as num?)?.toDouble() ?? 0.0,
      salesByCard: (data['SALES_BY_CARD'] as num?)?.toDouble() ?? 0.0,
      documentId: documentId,
      salesByCashCount: (data['SALES_BY_CASH_COUNT'] as num?)?.toDouble() ?? 0.0,
      salesByCardCount: (data['SALES_BY_CARD_COUNT'] as num?)?.toDouble() ?? 0.0,
      salesByCreditCount: (data['CREDIT_CUSTOMER_COUNT'] as num?)?.toDouble() ?? 0.0,
      PenaltyCount: (data['PENALTY_COUNT'] as num?)?.toDouble() ?? 0.0,
      pendingAmount: (data['PENDING_AMOUNT'] as num?)?.toDouble() ?? 0.0,
      totalSalesAmount: (data['TOTAL_SALES_AMOUNT'] as num?)?.toDouble() ?? 0.0,
      receivableAmount: (data['RECEIVABLE_AMOUNT'] as num?)?.toDouble() ?? 0.0,
      salesByCouponAmount: data['SALES_BY_COUPON_AMOUNT'] as num?,
      salesByCouponCount: data['SALES_BY_COUPON_COUNT'] as num?,
      depositReturnedAmount: data['DEPOSIT_RETURNED_AMOUNT'] as num?,
      depositReturnedCount: data['DEPOSIT_RETURNED_COUNT'] as num?,
      shortageAmount: data['SHORTAGE_AMOUNT'] as num?,
      shortageCount: data['SHORTAGE_COUNT'] as num?,
      couponBookSaleAmount: data['COUPON_BOOK_SALE_AMOUNT'] as num?,
        couponBookSaleCount: data['COUPON_BOOK_SALE_COUNT'] as num?,
      staffType: data['STAFF_JOB_ROLE'] ?? '',
      staffName: data['STAFF_NAME'] ?? '',
      excessAmount: (data['EXCESS_AMOUNT'] as num?)?.toDouble() ?? 0.0,
      shortageTakenFromExcess: (data['SHORTAGE_TAKEN_FROM_EXCESS'] as num?)?.toDouble() ?? 0.0,
      salesByOnline: (data['SALES_BY_ONLINE'] as num?)?.toDouble() ?? 0.0,
      salesByOnlineCount: (data['SALES_BY_ONLINE_COUNT'] as num?)?.toDouble() ?? 0.0,
    );
  }
}



class CreditSheetModel {
  final String staffId;
  final String staffName;
  final String routes;
  final double amount;

  CreditSheetModel({
    required this.staffId,
    required this.staffName,
    required this.routes,
    required this.amount,
  });

  factory CreditSheetModel.fromMap(Map<String, dynamic> data, String id, double pendingAmount) {
    final routeList = data['STAFF_ROUTE'] as List<dynamic>? ?? [];
    final routesString = routeList.join(', ');

    return CreditSheetModel(
      staffId: id,
      staffName: data['STAFF_NAME'] as String? ?? '',
      routes: routesString,
      amount: pendingAmount,
    );
  }
}
