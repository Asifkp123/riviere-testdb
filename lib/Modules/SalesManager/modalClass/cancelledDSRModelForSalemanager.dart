
import 'package:cloud_firestore/cloud_firestore.dart';

class CancelledDsrModelForSalesManager {
   String billId;
   String customerCategory;
   String cancelType;
   String cancelReason;
   String buildingName;
   String buildingId;
   String buildingNumber;
   String floor;
   String roomNumber;
   String region;
   String regionId;
   String routeNumber;
   int dsrBottle;
   double customerPrice;
   String customerId;
   String customerName;
   String customerPhone;
   DateTime addedDate;
   String whatsappNumber;
   List<dynamic> serviceDay;
   String email;
   String location;
   String street;
   String road;
   String salesman;
   String salesexecutive;
   String salesexecutiveRemark;
   String customerlat;
   String customerlong;
   String addedById;
   String customerResponse;
   String customerResponseUpdateBy;
   String customerResponseUpdatePhone;
   String customerResponseUpdateId;
   Timestamp customerResponseUpdateDate;
   String customerCode;


  CancelledDsrModelForSalesManager(
       this.billId,
       this.customerCategory,
       this.cancelType,
       this.cancelReason,
       this.buildingName,
       this.buildingId,
       this.buildingNumber,
       this.floor,
       this.roomNumber,
       this.region,
       this.regionId,
       this.routeNumber,
       this.dsrBottle,
       this.customerPrice,
       this.customerId,
       this.customerName,
       this.customerPhone,
       this.addedDate,
      this.whatsappNumber,
      this.serviceDay,
      this.email,
      this.location,
      this.street,
      this.road,
      this.salesman,
      this.salesexecutive,
      this.salesexecutiveRemark,
      this.customerlat,
      this.customerlong,
      this.addedById,
      this.customerResponse,
      this.customerResponseUpdateBy,
      this.customerResponseUpdatePhone,
      this.customerResponseUpdateId,
      this.customerResponseUpdateDate, [
      this.customerCode = "",
      ]);
}

class DsrClearanceRequestsModelForSM {
   String docId;
   String customerCategory;
   String executiveRemark;
   String managerRemarkStatus;
   String managerRemark;
   String buildingName;
   String buildingId;
   String buildingNumber;
   String floor;
   String roomNumber;
   String region;
   String regionId;
   String routeNumber;
   int dsrBottle;
   double customerPrice;
   String customerId;
   String customerName;
   String customerPhone;
   DateTime addedDate;
   String whatsappNumber;
   List<dynamic> serviceDay;
   String email;
   String location;
   String street;
   String road;
   String status;
   String customerCode;

   DsrClearanceRequestsModelForSM(
       this.docId,
       this.customerCategory,
       this.executiveRemark,
       this.managerRemarkStatus,
       this.managerRemark,
       this.buildingName,
       this.buildingId,
       this.buildingNumber,
       this.floor,
       this.roomNumber,
       this.region,
       this.regionId,
       this.routeNumber,
       this.dsrBottle,
       this.customerPrice,
       this.customerId,
       this.customerName,
       this.customerPhone,
       this.addedDate,
       this.whatsappNumber,
       this.serviceDay,
       this.email,
       this.location,
       this.street,
       this.road,
       this.status, [
       this.customerCode = "",
       ]);
}
