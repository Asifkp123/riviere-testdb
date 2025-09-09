import '../../Sales Executive/models/customerDetailsModel.dart';

class ServiceAgreementModelForSalesman{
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
}) : fiveGallonBottle = fiveGallonBottle ?? FiveGallonBottleModel(
deposit: 0,
facility: 0,
totalPrice: 0,
totalCount: 0,
depositPrice: 0,
facilityPrice: 0,
);
  factory ServiceAgreementModelForSalesman.fromCustomerModel(CustomerDetailsModel order) {
    return ServiceAgreementModelForSalesman(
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
    );
  }
  factory ServiceAgreementModelForSalesman.fromMap(Map<String, dynamic> map) {
    return ServiceAgreementModelForSalesman(
      billId: map["BILL_ID"] ?? '',
      customerId: map["CUSTOMER_ID"] ?? '',
      customerName: map["CUSTOMER_NAME"] ?? '',
      customerPhone: map["CUSTOMER_PHONE"] ?? '',
      agreementType: map["AGREEMENT_TYPE"] ?? '',
      buildingName: map["BUILDING_NAME"] ?? '',
      buildingNumber: map["BUILDING_NUMBER"] ?? '',
      buildingId: map["BUILDING_ID"] ?? '',
      region: map["REGION"] ?? '',
      landMark: map["LANDMARK"] ?? '',
      roomNumber: map["ROOM_NUMBER"] ?? '',
      route: map["ROUTE_NUMBER"] ?? '',
      floor: map["FLOOR"] ?? '',
      addedDate: (map["ADDED_BY_DATE"] is DateTime)
          ? map["ADDED_BY_DATE"]
          : map["ADDED_BY_DATE"].toDate(),
      fiveGallonBottle: map["FIVE_GALLON_BOTTLE"] != null
          ? FiveGallonBottleModel.fromMap(map["FIVE_GALLON_BOTTLE"])
          : null,
      products: Map<String, dynamic>.from(map["PRODUCTS"] ?? {}),
      isExpanded: false,
      totalPrice: (map["TOTAL_PRICE"] ?? 0).toDouble(),
      serviceDay: map["DELIVERY_DAY"] ?? '',
      email: map["EMAIL_ID"] ?? '',
    );
  }
}
class PhoneOrderModelForSalesManager{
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
  String roomNumber;
  String route;
  String floor;
  DateTime addedDate;
  double totalPrice;
int fiveGallonBottle;
  final Map<String, dynamic> products;
  bool isExpanded;
  String  serviceDay;
  String  email;
  PhoneOrderModelForSalesManager({
      required this.billId,
      required this.customerId,
      required this.customerName,
      required this.customerPhone,
      required this.agreementType,
      required this.buildingName,
      required this.buildingNumber,
      required this.buildingId,
      required this.region,
      required this.landMark,
      required this.roomNumber,
      required this.route,
      required this.floor,
      required this.addedDate,
required this.fiveGallonBottle,
  required this.products,
  required this.isExpanded,
  required this.totalPrice,
  required this.serviceDay,
  required this.email,
});}

class ActivityModelForCustomer{
  String docId;
  String customerId;
  String customerName;
  String customerPhone;
String activityType;
String remark;
String mainIssue;
String shiftLocation;
  DateTime addedDate;
  DateTime vacationToDate;
  DateTime vacationFromDate;

  ActivityModelForCustomer({
      required this.docId,
      required this.customerId,
      required this.customerName,
      required this.customerPhone,
      required this.activityType,
      required this.remark,
      required this.mainIssue,
      required this.shiftLocation,
      required this.addedDate,
      required this.vacationToDate,
      required this.vacationFromDate,

});}

