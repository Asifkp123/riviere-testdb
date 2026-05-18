import 'package:cloud_firestore/cloud_firestore.dart';

class CashierSettlementClass {
  final DateTime? addedDate;
  final String? addedTime;
  final String? cashier;
  final String? cashierId;
  final String? cashierPhone;
  final double? cashReceived;
  final double? companyAdjustment;
  final int? companyAdjustmentCount;
  final double? corporateCustomerAmount;
  final int? corporateCustomerCount;
  final double? couponBookSaleAmount;
  final int? couponBookSaleCount;
  final DateTime? createdAt;
  final double? credit;
  final double? creditLimit;
  final String? date;
  final String? docId;
  final double? maintenanceChargeAmount;
  final int? maintenanceChargeCount;
  final double? penalty;
  final int? penaltyCount;
  final double? pendingAmount;
  final String? region;
  final String? regionId;
  final List<String>? routes;
  final double? salesByCard;
  final int? salesByCardCount;
  final double? salesByCash;
  final int? salesByCashCount;
  final double? salesByCredit;
  final int? salesByCreditCount;
  final double? salesByOfflineCoupon;
  final int? salesByOfflineCouponCount;
  final double? salesByOnlineCoupon;
  final double? totalSaleAmount;
  final int? salesByOnlineCouponCount;
  final String? searchType;
  final String? staffId;
  final String? staffName;
  final String? staffPhone;

  CashierSettlementClass({
    this.addedDate,
    this.addedTime,
    this.cashier,
    this.cashierId,
    this.cashierPhone,
    this.cashReceived,
    this.companyAdjustment,
    this.companyAdjustmentCount,
    this.corporateCustomerAmount,
    this.corporateCustomerCount,
    this.couponBookSaleAmount,
    this.couponBookSaleCount,
    this.createdAt,
    this.credit,
    this.creditLimit,
    this.date,
    this.docId,
    this.maintenanceChargeAmount,
    this.maintenanceChargeCount,
    this.penalty,
    this.penaltyCount,
    this.pendingAmount,
    this.region,
    this.regionId,
    this.routes,
    this.salesByCard,
    this.salesByCardCount,
    this.salesByCash,
    this.salesByCashCount,
    this.salesByCredit,
    this.salesByCreditCount,
    this.salesByOfflineCoupon,
    this.salesByOfflineCouponCount,
    this.salesByOnlineCoupon,
    this.totalSaleAmount,
    this.salesByOnlineCouponCount,
    this.searchType,
    this.staffId,
    this.staffName,
    this.staffPhone,
  });

