import '../../Sales Executive/models/customerDetailsModel.dart';
class AdminViewRoutesModel{
  String id;
  String routeName;
  String routID;
  String regionID;
  String regionName;
  String routeNo;
  DateTime addedTime;
  List<dynamic> driversList;
  List<dynamic> salesmanList;
  List<dynamic> salesExecutiveList;
  List<dynamic> buildingslist;
  List<dynamic> buildingCountList;
  List<dynamic> customersCountList;
  AdminViewRoutesModel(
  this.id,
  this.routeName,
  this.routID,
  this.regionID,
  this.regionName,
  this.routeNo,
  this.addedTime,
  this.driversList,
  this.salesmanList,
  this.salesExecutiveList,
  this.buildingslist,
  this.buildingCountList,
  this.customersCountList,
      );
}

class RegionModelNew{
  String regionID;
  String regionName;
  String routesCount;
  RegionModelNew(this.regionID,this.regionName,this.routesCount);
}
class ServiceAgreementModelForAdmin{
  String billId;
  String customerId;
  String customerName;
  String customerPhone;
  String agreementType;
  String buildingName;
  String buildingNumber;
  String buildingId;
  String landMark;
  String region;
  String regionId;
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
  String customerCode;
  ServiceAgreementModelForAdmin({
    required this.billId,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.agreementType,
    required this.buildingName,
    required this.buildingNumber,
    required this.buildingId,
    required this.region,
    required this.regionId,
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
    this.customerCode = '',
  }) : fiveGallonBottle = fiveGallonBottle ?? FiveGallonBottleModel(
    deposit: 0,
    facility: 0,
    totalPrice: 0,
    totalCount: 0,
    depositPrice: 0,
    facilityPrice: 0,
  );
  factory ServiceAgreementModelForAdmin.fromCustomerModel(CustomerDetailsModel order) {
    return ServiceAgreementModelForAdmin(
      billId: order.enquiryId,                // Using enquiryId as billId
      customerId: order.customerId,
      customerName: order.customerName,
      customerPhone: order.customerPhone,
      agreementType: "",                      // Set a default value
      buildingName: order.buildingName,
      buildingNumber: order.buildingNumber,
      buildingId: order.buildingId,
      region: order.region,                   // Using region directly
      regionId: order.regionId,                   // Using region directly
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
      customerCode: order.customerCode,
    );
  }
}
