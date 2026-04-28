class DeliveryOrder {
  final String route;
  final int totalLoad;
  final int balance;
  final int damage;
  final int totalSales;
  final int empty;
  final int newAgreements;
  final int extraAgreements;
  final int deposit;
  final int returnAgreements;
  final int cancelAgreements;
  final int lostAgreements;
  final int missing;
  final int excess;
  final int issuedHCDispenser;
  final int issuedMiniDispenser;
  final int issuedPump;
  final int issuedCupHolder;
  final int issuedTissue;
  final int returnHCDispenser;
  final int returnMiniDispenser;
  final int returnPump;
  final int returnCupHolder;
  final int returnTissue;
  final DateTime date; // For filtering by date in the Route Calendar

  DeliveryOrder({
    required this.route,
    required this.totalLoad,
    required this.balance,
    required this.damage,
    required this.totalSales,
    required this.empty,
    required this.newAgreements,
    required this.extraAgreements,
    required this.deposit,
    required this.returnAgreements,
    required this.cancelAgreements,
    required this.lostAgreements,
    required this.missing,
    required this.excess,
    required this.issuedHCDispenser,
    required this.issuedMiniDispenser,
    required this.issuedPump,
    required this.issuedCupHolder,
    required this.issuedTissue,
    required this.returnHCDispenser,
    required this.returnMiniDispenser,
    required this.returnPump,
    required this.returnCupHolder,
    required this.returnTissue,
    required this.date,
  });
}

class ChartData {
  final int delivered;
  final int pending;
  final int cancelled;
   int? saleCustomers;
   int? deliveredBottles;
   int? deliveredPhoneOrders;
   int? totalExpectedBottles;

  ChartData({
    required this.delivered,
    required this.pending,
    required this.cancelled,
     this.saleCustomers,
     this.deliveredBottles,
     this.deliveredPhoneOrders,
     this.totalExpectedBottles,
  });
}
