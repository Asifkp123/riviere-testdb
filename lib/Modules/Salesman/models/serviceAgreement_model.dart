import '../../Sales Executive/models/customerDetailsModel.dart';

class ServiceAgreementModelForSalesman{
  String billId;
  String customerId;
  String customerName;
  String customerPhone;
  String agreementType;
  String buildingName;
  String buildingNumber;
  String landMark;
  String region;
  String roomNumber;
  String route;
  String floor;
  DateTime addedDate;
  double totalPrice;
  final FiveGallonBottleModel fiveGallonBottle;
  final Map<String, dynamic> products;
  bool isExpanded;
  String  serviceDay;
  String  email;
  ServiceAgreementModelForSalesman({
      required this.billId,
      required this.customerId,
      required this.customerName,
      required this.customerPhone,
      required this.agreementType,
      required this.buildingName,
      required this.buildingNumber,
      required this.region,
      required this.landMark,
      required this.roomNumber,
      required this.route,
      required this.floor,
      required this.addedDate,
  FiveGallonBottleModel? fiveGallonBottle,
  required this.products,
  required this.isExpanded,
  required this.totalPrice,
  required this.serviceDay,
  required this.email,
}) : fiveGallonBottle = fiveGallonBottle ?? FiveGallonBottleModel(
deposit: 0,
facility: 0,
totalPrice: 0,
totalCount: 0,
depositPrice: 0,
facilityPrice: 0,
);

}