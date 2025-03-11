import 'package:ant_design_flutter/ant_design_flutter.dart';

import '../../Admin(web)/views/routes/product_wise_sales_report_for_admin.dart';


class LoadedClassStoreManager {
  String productId;
  String productName;
  TextEditingController controller;
  String productCategory;
  int quantity;

  LoadedClassStoreManager({
    this.productId = '',
    this.productName = '',
    this.productCategory = '',
    this.quantity = 0,
  }) : controller = TextEditingController();
}


class UnloadedClassStoreManager {
  String productId;
  String productName;
  TextEditingController controller;
  String productCategory;
  int quantity;

  UnloadedClassStoreManager({
    this.productId = '',
    this.productName = '',
    this.productCategory = '',
    this.quantity = 0,
  }) : controller = TextEditingController();
}


class StockTransferClassForStoreManager {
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

  StockTransferClassForStoreManager({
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

class InventoryProductsClass{
  String productId;
  String productName;
  TextEditingController controller;
  String productCategory;
  int quantity;
  InventoryProductsClass({
    this.productId = '',
    this.productName = '',
    this.productCategory = '',
    this.quantity = 0,
  }) : controller = TextEditingController();
}