class PriceRequestItemGM {
  final String id;
  final String customerName;
  final String customerCode;
  final String customerId;
  final String phone;
  final String location;
  final String buildingName;
  final String buildingNumber;
  final String floor;
  final String room;
  final String date;
  final String staffName;
  final List<PriceRequestProductGM> products;
  String status; // 'Pending', 'Approved', 'Rejected'
  final String? region;
  final String? regionId;
  final String? route;

  PriceRequestItemGM({
    required this.id,
    required this.customerName,
    required this.customerCode,
    required this.customerId,
    required this.phone,
    required this.location,
    required this.buildingName,
    required this.buildingNumber,
    required this.floor,
    required this.room,
    required this.date,
    required this.staffName,
    required this.products,
    required this.status,
    this.region,
    this.regionId,
    this.route,
  });
}

class PriceRequestProductGM {
  final String name;
  final String amount;

  PriceRequestProductGM({
    required this.name,
    required this.amount,
  });
}
