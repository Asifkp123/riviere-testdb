import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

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



// for manager.......Pending ....

class TransferModel {
  String? id;
  String? transferId;
  String? transferType;
  String? transferStatus;
  String? transferTo;
  String? routeNumber;
  String? executiveName;
  String? addedBy;
  String? addedByType;
  Timestamp? addedDate;
  String? approvedBy;
  String? approvedDate;
  String? approvedUserType;
  String? regionId;
  String? regionName;
  int? fiveGallonBottle;
  int? emptyFiveGallonBottle;
  List<dynamic>? otherProducts;

  TransferModel({
    this.id,
    this.transferId,
    this.transferType,
    this.transferStatus,
    this.transferTo,
    this.routeNumber,
    this.executiveName,
    this.addedBy,
    this.addedByType,
    this.addedDate,
    this.approvedBy,
    this.approvedDate,
    this.approvedUserType,
    this.regionId,
    this.regionName,
    this.fiveGallonBottle,
    this.emptyFiveGallonBottle,
    this.otherProducts,
  });

  factory TransferModel.fromJson(Map<String, dynamic> data) {
    return TransferModel(
      id: data['ID'] ?? '',
      transferId: data['TRANSFER_ID'] ?? '',
      transferType: data['TRANSFER_TYPE'] ?? '',
      transferStatus: data['TRANSFER_STATUS'] ?? '',
      transferTo: data['TRANSFER_TO'] ?? '',
      routeNumber: data['ROUTE_NUMBER'] ?? '',
      executiveName: data['SALES_EXECUTIVE_NAME'] ?? '',
      addedBy: data['ADDED_BY'] ?? '',
      addedByType: data['ADDED_BY_TYPE'] ?? '',
      addedDate: data['ADDED_DATE'] != null ? data['ADDED_DATE'] as Timestamp : null,
      approvedBy: data['APPROVED_BY'] ?? '',
      approvedDate: data['APPROVED_DATE'] ?? '',
      approvedUserType: data['APPROVED_USER_TYPE'] ?? '',
      regionId: data['REGION_ID'] ?? '',
      regionName: data['REGION_NAME'] ?? '',
      fiveGallonBottle: data['LOADED_FIVE_GALLON_BOTTLE'] ?? 0,
      emptyFiveGallonBottle: data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
      otherProducts: data['OTHER_PRODUCTS'] ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ID': id,
      'TRANSFER_ID': transferId,
      'TRANSFER_TYPE': transferType,
      'TRANSFER_STATUS': transferStatus,
      'TRANSFER_TO': transferTo,
      'ROUTE_NUMBER': routeNumber,
      'SALES_EXECUTIVE_NAME': executiveName,
      'ADDED_BY': addedBy,
      'ADDED_BY_TYPE': addedByType,
      'ADDED_DATE': addedDate,
      'APPROVED_BY': approvedBy,
      'APPROVED_DATE': approvedDate,
      'APPROVED_USER_TYPE': approvedUserType,
      'REGION_ID': regionId,
      'REGION_NAME': regionName,
      'LOADED_FIVE_GALLON_BOTTLE': fiveGallonBottle,
      'EMPTY_FIVE_GALLON_BOTTLE': emptyFiveGallonBottle,
      'OTHER_PRODUCTS': otherProducts,
    };
  }
}

class TransferModel2 {
  String? id;
  String? transferId;
  String? transferType;
  String? transferStatus;
  String? transferTo;
  List? routeNumber;
  List? participants;
  String? executiveName;
  String? addedBy;
  String? addedByType;
  DateTime? addedDate;
  String? approvedBy;
  DateTime? approvedDate;
  String? approvedUserType;
  String? regionId;
  String? regionName;
  int? fiveGallonBottle;
  int? emptyFiveGallonBottle;
  List? otherProducts;

  TransferModel2({
    this.id,
    this.transferId,
    this.transferType,
    this.transferStatus,
    this.transferTo,
    this.routeNumber,
    this.participants,
    this.executiveName,
    this.addedBy,
    this.addedByType,
    this.addedDate,
    this.approvedBy,
    this.approvedDate,
    this.approvedUserType,
    this.regionId,
    this.regionName,
    this.fiveGallonBottle,
    this.emptyFiveGallonBottle,
    this.otherProducts,
  });

  factory TransferModel2.fromJson(Map data) {
    return TransferModel2(
      id: data['ID'] ?? '',
      transferId: data['TRANSFER_ID'] ?? '',
      transferType: data['TRANSFER_TYPE'] ?? '',
      transferStatus: data['TRANSFER_STATUS'] ?? '',
      transferTo: data['TRANSFER_TO'] ?? '',
      routeNumber: data['ROUTE_NUMBER'] ?? '',
      participants: data['PARTICIPANTS'] ?? [],
      executiveName: data['SALES_EXECUTIVE_NAME'] ?? '',
      addedBy: data['ADDED_BY'] ?? '',
      addedByType: data['ADDED_BY_TYPE'] ?? '',
      addedDate: data['ADDED_DATE'] != null
          ? (data['ADDED_DATE'] is Timestamp
          ? data['ADDED_DATE'].toDate()
          : DateTime.tryParse(data['ADDED_DATE']))
          : null,
      approvedBy: data['APPROVED_BY'] ?? '',
      approvedDate:data['APPROVED_BY'] != null
          ? (data['APPROVED_BY'] is Timestamp
          ? data['APPROVED_BY'].toDate()
          : DateTime.tryParse(data['APPROVED_BY']))
          : null,
      approvedUserType: data['APPROVED_USER_TYPE'] ?? '',
      regionId: data['REGION_ID'] ?? '',
      regionName: data['REGION_NAME'] ?? '',
      fiveGallonBottle: data['LOADED_FIVE_GALLON_BOTTLE'] ?? 0,
      emptyFiveGallonBottle: data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
      otherProducts: data['OTHER_PRODUCTS'] ?? [],
    );
  }

  Map toJson() {
    return {
      'ID': id,
      'TRANSFER_ID': transferId,
      'TRANSFER_TYPE': transferType,
      'TRANSFER_STATUS': transferStatus,
      'TRANSFER_TO': transferTo,
      'ROUTE_NUMBER': routeNumber,
      'PARTICIPANTS': participants,
      'SALES_EXECUTIVE_NAME': executiveName,
      'ADDED_BY': addedBy,
      'ADDED_BY_TYPE': addedByType,
      'ADDED_DATE': addedDate,
      'APPROVED_BY': approvedBy,
      'APPROVED_DATE': approvedDate,
      'APPROVED_USER_TYPE': approvedUserType,
      'REGION_ID': regionId,
      'REGION_NAME': regionName,
      'LOADED_FIVE_GALLON_BOTTLE': fiveGallonBottle,
      'EMPTY_FIVE_GALLON_BOTTLE': emptyFiveGallonBottle,
      'OTHER_PRODUCTS': otherProducts,
    };
  }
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
