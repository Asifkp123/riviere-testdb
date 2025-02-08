class RegionModel{
  String regionId;
  String regionName;
  RegionModel(this.regionId,this.regionName);
}

class JobRollModel {
  String jobRollId;
  String jobRollTitle;
  JobRollModel(this.jobRollId, this.jobRollTitle);
}



class BuildingsDetails{
  String buildingId;
  String buldingRegion;
  String buldingRegionId;
  String buildingName;
  String buildingNumber;
  String buildingLatitude;
  String buildingLongitude;
  String buildingAddress;
  BuildingsDetails(
      this.buildingId,
      this.buldingRegion,
      this.buldingRegionId,
      this.buildingName,
      this.buildingNumber,
      this.buildingLatitude,
      this.buildingLongitude,
      this.buildingAddress,
      );
}

class StaffDetailsClass {
   String staffJobRole;
   String staffId;
   String staffRegion;
   String staffRegionId;
   String staffEmployeeId;
   String staffEmiratesId;
   String staffName;
   String staffImage;
   String staffPhoneNumber;
   String staffWhatsappNumber;
   String staffRoute;
   String staffRouteId;
   String activeCustomer;
   bool isDeactivated = false;

  // Constructor
  StaffDetailsClass(
     this.staffJobRole,
     this.staffId,
     this.staffRegion,
     this.staffRegionId,
     this.staffEmployeeId,
     this.staffEmiratesId,
     this.staffName,
     this.staffImage,
     this.staffPhoneNumber,
     this.staffWhatsappNumber,
     this.staffRoute,
     this.staffRouteId,
     this.activeCustomer,
      {this.isDeactivated = false}

  );
  }


class RouteDetails {
  String routeId;
  String routeNo;
  String region;
  String routeName;
  String addedBy;
  DateTime addedDate;

  RouteDetails(
    this.routeId,
    this.routeNo,
    this.region,
    this.routeName,
    this.addedBy,
    this.addedDate,
  );
}

class CustomerTypeModel {
  String custId;
  String custName;
  CustomerTypeModel(this.custId,this.custName);
}

class SupplierModel {
  String supplierId;
  String SupplierName;
  SupplierModel(this.supplierId,this.SupplierName);
}
