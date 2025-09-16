import 'modals.dart';

class TicketResult {
  final bool success;
  final String message;

  TicketResult({required this.success, required this.message});
}

class ConsumptionModel {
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

  ConsumptionModel({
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
  });

  @override
  String toString() {
    return 'ConsumptionModel('
        'filledFiveGallonCount: $filledFiveGallonCount, '
        'customerPrice: $customerPrice, '
        'dsrCount: $dsrCount, '
        'paymentType: $paymentType, '
        'addedDate: $addedDate, '
        'date: $date, '
        'time: $time, '
        'totalAmount: $totalAmount, '
        'saledCount: $saledCount, '
        'productModelFormat1111111: $productModel'
        ')';
  }
}