  factory CashierSettlementClass.fromMap(Map<String, dynamic> data) {
    return CashierSettlementClass(
      addedDate: data['ADDED_DATE'] is Timestamp
          ? (data['ADDED_DATE'] as Timestamp).toDate()
          : null,
      addedTime: data['ADDED_TIME']?.toString(),
      cashier: data['CASHIER']?.toString(),
      cashierId: data['CASHIER_ID']?.toString(),
      cashierPhone: data['CASHIER_PHONE']?.toString(),
      cashReceived: (data['CASH_RECEIVED'] as num?)?.toDouble(),
      companyAdjustment: (data['COMPANY_ADJUSTMENT'] as num?)?.toDouble(),
      companyAdjustmentCount:
          (data['COMPANY_ADJUSTMENT_COUNT'] as num?)?.toInt(),
      corporateCustomerAmount:
          (data['CORPORATE_CUSTOMER_AMOUNT'] as num?)?.toDouble(),
      corporateCustomerCount:
          (data['CORPORATE_CUSTOMER_COUNT'] as num?)?.toInt(),
      couponBookSaleAmount:
          (data['COUPON_BOOK_SALE_AMOUNT'] as num?)?.toDouble(),
      couponBookSaleCount: (data['COUPON_BOOK_SALE_COUNT'] as num?)?.toInt(),
      createdAt: data['CREATED_AT'] is Timestamp
          ? (data['CREATED_AT'] as Timestamp).toDate()
          : null,
      credit: (data['CREDIT'] as num?)?.toDouble(),
      creditLimit: (data['CREDIT_LIMIT'] as num?)?.toDouble(),
      date: data['DATE']?.toString(),
      docId: data['DOC_ID']?.toString(),
      maintenanceChargeAmount:
          (data['MAINTENANCE_CHARGE_AMOUNT'] as num?)?.toDouble(),
      maintenanceChargeCount:
          (data['MAINTENANCE_CHARGE_COUNT'] as num?)?.toInt(),
      penalty: (data['PENALTY'] as num?)?.toDouble(),
      penaltyCount: (data['PENALTY_COUNT'] as num?)?.toInt(),
      pendingAmount: (data['PENDING_AMOUNT'] as num?)?.toDouble(),
      region: data['REGION']?.toString(),
      regionId: data['REGION_ID']?.toString(),
      routes: (data['ROUTES'] as List<dynamic>?)?.cast<String>(),
      salesByCard: (data['SALES_BY_CARD'] as num?)?.toDouble(),
      salesByCardCount: (data['SALES_BY_CARD_COUNT'] as num?)?.toInt(),
      salesByCash: (data['SALES_BY_CASH'] as num?)?.toDouble(),
      salesByCashCount: (data['SALES_BY_CASH_COUNT'] as num?)?.toInt(),
      salesByCredit: (data['SALES_BY_CREDIT'] as num?)?.toDouble(),
      salesByCreditCount: (data['SALES_BY_CREDIT_COUNT'] as num?)?.toInt(),
      salesByOfflineCoupon:
          (data['SALES_BY_OFFLINE_COUPON'] as num?)?.toDouble(),
      salesByOfflineCouponCount:
          (data['SALES_BY_OFFLINE_COUPON_COUNT'] as num?)?.toInt(),
      salesByOnlineCoupon: (data['SALES_BY_ONLINE_COUPON'] as num?)?.toDouble(),
      totalSaleAmount: (data['TOTAL_SALES_AMOUNT'] as num?)?.toDouble(),
      salesByOnlineCouponCount:
          (data['SALES_BY_ONLINE_COUPON_COUNT'] as num?)?.toInt(),
      searchType: data['SEARCH_TYPE']?.toString(),
      staffId: data['STAFF_ID']?.toString(),
      staffName: data['STAFF_NAME']?.toString(),
      staffPhone: data['STAFF_PHONE']?.toString(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'ADDED_DATE': addedDate,
      'ADDED_TIME': addedTime,
      'CASHIER': cashier,
      'CASHIER_ID': cashierId,
      'CASHIER_PHONE': cashierPhone,
      'CASH_RECEIVED': cashReceived,
      'COMPANY_ADJUSTMENT': companyAdjustment,
      'COMPANY_ADJUSTMENT_COUNT': companyAdjustmentCount,
      'CORPORATE_CUSTOMER_AMOUNT': corporateCustomerAmount,
      'CORPORATE_CUSTOMER_COUNT': corporateCustomerCount,
      'COUPON_BOOK_SALE_AMOUNT': couponBookSaleAmount,
      'COUPON_BOOK_SALE_COUNT': couponBookSaleCount,
      'CREATED_AT': createdAt,
      'CREDIT': credit,
      'CREDIT_LIMIT': creditLimit,
      'DATE': date,
      'DOC_ID': docId,
      'MAINTENANCE_CHARGE_AMOUNT': maintenanceChargeAmount,
      'MAINTENANCE_CHARGE_COUNT': maintenanceChargeCount,
      'PENALTY': penalty,
      'PENALTY_COUNT': penaltyCount,
      'PENDING_AMOUNT': pendingAmount,
      'REGION': region,
      'REGION_ID': regionId,
      'ROUTES': routes,
      'SALES_BY_CARD': salesByCard,
      'SALES_BY_CARD_COUNT': salesByCardCount,
      'SALES_BY_CASH': salesByCash,
      'SALES_BY_CASH_COUNT': salesByCashCount,
      'SALES_BY_CREDIT': salesByCredit,
      'SALES_BY_CREDIT_COUNT': salesByCreditCount,
      'SALES_BY_OFFLINE_COUPON': salesByOfflineCoupon,
      'SALES_BY_OFFLINE_COUPON_COUNT': salesByOfflineCouponCount,
      'SALES_BY_ONLINE_COUPON': salesByOnlineCoupon,
      'SALES_BY_ONLINE_COUPON_COUNT': salesByOnlineCouponCount,
      'SEARCH_TYPE': searchType,
      'STAFF_ID': staffId,
      'STAFF_NAME': staffName,
      'STAFF_PHONE': staffPhone,
    };
  }
}

class CashierData {
  final String cashierId;
  final String cashierName;
  final String cashierPhone;
  final double totalCashReceived;
  final List<Map<String, dynamic>> transactions;

  CashierData({
    required this.cashierId,
    required this.cashierName,
    required this.cashierPhone,
    required this.totalCashReceived,
    required this.transactions,
  });

  @override
  String toString() {
    return 'CashierData(cashierId: $cashierId, cashierName: $cashierName, totalCashReceived: $totalCashReceived)';
  }
}
