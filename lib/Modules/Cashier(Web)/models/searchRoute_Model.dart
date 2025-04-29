class SearchRouteAndSEModel {
  String docId;
   String staffName;
   double creditLimit;
  List<dynamic> routeNumber;
  String region;
  String regionId;
  String searchType;

  SearchRouteAndSEModel(
      this.docId,
      this.staffName,
      this.creditLimit,
      this.routeNumber,
      this.region,
      this.regionId,
      this.searchType,
      );
}


class SearchSalesmanDetailsModel {
  String docId;
  String staffName;
  List<dynamic> routeNumber;
  List<dynamic> routeNumberIds;
  String region;
  String regionId;
  bool isSelected;
  SearchSalesmanDetailsModel(
      this.docId,
      this.staffName,
      this.routeNumber,
      this.routeNumberIds,
      this.region,
      this.regionId,
      this.isSelected,
      );
}