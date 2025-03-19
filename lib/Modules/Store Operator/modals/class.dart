import 'package:ant_design_flutter/ant_design_flutter.dart';

import '../../Admin(web)/views/routes/product_wise_sales_report_for_admin.dart';


class LoadedClass {
  String productId;
  String productName;
  TextEditingController controller;
  String productCategory;
  int quantity;

  LoadedClass({
    this.productId = '',
    this.productName = '',
    this.productCategory = '',
    this.quantity = 0,
  }) : controller = TextEditingController();
}


class UnloadedClass {
  String productId;
  String productName;
  TextEditingController controller;
  String productCategory;
  int quantity;

  UnloadedClass({
    this.productId = '',
    this.productName = '',
    this.productCategory = '',
    this.quantity = 0,
  }) : controller = TextEditingController();
}


class StockTransferClass {
  String? executiveName;
  String? routeNumber;
  String? regionName;
  String? regionId;
  String? transferType;
  String? transferId;
  String? id;
  int? fiveGallonBottle;
  int? emptyFiveGallonBottle;
  final Map<String, dynamic>? otherProducts;
  String? addedBy;
  String? addedByType;
  String? addedDate;
  String? transferTo;
  String? transferStatus;
  String? approvedDate;
  String? approvedBy;
  String? approvedUserType;
  int? unloadedFiveGallonBottle;
  int? unloadedEmptyFiveGallonBottle;

  StockTransferClass({
    this.executiveName,
    this.routeNumber,
    this.regionName,
    this.regionId,
    this.transferType,
    this.transferId,
    this.id,
    this.fiveGallonBottle,
    this.emptyFiveGallonBottle,
    this.otherProducts,
    this.addedBy,
    this.addedByType,
    this.addedDate,
    this.transferTo,
    this.transferStatus,
    this.approvedDate,
    this.approvedBy,
    this.approvedUserType,
    this.unloadedFiveGallonBottle,
    this.unloadedEmptyFiveGallonBottle,
  });
}


class NotificationModel {
  String? id;
  String? title;
  String? message;
  DateTime? time;
  List<String>? routes;
  NotificationModel(
      this.id,
      this.title,
      this.message,
      this.time,
      this.routes,);}