import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  final String docId;
  final String customerId;
  final String customerName;
  final String customerPhone;
  final String orderType;
  final String billId;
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
