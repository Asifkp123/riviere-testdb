import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class RegionModelForFc {
  String regionId;
  String regionName;
  bool isSelected;

  RegionModelForFc(this.regionId, this.regionName, this.isSelected);


  factory RegionModelForFc.fromMap(Map<String, dynamic> map) {
    return RegionModelForFc(
      map['REGION_ID'] ?? '',
      map['REGION_NAME'] ?? '',
      map['isSelected'] ?? false,
    );
  }


  Map<String, dynamic> toMap() {
    return {
      'regionId': regionId,
      'regionName': regionName,
      'isSelected': isSelected,
    };
  }
}

class SettlementClassForRoute {
  final DateTime addedDate;
  final String addedTime;
  final String cashier;
  final String cashierId;
  final String cashierPhone;
  final double cashReceived;
  final double companyAdjustment;
  final double corporateCustomerAmount;
  final int corporateCustomerCount;
  final double couponBookSaleAmount;
  final int couponBookSaleCount;
  final DateTime createdAt;
  final double credit;
  final double creditLimit;
  final String date;
  final String docId;
  final double maintenanceChargeAmount;
  final int maintenanceChargeCount;
  final double penalty;
  final int penaltyCount;
  final double pendingAmount;
  final String region;
  final String regionId;
  final List<String> routeNumber;
  final double salesByCard;
  final int salesByCardCount;
  final double salesByCash;
  final int salesByCashCount;
  final double salesByCredit;
  final int salesByCreditCount;
  final double salesByOfflineCoupon;
  final int salesByOfflineCouponCount;
  final double salesByOnlineCoupon;
  final int salesByOnlineCouponCount;
  final String searchType;
  final String staffId;
  final String staffJobRole;
  final String staffName;
  final String staffPhone;
  final double totalSalesAmount;

  SettlementClassForRoute({
    required this.addedDate,
    required this.addedTime,
    required this.cashier,
    required this.cashierId,
    required this.cashierPhone,
    required this.cashReceived,
    required this.companyAdjustment,
    required this.corporateCustomerAmount,
    required this.corporateCustomerCount,
    required this.couponBookSaleAmount,
    required this.couponBookSaleCount,
    required this.createdAt,
    required this.credit,
    required this.creditLimit,
    required this.date,
    required this.docId,
    required this.maintenanceChargeAmount,
    required this.maintenanceChargeCount,
    required this.penalty,
    required this.penaltyCount,
    required this.pendingAmount,
    required this.region,
    required this.regionId,
    required this.routeNumber,
    required this.salesByCard,
    required this.salesByCardCount,
    required this.salesByCash,
    required this.salesByCashCount,
    required this.salesByCredit,
    required this.salesByCreditCount,
    required this.salesByOfflineCoupon,
    required this.salesByOfflineCouponCount,
    required this.salesByOnlineCoupon,
    required this.salesByOnlineCouponCount,
    required this.searchType,
    required this.staffId,
    required this.staffJobRole,
    required this.staffName,
    required this.staffPhone,
    required this.totalSalesAmount,
  });

