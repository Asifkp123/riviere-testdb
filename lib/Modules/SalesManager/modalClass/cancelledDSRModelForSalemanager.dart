
class CancelledModel {
   String billId;
   String customerCategory;
   String cancelType;
   DateTime cancelReason;
   String buildingName;
   String floor;
   String roomNumber;
   String region;
   String regionId;
   String routeNumber;
   double dsrBottle;
   double customerPrice;
   String customerId;
   DateTime addedDate;

  CancelledModel( this.cancelReason,
       this.billId,
       this.customerCategory,
       this.cancelType,
       this.buildingName,
       this.floor,
       this.roomNumber,
       this.region,
       this.regionId,
       this.routeNumber,
       this.dsrBottle,
       this.customerPrice,
       this.customerId,
       this.addedDate,);
}