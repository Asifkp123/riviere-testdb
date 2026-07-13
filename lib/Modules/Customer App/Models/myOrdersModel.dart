import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  final String docId;
  final String customerId;
  final String customerName;
  final String customerPhone;
  final String orderType;
  final String billId;
  final String phoneOrderId;
  final String orderStatus;
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedAdminType;
  final DateTime? addedDate;
  final DateTime? rescheduledDate;
  final DateTime? cancelledDate;
  final DateTime? completedDate;
  final int addedDateMillis;
  final Map<String, OrderedProductModel> orderedProducts;

  OrderModel({
    required this.docId,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.orderType,
    required this.billId,
    required this.phoneOrderId,
    required this.orderStatus,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedAdminType,
    required this.addedDate,
    required this.rescheduledDate,
    required this.cancelledDate,
    required this.completedDate,
    required this.addedDateMillis,
    required this.orderedProducts,
  });

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    final Map<String, OrderedProductModel> products = {};

    if (map['ORDERED_PRODUCTS'] != null) {
      final rawProducts =
      Map<String, dynamic>.from(map['ORDERED_PRODUCTS']);

      rawProducts.forEach((key, value) {
        products[key] = OrderedProductModel.fromMap(
          key,
          Map<String, dynamic>.from(value),
        );
      });
    }

    return OrderModel(
      docId: map['DOC_ID'] ?? '',
      customerId: map['CUSTOMER_ID'] ?? '',
      customerName: map['CUSTOMER_NAME'] ?? '',
      customerPhone: map['CUSTOMER_PHONE'] ?? '',
      orderType: map['ORDER_TYPE'] ?? '',
      billId: map['BILL_ID'] ?? '',
      phoneOrderId: map['DOC_ID'] ?? '',
      orderStatus: map['ORDER_STATUS'] ?? '',
      addedById: map['ADDED_BY_ID'] ?? '',
      addedByName: map['ADDED_BY_NAME'] ?? '',
      addedByPhone: map['ADDED_BY_PHONE'] ?? '',
      addedAdminType: map['ADDED_ADMIN_TYPE'] ?? '',
      addedDate: map['ADDED_BY_DATE'] != null
          ? (map['ADDED_BY_DATE'] as Timestamp).toDate()
          : null,
      rescheduledDate: map['RESCHEDULED_DATE'] != null
          ? (map['RESCHEDULED_DATE'] as Timestamp).toDate()
          : null,
      cancelledDate: map['CANCELLED_DATE'] != null
          ? (map['CANCELLED_DATE'] as Timestamp).toDate()
          : null,
      completedDate: map['COMPLETED_DATE'] != null
          ? (map['COMPLETED_DATE'] as Timestamp).toDate()
          : null,
      addedDateMillis: map['ADDED_BY_DATE_MILLIS'] ?? 0,
      orderedProducts: products,
    );
  }
}



class OrderedProductModel {
  final String productId;
  final String name;
  final num price;
  final num quantity;
  final num totalPrice;
  final String category;
  final String image;

  OrderedProductModel({
    required this.productId,
    required this.name,
    required this.price,
    required this.quantity,
    required this.totalPrice,
    required this.category,
    required this.image,
  });

  factory OrderedProductModel.fromMap(
      String productId,
      Map<String, dynamic> map,
      ) {
    return OrderedProductModel(
      productId: productId,
      name: map['NAME'] ?? '',
      price: map['PRICE'] ?? 0,
      quantity: map['QUANTITY'] ?? 0,
      totalPrice: map['TOTAL_PRICE'] ?? 0,
      category: map['CATEGORY'] ?? '',
      image: map['IMAGE'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'NAME': name,
      'PRICE': price,
      'QUANTITY': quantity,
      'TOTAL_PRICE': totalPrice,
      'CATEGORY': category,
      'IMAGE': image,
    };
  }
}


class BillProductModel {
  final String name;
  final String category;
  final String imageUrl;
  final String plan;
  final double price;
  final int quantity;
  final double productVatAmountTotal;
  final int? piecesCount;

  BillProductModel({
    required this.name,
    required this.category,
    required this.imageUrl,
    required this.plan,
    required this.price,
    required this.quantity,
    required this.productVatAmountTotal,
    this.piecesCount,
  });

  factory BillProductModel.fromMap(Map<String, dynamic> map) {
    return BillProductModel(
      name: map['NAME'] ?? '',
      category: map['CATEGORY'] ?? '',
      imageUrl: map['IMAGE_URL'] ?? '',
      plan: map['PLAN'] ?? '',
      price: (map['PRICE'] ?? 0).toDouble(),
      quantity: (map['QUANTITY'] ?? 0).toInt(),
      productVatAmountTotal: (map['PRODUCT_VAT_AMOUNT_TOTAL'] ?? 0).toDouble(),
      piecesCount: map['PIECES_COUNT'] != null ? (map['PIECES_COUNT'] as num).toInt() : null,
    );
  }
}

class BillModel {
  final String billId;
  final String status;
  final String addedByName;
  final double cash;
  final double totalSalesAmount;
  final List<String> paymentType;
  final List<BillProductModel> products;
  final DateTime? addedByDate;
  final int filledFiveGallonBottle;
  final double fiveGallonBottleVatAmountTotal;
  final double totalFiveGallonBottlePrice;
  final int returnBottles;

  BillModel({
    required this.billId,
    required this.status,
    required this.addedByName,
    required this.cash,
    required this.totalSalesAmount,
    required this.paymentType,
    required this.products,
    this.addedByDate,
    required this.filledFiveGallonBottle,
    required this.fiveGallonBottleVatAmountTotal,
    required this.totalFiveGallonBottlePrice,
    required this.returnBottles,
  });

  factory BillModel.fromMap(Map<String, dynamic> map) {
    List<BillProductModel> productsList = [];
    if (map['PRODUCTS'] != null && map['PRODUCTS'] is Map) {
      (map['PRODUCTS'] as Map<String, dynamic>).forEach((key, value) {
        if (value is Map<String, dynamic>) {
          productsList.add(BillProductModel.fromMap(value));
        }
      });
    }

    return BillModel(
      billId: map['BILL_ID'] ?? '',
      status: map['STATUS'] ?? '',
      addedByName: map['ADDED_BY_NAME'] ?? '',
      cash: (map['CASH'] ?? 0).toDouble(),
      totalSalesAmount: (map['TOTAL_SALES_AMOUNT'] ?? 0).toDouble(),
      paymentType: List<String>.from(map['PAYMENT_TYPE'] ?? []),
      products: productsList,
      addedByDate: _parseBillDate(map['ADDED_BY_DATE']),
      filledFiveGallonBottle: (map['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toInt(),
      fiveGallonBottleVatAmountTotal:
      (map['FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL'] ?? 0).toDouble(),
      totalFiveGallonBottlePrice:
      (map['TOTAL_FIVE_GALLON_BOTTLE_PRICE'] ?? 0).toDouble(),
      returnBottles: (map['RETURN_BOTTLES'] ?? 0).toInt(),
    );
  }

  static DateTime? _parseBillDate(dynamic value) {
    if (value == null) return null;
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value is String && value.trim().isNotEmpty && value != 'null') {
      return DateTime.tryParse(value);
    }
    return null;
  }
}