class RegionModel {
  String regionId;
  String regionName;
  RegionModel(this.regionId, this.regionName);
}

class BuildingsDetails {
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
  CustomerTypeModel(this.custId, this.custName);
}