  factory SettlementClassForRoute.fromJson(Map<String, dynamic> json) {
    DateTime parseDate(dynamic value) {
      if (value is Timestamp) return value.toDate();
      if (value is String) return DateTime.tryParse(value) ?? DateTime.now();
      if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
      return DateTime.now();
    }
    return SettlementClassForRoute(
      addedDate: parseDate(json['ADDED_DATE']),
      addedTime: json['ADDED_TIME'] as String,
      cashier: json['CASHIER'] as String,
      cashierId: json['CASHIER_ID'] as String,
      cashierPhone: json['CASHIER_PHONE'] as String,
      cashReceived: (json['CASH_RECEIVED'] as num).toDouble(),
      companyAdjustment: (json['COMPANY_ADJUSTMENT'] as num).toDouble(),
      corporateCustomerAmount: (json['CORPORATE_CUSTOMER_AMOUNT'] as num).toDouble(),
      corporateCustomerCount: json['CORPORATE_CUSTOMER_COUNT'] as int,
      couponBookSaleAmount: (json['COUPON_BOOK_SALE_AMOUNT'] as num).toDouble(),
      couponBookSaleCount: json['COUPON_BOOK_SALE_COUNT'] as int,
      createdAt: parseDate(json['CREATED_AT']),
      credit: (json['CREDIT'] as num).toDouble(),
      creditLimit: (json['CREDIT_LIMIT'] as num).toDouble(),
      date: json['DATE'] as String,
      docId: json['DOC_ID'] as String,
      maintenanceChargeAmount: (json['MAINTENANCE_CHARGE_AMOUNT'] as num).toDouble(),
      maintenanceChargeCount: json['MAINTENANCE_CHARGE_COUNT'] as int,
      penalty: (json['PENALTY'] as num).toDouble(),
      penaltyCount: json['PENALTY_COUNT'] as int,
      pendingAmount: (json['PENDING_AMOUNT'] as num).toDouble(),
      region: json['REGION'] as String,
      regionId: json['REGION_ID'] as String,
      routeNumber: List<String>.from(json['ROUTE_NUMBER'] as List<dynamic>),
      salesByCard: (json['SALES_BY_CARD'] as num).toDouble(),
      salesByCardCount: json['SALES_BY_CARD_COUNT'] as int,
      salesByCash: (json['SALES_BY_CASH'] as num).toDouble(),
      salesByCashCount: json['SALES_BY_CASH_COUNT'] as int,
      salesByCredit: (json['SALES_BY_CREDIT'] as num).toDouble(),
      salesByCreditCount: json['SALES_BY_CREDIT_COUNT'] as int,
      salesByOfflineCoupon: (json['SALES_BY_OFFLINE_COUPON'] as num).toDouble(),
      salesByOfflineCouponCount: json['SALES_BY_OFFLINE_COUPON_COUNT'] as int,
      salesByOnlineCoupon: (json['SALES_BY_ONLINE_COUPON'] as num).toDouble(),
      salesByOnlineCouponCount: json['SALES_BY_ONLINE_COUPON_COUNT'] as int,
      searchType: json['SEARCH_TYPE'] as String,
      staffId: json['STAFF_ID'] as String,
      staffJobRole: json['STAFF_JOB_ROLE'] as String,
      staffName: json['STAFF_NAME'] as String,
      staffPhone: json['STAFF_PHONE'] as String,
      totalSalesAmount: (json['TOTAL_SALES_AMOUNT'] as num).toDouble(),
    );
  }


  Map<String, dynamic> toJson() {
    return {
      'ADDED_DATE': Timestamp.fromDate(addedDate),
      'ADDED_BY_DATE': Timestamp.fromDate(addedDate),
      'ADDED_TIME': addedTime,
      'CASHIER': cashier,
      'CASHIER_ID': cashierId,
      'CASHIER_PHONE': cashierPhone,
      'CASH_RECEIVED': cashReceived,
      'COMPANY_ADJUSTMENT': companyAdjustment,
      'CORPORATE_CUSTOMER_AMOUNT': corporateCustomerAmount,
      'CORPORATE_CUSTOMER_COUNT': corporateCustomerCount,
      'COUPON_BOOK_SALE_AMOUNT': couponBookSaleAmount,
      'COUPON_BOOK_SALE_COUNT': couponBookSaleCount,
      'CREATED_AT': Timestamp.fromDate(createdAt),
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
      'ROUTE_NUMBER': routeNumber,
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
      'STAFF_JOB_ROLE': staffJobRole,
      'STAFF_NAME': staffName,
      'STAFF_PHONE': staffPhone,
      'TOTAL_SALES_AMOUNT': totalSalesAmount,
    };
  }
}



