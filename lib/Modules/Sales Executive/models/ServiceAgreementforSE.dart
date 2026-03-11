
import '../../Sales Executive/models/customerDetailsModel.dart';

class ServiceAgreementModelForSE{
  String billId;
  String customerId;
  String customerName;
  String customerPhone;
  String agreementType;
  String agreementID;
  String buildingName;
  String buildingNumber;
  String buildingId;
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
  List<dynamic> serviceDay;
  String  email;
  String  trnNumber;
  ServiceAgreementModelForSE({
    required this.billId,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.agreementType,
    required this.agreementID,
    required this.buildingName,
    required this.buildingNumber,
    required this.buildingId,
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
    required this.trnNumber,
  }) : fiveGallonBottle = fiveGallonBottle ?? FiveGallonBottleModel(
    deposit: 0,
    facility: 0,
    totalPrice: 0,
    totalCount: 0,
    depositPrice: 0,
    facilityPrice: 0,
  );
  factory ServiceAgreementModelForSE.fromCustomerModel(CustomerDetailsModel order) {
    return ServiceAgreementModelForSE(
      billId: order.enquiryId,                // Using enquiryId as billId
      customerId: order.customerId,
      customerName: order.customerName,
      customerPhone: order.customerPhone,
      agreementType: "",
      agreementID:"",// Set a default value
      buildingName: order.buildingName,
      buildingNumber: order.buildingNumber,
      buildingId: order.buildingId,
      region: order.region,                   // Using region directly
      landMark: order.landMark,
      roomNumber: order.roomNumber,
      route: order.route,
      floor: order.floor,
      addedDate: order.createdAt ?? DateTime.now(),  // Fallback to now if null
      fiveGallonBottle: order.fiveGallonBottle,
      products: order.products,
      isExpanded: false,                      // Default value
      totalPrice: order.customerPrice,        // Using customerPrice as totalPrice
      serviceDay: order.serviceDay,
      email: order.email,
      trnNumber: order.trnNumber,
    );
  }
}