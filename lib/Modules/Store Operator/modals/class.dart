import 'package:ant_design_flutter/ant_design_flutter.dart';

import '../../Admin(web)/views/routes/product_wise_sales_report_for_admin.dart';


class LoadedClass {
  String productId;
  String productName;
  TextEditingController controller;
  String productCategory;
  int quantity;
  String transferType;
  String transferId;

  LoadedClass({
    this.productId = '',
    this.productName = '',
    this.productCategory = '',
    this.quantity = 0,
    this.transferType = '',
    this.transferId = '',
  }) : controller = TextEditingController();
}


class UnloadedClass {
  String productId;
  String productName;
  TextEditingController controller;
  String productCategory;
  int quantity;
  String transferType;
  String transferId;

  UnloadedClass({
    this.productId = '',
    this.productName = '',
    this.productCategory = '',
    this.quantity = 0,
    this.transferType = '',
    this.transferId = '',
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
  late final Map<String, dynamic>? otherProducts;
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



class TransferReportClass {
  String? slNo;
  String? date;
  String? time;
  String? executiveName;
  String? loaded;
  String? unloaded;
  String? total;
  TransferReportClass(
      this.slNo,
      this.date,
      this.time,
      this.executiveName,
      this.loaded,
      this.unloaded,
      this.total,
      );
  }
class ReportClass {
  final String date;
  final String time;
  final String route;
  final String salesExecutiveName;
  final int loaded;
  final int unloaded;
  final String transferType;
  final String id;
  final String productName;
  final String productCategory;
  final bool isSubProduct;
  final List<OtherProduct> otherProducts;

  ReportClass({
    required this.date,
    required this.time,
    required this.route,
    required this.salesExecutiveName,
    required this.loaded,
    required this.unloaded,
    required this.transferType,
    required this.id,
    this.productName = '',
    this.productCategory = '',
    this.isSubProduct = false,
    this.otherProducts = const [],
  });
}

class OtherProduct {
  final String productName;
  final String productCategory;
  final int quantity;
  final String transferType;

  OtherProduct({
    required this.productName,
    required this.productCategory,
    required this.quantity,
    required this.transferType,
  });
}

  /// Report section.................