class SettlementReportClass {
  final DateTime? addedDate;
  final DateTime? settlementDate;
  final DateTime? addedByDate;
  final String? addedTime;
  final String? addedByTime;
  final String? cashier;
  final String? cashierId;
  final String? cashierPhone;
  final num? cashReceived;
  final num? receivedAmount;
  final num? companyAdjustment;
  final num? corporateCustomerAmount;
  final num? corporateCustomerCount;
  final num? couponBookSaleAmount;
  final num? couponBookSaleCount;
  final DateTime? createdAt;
  final num? credit;
  final num? creditAmount;
  final num? creditLimit;
  final String? date;
  final String? docId;
  final num? maintenanceChargeAmount;
  final num? maintenanceChargeCount;
  final num? penalty;
  final num? penaltyCount;
  final num? pendingAmount;
  final String? region;
  final String? regionId;
  final List<String>? routeNumber;
  final String? staffRoute;
  final num? salesByCard;
  final num? salesByCardCount;
  final num? salesByCash;
  final num? salesByCashCount;
  final num? salesByCredit;
  final num? salesByCreditCount;
  final num? salesByOfflineCoupon;
  final num? salesByOfflineCouponCount;
  final num? salesByOnlineCoupon;
  final num? salesByOnlineCouponCount;
  final String? searchType;
  final String? staffId;
  final String? staffJobRole;
  final String? staffName;
  final String? staffPhone;
  final num? totalSalesAmount;
  final String? type;
  final String? addedByName;
  final num? totalCredit;
  final num? salesByCouponAmount;
  final num? salesByCouponCount;
  final num? depositReturnedAmount;
  final num? depositReturnedCount;
  final num? shortageAmount;
  final num? shortageCount;
  final num? excessAmount;

