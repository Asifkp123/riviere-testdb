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