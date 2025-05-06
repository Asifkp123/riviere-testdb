import 'package:riviere/Modules/Cashier(Web)/models/search_tabs_Model.dart';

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

  // factory SearchRouteAndSEModel.convertToSearchRouteAndSEModel(SearchTabsModel order) {
  //   return SearchRouteAndSEModel(
  //       order.queryId,
  //     order.staffsList.first,
  //
  //
  //   );
  // }
}


class SearchSalesmanDetailsModel {
  String docId;
  String staffName;
  String staffPhone;
  List<dynamic> routeNumber;
  List<dynamic> routeNumberIds;
  String region;
  String regionId;
  bool isSelected;
  double creditLimit;
  SearchSalesmanDetailsModel(
      this.docId,
      this.staffName,
      this.staffPhone,
      this.routeNumber,
      this.routeNumberIds,
      this.region,
      this.regionId,
      this.isSelected,
      this.creditLimit,
      );
}