  SettlementReportClass({
    this.addedDate,
    this.settlementDate,
    this.addedByDate,
    this.addedTime,
    this.addedByTime,
    this.cashier,
    this.cashierId,
    this.cashierPhone,
    this.cashReceived,
    this.receivedAmount,
    this.companyAdjustment,
    this.corporateCustomerAmount,
    this.corporateCustomerCount,
    this.couponBookSaleAmount,
    this.couponBookSaleCount,
    this.createdAt,
    this.credit,
    this.creditAmount,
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
    this.routeNumber,
    this.staffRoute,
    this.salesByCard,
    this.salesByCardCount,
    this.salesByCash,
    this.salesByCashCount,
    this.salesByCredit,
    this.salesByCreditCount,
    this.salesByOfflineCoupon,
    this.salesByOfflineCouponCount,
    this.salesByOnlineCoupon,
    this.salesByOnlineCouponCount,
    this.searchType,
    this.staffId,
    this.staffJobRole,
    this.staffName,
    this.staffPhone,
    this.totalSalesAmount,
    this.type,
    this.addedByName,
    this.totalCredit,
    this.salesByCouponAmount,
    this.salesByCouponCount,
    this.depositReturnedAmount,
    this.depositReturnedCount,
    this.shortageAmount,
    this.shortageCount,
    this.excessAmount,
  });
  factory SettlementReportClass.fromJson(Map<String, dynamic> json) {
    List<String>? parseRouteNumber(dynamic value) {
      if (value == null) {
        return null;
      } else if (value is String) {
        return [value];
      } else if (value is List) {
        return value.map((e) => e.toString()).toList();
      }
      return null;
    }

    DateTime? parseDate(dynamic value) {
      if (value == null) return null;
      if (value is Timestamp) return value.toDate();
      if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
      if (value is DateTime) return value;
      if (value is String) {
        final trimmed = value.trim();
        if (trimmed.isEmpty) return null;
        final intVal = int.tryParse(trimmed);
        if (intVal != null && trimmed.length >= 10 && trimmed.length <= 13) {
          return DateTime.fromMillisecondsSinceEpoch(intVal);
        }
        final parsed = DateTime.tryParse(trimmed);
        if (parsed != null) return parsed;
        try {
          return DateFormat('yyyy-MM-dd HH:mm:ss').parse(trimmed);
        } catch (_) {
          try {
            return DateFormat('dd-MM-yyyy').parse(trimmed);
          } catch (_) {
            try {
              return DateFormat('yyyy-MM-dd').parse(trimmed);
            } catch (_) {
              return null;
            }
          }
        }
      }
      return null;
    }


    return SettlementReportClass(
      // addedDate: (json['ADDED_DATE'] as Timestamp?)?.toDate(),
      // settlementDate: (json['SETTLEMENT_DATE'] as Timestamp?)?.toDate(),
      // addedByDate: (json['ADDED_BY_DATE'] as Timestamp?)?.toDate(),
      addedDate: parseDate(json['ADDED_DATE']),
      settlementDate: parseDate(json['SETTLEMENT_DATE']),
      addedByDate: parseDate(json['ADDED_BY_DATE']) ??
          parseDate(json['SETTLEMENT_DATE']) ??
          parseDate(json['ADDED_DATE']) ??
          parseDate(json['CREATED_AT']),
      createdAt: parseDate(json['CREATED_AT']),
      addedTime: json['ADDED_TIME'] as String?,
      addedByTime: json['ADDED_BY_TIME'] as String?,
      cashier: json['CASHIER'] as String?,
      cashierId: json['CASHIER_ID'] as String?,
      cashierPhone: json['CASHIER_PHONE'] as String?,
      cashReceived: json['CASH_RECEIVED'] as num?,
      receivedAmount: (json['RECEIVED_AMOUNT'] ?? json['PAID_AMOUNT'] ?? json['receivedAmount']) as num?,
      companyAdjustment: json['COMPANY_ADJUSTMENT'] as num?,
      corporateCustomerAmount: json['CORPORATE_CUSTOMER_AMOUNT'] as num?,
      corporateCustomerCount: json['CORPORATE_CUSTOMER_COUNT'] as num?,
      couponBookSaleAmount: json['COUPON_BOOK_SALE_AMOUNT'] as num?,
      couponBookSaleCount: json['COUPON_BOOK_SALE_COUNT'] as num?,
      // createdAt: (json['CREATED_AT'] as Timestamp?)?.toDate(),
      credit: json['CREDIT'] as num?,
      creditAmount: (json['CREDIT_AMOUNT'] ?? json['TOTAL_CREDIT'] ?? json['creditAmount']) as num?,
      creditLimit: json['CREDIT_LIMIT'] as num?,
      date: json['DATE'] as String?,
      docId: json['DOC_ID'] as String?,
      maintenanceChargeAmount: json['MAINTENANCE_CHARGE_AMOUNT'] as num?,
      maintenanceChargeCount: json['MAINTENANCE_CHARGE_COUNT'] as num?,
      penalty: json['PENALTY'] as num?,
      penaltyCount: json['PENALTY_COUNT'] as num?,
      pendingAmount: (json['PENDING_AMOUNT'] ?? json['BALANCE_AMOUNT'] ?? json['pendingAmount']) as num?,
      region: json['REGION'] as String?,
      regionId: json['REGION_ID'] as String?,
      routeNumber: parseRouteNumber(json['ROUTE_NUMBER']),
      staffRoute: json['STAFF_ROUTE'] as String? ??
          (json['ROUTE_NUMBER'] is List
              ? (json['ROUTE_NUMBER'] as List).join(', ')
              : json['ROUTE_NUMBER']?.toString()),
      salesByCard: json['SALES_BY_CARD'] as num?,
      salesByCardCount: json['SALES_BY_CARD_COUNT'] as num?,
      salesByCash: json['SALES_BY_CASH'] as num?,
      salesByCashCount: json['SALES_BY_CASH_COUNT'] as num?,
      salesByCredit: json['SALES_BY_CREDIT'] as num?,
      salesByCreditCount: json['SALES_BY_CREDIT_COUNT'] as num?,
      salesByOfflineCoupon: json['SALES_BY_OFFLINE_COUPON'] as num?,
      salesByOfflineCouponCount: json['SALES_BY_OFFLINE_COUPON_COUNT'] as num?,
      salesByOnlineCoupon: json['SALES_BY_ONLINE_COUPON'] as num?,
      salesByOnlineCouponCount: json['SALES_BY_ONLINE_COUPON_COUNT'] as num?,
      searchType: json['SEARCH_TYPE'] as String?,
      staffId: json['STAFF_ID'] as String?,
      staffJobRole: json['STAFF_JOB_ROLE'] as String?,
      staffName: (json['STAFF_NAME'] ?? json['SALESMAN_NAME'] ?? json['staffName']) as String?,
      staffPhone: json['STAFF_PHONE'] as String?,
      totalSalesAmount: json['TOTAL_SALES_AMOUNT'] as num?,
      type: json['TYPE'] as String?,
      addedByName: (json['ADDED_BY_NAME'] ?? json['CASHIER'] ?? json['addedByName']) as String?,
      totalCredit: (json['TOTAL_CREDIT'] ?? json['CREDIT_AMOUNT'] ?? json['creditAmount']) as num?,
      salesByCouponAmount: json['SALES_BY_COUPON_AMOUNT'] as num?,
      salesByCouponCount: json['SALES_BY_COUPON_COUNT'] as num?,
      depositReturnedAmount: json['DEPOSIT_RETURNED_AMOUNT'] as num?,
      depositReturnedCount: json['DEPOSIT_RETURNED_COUNT'] as num?,
      shortageAmount: json['SHORTAGE_AMOUNT'] as num?,
      shortageCount: json['SHORTAGE_COUNT'] as num?,
      excessAmount: json['EXCESS_AMOUNT'] as num?,
    );
  }


