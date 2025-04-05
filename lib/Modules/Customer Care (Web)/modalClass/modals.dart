class SelectedProduct {
  String productID; // Changed from final to allow modification
  String productName; // Changed from final to allow modification
  String productCategory;
  String price; // Store original price string
  double quantity; // Changed type to double
  String? productPlan;
  String? couponId;
  String? offer;
  String? offerPercentage;
  String? offerPrice;

  double get productPrice =>
      double.tryParse(price.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0.0;
  double get totalPrice => productPrice * quantity;
  String get displayPrice =>
      "${totalPrice.toStringAsFixed(2)} AED / $productCategory";
  double get priceForFirebase => totalPrice;

  SelectedProduct({
    required this.productID,
    required this.productName,
    required this.productCategory,
    required this.price,
    this.productPlan,
    this.quantity = 1.0, // Default to 1.0
    this.couponId,
    this.offer,
    this.offerPercentage,
    this.offerPrice,
  });
}

class PhoneOrderDetailsClass {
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

class ServiceAgreementModel {
  final String? roomNumber;
  final String? floorNumber;
  final String agreementId;
  final String agreementType;
  final String customerId;
  final String customerName;
  final String customerPhone;
  final String customerType;
  final String route;
  final String region;
  final String buildingName;
  final String buildingNumber;
  final String addedById;
  final String addedByName;
  final double totalPrice;
  final int dsrBottle;
  final int requiredBottle;
  final int addedByDateMillis;
  final Map<String, dynamic>? products;
  final Map<String, dynamic>? fiveGallonBottle;

  String get derivedSaleType {
    if (fiveGallonBottle == null) return "";

    final int deposit = fiveGallonBottle!["DEPOSIT"] ?? 0;
    final int facility = fiveGallonBottle!["FACILITY"] ?? 0;

    if (deposit > 0 && facility > 0) {
      return "DEPOSIT, FACILITY";
    } else if (deposit > 0) {
      return "DEPOSIT";
    } else if (facility > 0) {
      return "FACILITY";
    } else {
      return "";
    }
  }

  ServiceAgreementModel({
    this.floorNumber,
    this.roomNumber,
    required this.agreementId,
    required this.agreementType,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.customerType,
    required this.route,
    required this.region,
    required this.buildingName,
    required this.buildingNumber,
    required this.addedById,
    required this.addedByName,
    required this.totalPrice,
    required this.dsrBottle,
    required this.requiredBottle,
    required this.addedByDateMillis,
    this.products,
    this.fiveGallonBottle,
  });

  @override
  String toString() {
    return 'ServiceAgreementModel(customerId: $customerId, customerName: $customerName, customerPhone: $customerPhone, addedByDateMillis: $addedByDateMillis, totalPrice: $totalPrice, region: $region, route: $route)';
  }
}
