class SelectedProduct {
  final String productName;
  final String productCategory;
  final double productPrice;
  double quantity;

 // total price calculate
  double get totalPrice => productPrice * quantity;

 // for ui see price/categori.........
  String get displayPrice => "${totalPrice.toStringAsFixed(2)} AED / $productCategory";

 // for firebase see only price.......
  double get priceForFirebase => totalPrice;

  SelectedProduct({
    required this.productName,
    required this.productCategory,
    required String price,
    this.quantity = 1,
  }) : productPrice = double.tryParse(price.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0.0;
}

class PhoneOrderDetailsClass{
  final String productName;
  final String productPrice;
  final String quantity;
  final String orderTime;
  PhoneOrderDetailsClass(
      this.productName,
      this.productPrice,
      this.quantity,
      this.orderTime,
      );
}