  Map<String, dynamic> toJson() {
    return {
      'ADDED_DATE': addedDate != null ? Timestamp.fromDate(addedDate!) : null,
      'ADDED_TIME': addedTime,
      'CASHIER': cashier,
      'CASHIER_ID': cashierId,
      'CASHIER_PHONE': cashierPhone,
      'CASH_RECEIVED': cashReceived,
      'COMPANY_ADJUSTMENT': companyAdjustment,
      'CORPORATE_CUSTOMER_AMOUNT': corporateCustomerAmount,
      'CORPORATE_CUSTOMER_COUNT': corporateCustomerCount,
      'COUPON_BOOK_SALE_AMOUNT': couponBookSaleAmount,
      'COUPON_BOOK_SALE_COUNT': couponBookSaleCount,
      'CREATED_AT': createdAt != null ? Timestamp.fromDate(createdAt!) : null,
      'CREDIT': credit,
      'CREDIT_AMOUNT': creditAmount,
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
      'ROUTE_NUMBER': routeNumber,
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
      'STAFF_JOB_ROLE': staffJobRole,
      'STAFF_NAME': staffName,
      'STAFF_PHONE': staffPhone,
      'TOTAL_SALES_AMOUNT': totalSalesAmount,
      'TYPE': type,
    };
  }
}




class PaymentHistoryModel {
  final String amount;
  final String checkNumber;
  final String customerId;
  final String customerName;
  final String customerPhone;
  final String paymentMethod;
  final String paymentStatus;
  final DateTime? paymentUpdatedDate;
  final String region;
  final String regionId;
  final String routeNumber;
  final String updatedById;
  final String updatedByName;

  PaymentHistoryModel({
    required this.amount,
    required this.checkNumber,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.paymentMethod,
    required this.paymentStatus,
    this.paymentUpdatedDate,
    required this.region,
    required this.regionId,
    required this.routeNumber,
    required this.updatedById,
    required this.updatedByName,
  });

  factory PaymentHistoryModel.fromFirestore(Map<String, dynamic> data) {
    return PaymentHistoryModel(
      amount: data['AMOUNT']?.toString() ?? '0',
      checkNumber: data['CHECK_NUMBER'] ?? '',
      customerId: data['CUSTOMER_ID'] ?? '',
      customerName: data['CUSTOMER_NAME'] ?? '',
      customerPhone: data['CUSTOMER_PHONE'] ?? '',
      paymentMethod: data['PAYMENT_METHOD'] ?? '',
      paymentStatus: data['PAYMENT_STATUS'] ?? '',
      paymentUpdatedDate: data['PAYMENT_UPDATED_DATE']?.toDate(),
      region: data['REGION'] ?? '',
      regionId: data['REGION_ID'] ?? '',
      routeNumber: data['ROUTE_NUMBER'] ?? '',
      updatedById: data['UPDATED_BY_ID'] ?? '',
      updatedByName: data['UPDATED_BY_NAME'] ?? '',
    );
  }
}
