class RegionModel{
  String regionId;
  String regionName;
  RegionModel(this.regionId,this.regionName);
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

class CustomerTypeModel{
  String custId;
  String custName;
  CustomerTypeModel(this.custId,this.custName);
}