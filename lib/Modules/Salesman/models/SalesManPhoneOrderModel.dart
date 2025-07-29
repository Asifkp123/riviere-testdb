import '../../Sales Executive/models/customerDetailsModel.dart';

class SalesManPhoneOrderModel{
String phoneOrderId;
String customerId;
String customerName;
String customerPhone;
String customerCategory;
String phoneOrderStatus;
String region;
String regionId;
String buildingName;
String buildingNumber;
String buildingId;
String roomNumber;
String route;
String floor;
String deliveryTime;
String customerStatus;
String dndStatus;
DateTime orderByDate;
int fiveGallonBottle;
int dsrBottles;
double customerPrice;
String cancelReason;
String cancelType;
DateTime dateTime;
String whatsappNumber;
String serviceDay;
String email;
String location;
String street;
String road;
String salesman;
String salesexecutive;
String customerlat;
String customerlong;
String urgentOrder;
SalesManPhoneOrderModel(this.phoneOrderId,this.customerId,this.customerName,
    this.customerCategory,this.customerPhone,this.phoneOrderStatus,this.region,
    this.regionId,this.buildingName,
    this.buildingNumber,
    this.buildingId,
    this.roomNumber,
    this.route,this.floor,
    this.deliveryTime,
    this.customerStatus,
    this.dndStatus,
    this.orderByDate,
     this.fiveGallonBottle,
     this.dsrBottles,
    this.customerPrice,
    this.cancelReason,
    this.cancelType,
    this.dateTime,
    this.whatsappNumber,
    this.serviceDay,
    this.email,
    this.location,
    this.street,
    this.road,
    this.salesman,
    this.salesexecutive,
    this.customerlat,
    this.customerlong,
    this.urgentOrder,
    );
}