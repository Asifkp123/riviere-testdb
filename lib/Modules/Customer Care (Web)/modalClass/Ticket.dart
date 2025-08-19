class TicketResult {
  final bool success;
  final String message;

  TicketResult({required this.success, required this.message});
}

class ConsumptionModel {
  final String dsrCount;
  final String paymentType;
  final DateTime date;
  final String totalAmount;
  final int saledCount;

  ConsumptionModel({required this.dsrCount,
    required this.paymentType,
    required this.date,
    required this.totalAmount,
    required this.saledCount,
  });
}