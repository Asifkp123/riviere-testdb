import 'package:cloud_firestore/cloud_firestore.dart';

class CartModel {
  final String cartId;
  final String productId;
  final String productName;
  final String productImage;
  final num price;
  final num offerPrice;
  final num offerPercentage;
  final String productCategory;
  final int quantity;
  final Timestamp? addedByDate;

  CartModel({
    required this.cartId,
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.price,
    required this.offerPrice,
    required this.offerPercentage,
    required this.productCategory,
    required this.quantity,
    required this.addedByDate,
  });

  factory CartModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return CartModel(
      cartId: doc.id,
      productId: data["PRODUCT_ID"] ?? "",
      productName: data["PRODUCT_NAME"] ?? "",
      productImage: data["PRODUCT_IMAGE"] ?? "",
      price: data["PRICE"] ?? 0,
      offerPrice: data["OFFER_PRICE"] ?? 0,
      offerPercentage: data["OFFER_PERCENTAGE"] ?? 0,
      productCategory: data["PRODUCT_CATEGORY"] ?? "",
      quantity: data["QUANTITY"] ?? 1,
      addedByDate: data["ADDED_BY_DATE"],
    );
  }
}
