class CorporateCustomerModel {
  String id;
  String email;
  String staffId;
  String staffName;
  String staffPhoneNumber;
  String addedDate;
  String addedByAdminType;
  String designation;
  String authorityName;
  String customerStatus;
  String customerName;
  String customerPhone;
  String customerCategory;
  String dsr;
  String buildingName;
  String buildingNumber;
  DateTime addedTime;
  List<FiveGallonBottleModel> fiveGallonBottle;
  String emailId;
  String bachelor;
  String existingCustomer;
  String whatsappNumber;
  String region;
  String regionId;
  String routeNumber;
  String streetName;
  String mainRoad;
  String landMark;
  String floor;
  String roomNumber;
  String dndStatus;
  String remarks;
  String deliveryDay;
  String location;
  double customerPrice;
  double totalPrice;
  double currentWeeklyConsumption;
  double currentPrize;
  double latitude;
  double longitude;
  String buildingLocation;
  String currentSupplier;
  DateTime followUpDate;
  double totalAmount;
  String customerId;
  String paymentStatus;
  DateTime? paymentUpdatedDate;
  String paymenMethod;
  double grandTotal;
  int dsrBottles;
  DateTime? lastServiceDate;
  String dueDate;
  String routeId;
  String poNumber;
  String paymentTerm;


  CorporateCustomerModel(
    this.id,
    this.email,
    this.staffId,
    this.staffName,
    this.staffPhoneNumber,
    this.addedDate,
    this.addedByAdminType,
    this.designation,
    this.authorityName,
    this.customerStatus,
    this.customerName,
    this.customerPhone,
    this.customerCategory,
    this.dsr,
    this.buildingName,
    this.buildingNumber,
    this.addedTime,
    this.fiveGallonBottle,
    this.emailId,
    this.bachelor,
    this.existingCustomer,
    this.whatsappNumber,
    this.region,
    this.regionId,
    this.routeNumber,
    this.streetName,
    this.mainRoad,
    this.landMark,
    this.floor,
    this.roomNumber,
    this.dndStatus,
    this.remarks,
    this.deliveryDay,
    this.location,
    this.customerPrice,
      this.totalPrice,
    this.currentWeeklyConsumption,
    this.currentPrize,
    this.latitude,
    this.longitude,
    this.buildingLocation,
    this.currentSupplier,
    this.followUpDate,
    this.totalAmount,
    this.customerId,
    this.paymentStatus,
    this.paymentUpdatedDate,
    this.paymenMethod,
      this.grandTotal,
      this.dsrBottles,
      this.lastServiceDate,
      this.dueDate,
      this.routeId,
      this.poNumber,
      this.paymentTerm,

  );
}

class FiveGallonBottleModel {
  double deposit;
  double depositPrice;
  double facility;
  double facilityPrice;
  double totalCount;
  double totalPrice;

  FiveGallonBottleModel(
    this.deposit,
    this.depositPrice,
    this.facility,
    this.facilityPrice,
    this.totalCount,
    this.totalPrice,
  );
}
