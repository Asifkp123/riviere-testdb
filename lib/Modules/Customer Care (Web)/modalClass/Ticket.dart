import 'modals.dart';

class TicketResult {
  final bool success;
  final String message;

  TicketResult({required this.success, required this.message});
}

class ConsumptionModel {
  final String billId;
  final String filledFiveGallonCount;
  final String customerPrice;
  final String dsrCount;
  final String paymentType;
  final DateTime addedDate;
  final String date;
  final String time;
  final String totalAmount;
  final int saledCount;
  List<SelectedProduct> productModel;
  List<CouponData> couponData;
  final Map<String, dynamic>? fiveGallonBottle; // Add this field like service agreement
  final int focBottles; // FOC_BOTTLES from BILLS
  final String agreementType;
  final double bottleDeposit;
  final bool isCancelledDsr;
  final String cancelledReason;
  final String cancelledStaff;
  final String orderNumber;

  ConsumptionModel({
    required this.billId,
    required this.filledFiveGallonCount,
    required this.customerPrice,
    required this.dsrCount,
    required this.paymentType,
    required this.addedDate,
    required this.date,
    required this.time,
    required this.totalAmount,
    required this.saledCount,
    required this.productModel,
    required this.couponData,
    this.fiveGallonBottle, // Add this parameter
    this.focBottles = 0, // FOC_BOTTLES default to 0
    required this.agreementType,
    required  this.bottleDeposit,
    this.isCancelledDsr = false,
    this.cancelledReason = '',
    this.cancelledStaff = '',
    this.orderNumber = '',
  });

  @override
  String toString() {
    return 'ConsumptionModel('
        'billId: $billId, '
        'filledFiveGallonCount: $filledFiveGallonCount, '
        'customerPrice: $customerPrice, '
        'dsrCount: $dsrCount, '
        'paymentType: $paymentType, '
        'addedDate: $addedDate, '
        'date: $date, '
        'time: $time, '
        'totalAmount: $totalAmount, '
        'saledCount: $saledCount, '
        'productModelFormat1111111: $productModel, '
        'couponData: $couponData'
        ')';
  }
}

class CouponData {
  final String couponId;
  final String name;
  final String imageUrl;
  final num price;
  final num offerPrice;
  final num numberOfBottles;
  final num offer;
  final int quantity;
  final String productId;
  final String region;
  final String symbol;

  CouponData({
    required this.couponId,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.offerPrice,
    required this.numberOfBottles,
    required this.offer,
    required this.quantity,
    required this.productId,
    required this.region,
    required this.symbol,
  });

  factory CouponData.fromMap(String couponId, Map<String, dynamic> data) {
    return CouponData(
      couponId: couponId,
      name: data['NAME']?.toString() ?? '',
      imageUrl: data['IMAGE_URL']?.toString() ?? '',
      price: data['PRICE'] ?? 0,
      offerPrice: data['OFFER_PRICE'] ?? 0,
      numberOfBottles: data['NUMBER_OF_BOTTLES'] ?? 0,
      offer: data['OFFER'] ?? 0,
      quantity: data['QUANTITY'] ?? 0,
      productId: data['PRODUCT_ID']?.toString() ?? '',
      region: data['REGION']?.toString() ?? '',
      symbol: data['SYMBOL']?.toString() ?? 'AED',
    );
  }

  @override
  String toString() {
    return 'CouponData('
        'couponId: $couponId, '
        'name: $name, '
        'price: $price, '
        'quantity: $quantity'
        ')';
  }
}

class CancelledOrderReportModel {
  final String id;
  final String customerId;
  final DateTime cancelledDate;
  final String formattedDate;
  final String formattedTime;
  final String cancelReason;
  final String cancelledStaff;
  final String followupRemark;

  CancelledOrderReportModel({
    required this.id,
    required this.customerId,
    required this.cancelledDate,
    required this.formattedDate,
    required this.formattedTime,
    required this.cancelReason,
    required this.cancelledStaff,
    required this.followupRemark,
  });
}
