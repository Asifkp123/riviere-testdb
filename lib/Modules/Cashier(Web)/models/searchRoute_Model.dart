class SearchRouteAndSEModel {
  String docId;
   String staffName;
   String staffId;
   String staffPhone;
   double creditLimit;
  List<dynamic> routeNumber;
  String region;
  String regionId;
  String searchType;

  SearchRouteAndSEModel(
      this.docId,
      this.staffName,
      this.staffId,
      this.staffPhone,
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
  double creditLimit;
  SearchSalesmanDetailsModel(
      this.docId,
      this.staffName,
      this.routeNumber,
      this.routeNumberIds,
      this.region,
      this.regionId,
      this.isSelected,
      this.creditLimit,
      );
}