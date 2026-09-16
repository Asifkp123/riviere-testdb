import '../../Sales Executive/models/customerDetailsModel.dart';

class ServiceAgreementModelForSalesmanager{
  String billId;
  String customerId;
  String customerName;
  String customerPhone;
  String agreementType;
  String agreementId;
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
  String  addedByName;
  String  addedBy;
  String regionId;
  String trn;
  int focBottles;
  String addedById;
  String? productStatus;
  String customerCode;
  ServiceAgreementModelForSalesmanager({
    required this.billId,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.agreementType,
    required this.agreementId,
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
    required this.addedByName,
    required this.addedBy,
    required this.regionId,
    required this.trn,
    required this.focBottles,
    required this.addedById,
    this.productStatus,
    this.customerCode = '',
  }) : fiveGallonBottle = fiveGallonBottle ?? FiveGallonBottleModel(
    deposit: 0,
    facility: 0,
    totalPrice: 0,
    totalCount: 0,
    depositPrice: 0,
    facilityPrice: 0,
  );
  factory ServiceAgreementModelForSalesmanager.fromCustomerModel(CustomerDetailsModel order) {
    return ServiceAgreementModelForSalesmanager(
      agreementId: order.agreementID!,
      billId: order.enquiryId,                // Using enquiryId as billId
      customerId: order.customerId,
      customerName: order.customerName,
      customerPhone: order.customerPhone,
      agreementType: "",                      // Set a default value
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
      addedByName: order.addedByName,
      addedBy:'',
      regionId: order.regionId ?? "",
      trn: order.trnNumber ?? "",
      focBottles: order.focBottlesCount ?? 0,
      addedById: order.addedById??'',
      productStatus: order.productStatus,
      customerCode: order.customerCode,
    );
  }
}
