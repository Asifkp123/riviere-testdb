class RoutesModel {
  List<dynamic> routsList;
  String region;
  RoutesModel(
      this.routsList,
      this.region,
      );
}

class NotificationModelForSe{
  String  notificationID;
  String  title;
  String  description;
  List<dynamic> region;
  List<dynamic> regionId;
  List<dynamic> routes;
  List<dynamic> viewedBy;
  String addedBy;
  DateTime addedDate;
  NotificationModelForSe(
      this.notificationID,
      this.title,
      this.description,
      this.region,
      this.regionId,
      this.routes,
      this.viewedBy,
      this.addedBy,
      this.addedDate,
      );
}


