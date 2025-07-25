import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../Admin(web)/models/adminModels.dart';
import '../../Admin(web)/views/routes/product_wise_sales_report_for_admin.dart';


class LoadedClass {
  String productId;
  Map<String, dynamic>? productPrice;
  Map<String, RegionPrice>? regionalPrices;
  String productName;
  TextEditingController controller;
  String productCategory;
  String subCategoryName;
  String subCategoryId;
  int quantity;
  String transferType;
  String transferId;
  String productImage;

  LoadedClass({
    this.productId = '',
    this.productPrice,
    this.regionalPrices,
    this.productName = '',
    this.productCategory = '',
    this.subCategoryName = '',
    this.subCategoryId= '',
    this.quantity = 0,
    this.transferType = '',
    this.transferId = '',
    this.productImage = '',
  }) : controller = TextEditingController();
}





class UnloadedClass {
  String productId;
  TextEditingController? additionalController;
  String productName;
  Map<String, RegionPrice>? regionalPrices;
  TextEditingController controller;
  String productCategory;
  String subCategoryName;
  String subCategoryId;
  int quantity;
  String transferType;
  String transferId;
  String productImage;
  UnloadedClass({
    this.productId = '',
    this.additionalController,
    this.productName = '',
    this.regionalPrices,
    this.productCategory = '',
    this.subCategoryName = '',
    this.subCategoryId= '',
    this.quantity = 0,
    this.transferType = '',
    this.transferId = '',
    this.productImage = '',
  }) : controller = TextEditingController();
}


class StockTransferClass {
  String? transferToRouteNumber;
  String? transferToExecutiveId;
  String? dailyClosingStatus;
  String? dailyClosingUpdatedByType;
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
  int? saleProductQuantity;

  StockTransferClass({
    this.transferToRouteNumber,
    this.transferToExecutiveId,
    this.dailyClosingStatus,
    this.dailyClosingUpdatedByType,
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
     this.saleProductQuantity,
  });
}

class StockItem {
  final String name;
  final String productId;
  final String categoryId;
  final String categoryName;
  final int stock;
  final DateTime lastUpdated;
  final String productImageBase64;
  final String productImage;


  StockItem({
    required this.name,
    required this.productId,
    required this.categoryId,
    required this.categoryName,
    required this.stock,
    required this.lastUpdated,
    required this.productImageBase64,
    required this.productImage,
  });

  factory StockItem.fromMap(Map<String, dynamic> map) {
    return StockItem(
      name: map['NAME'] ?? '',
      productId: map['PRODUCT_ID'] ?? '',
      categoryId: map['PRODUCT_CATEGORY_ID'] ?? '',
      categoryName: map['PRODUCT_CATEGORY_NAME'] ?? '',
      stock: map['STOCK'] ?? 0,
      productImageBase64: map['PRODUCT_IMAGE_BASE64'] ?? "",
      productImage: map['PRODUCT_IMAGE'] ?? "",
      lastUpdated: map['LAST_UPDATE'] is Timestamp
          ? (map['LAST_UPDATE'] as Timestamp).toDate()
          : DateTime.now(),

    );
  }
}

class DriverStock {
  final String driverId;
  final String driverName;
  final String regionId;
  final String regionName;
  final List<String> routes;
  final List<String> routeIds;
  final int filledFiveGallonStock;
  final int emptyFiveGallonStock;
  final List<StockItem> petBottles;
  final List<StockItem> accessories;
  final List<StockItem> others;
  final DateTime lastUpdated;

  DriverStock({
    required this.driverId,
    required this.driverName,
    required this.regionId,
    required this.regionName,
    required this.routes,
    required this.routeIds,
    required this.filledFiveGallonStock,
    required this.emptyFiveGallonStock,
    required this.petBottles,
    required this.accessories,
    required this.others,
    required this.lastUpdated,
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
  List? otherProducts;
  String? transferToRoute;
  String? transferToRouteId;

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
    this.transferToRoute,
    this.transferToRouteId,
  });

  factory TransferModel.fromJson(Map data) {
    try {

      for (var key in data.keys) {
        // print("Field $key has type: ${data[key]?.runtimeType}");
      }


      var approvedBy = data['APPROVED_BY'];
      if (approvedBy is List) {
        approvedBy = approvedBy.isNotEmpty ? approvedBy.first.toString() : '';
      }

      var approvedDate = data['APPROVED_DATE'];
      if (approvedDate is List) {
        approvedDate = approvedDate.isNotEmpty ? approvedDate.first.toString() : '';
      }

      var approvedUserType = data['APPROVED_USER_TYPE'];
      if (approvedUserType is List) {
        approvedUserType = approvedUserType.isNotEmpty ? approvedUserType.first.toString() : '';
      }

      var transferId = data['TRANSFER_ID'];
      if (transferId is List) {
        transferId = transferId.isNotEmpty ? transferId.first.toString() : '';
      }

      return TransferModel(
        id: data['ID'] is List ? data['ID'].first.toString() : data['ID'] ?? '',
        transferId: data['TRANSFER_ID'] is List ? data['TRANSFER_ID'].first.toString() : data['TRANSFER_ID']?.toString() ?? '',
        transferType: data['TRANSFER_TYPE'] is List ? data['TRANSFER_TYPE'].first.toString() : data['TRANSFER_TYPE'] ?? '',
        transferStatus: data['TRANSFER_STATUS'] is List ? data['TRANSFER_STATUS'].first.toString() : data['TRANSFER_STATUS'] ?? '',
        transferTo: data['TRANSFER_TO'] is List ? data['TRANSFER_TO'].first.toString() : data['TRANSFER_TO'] ?? '',
        routeNumber: data['ROUTE_NUMBER'] is List ? data['ROUTE_NUMBER'].first.toString() : data['ROUTE_NUMBER'] ?? '',
        executiveName: data['SALES_EXECUTIVE_NAME'] is List ? data['SALES_EXECUTIVE_NAME'].first.toString() : data['SALES_EXECUTIVE_NAME'] ?? '',
        addedBy: data['ADDED_BY'] is List ? data['ADDED_BY'].first.toString() : data['ADDED_BY'] ?? '',
        addedByType: data['ADDED_BY_TYPE'] is List ? data['ADDED_BY_TYPE'].first.toString() : data['ADDED_BY_TYPE'] ?? '',
        addedDate: data['ADDED_DATE'] != null ?
        (data['ADDED_DATE'] is Timestamp ? data['ADDED_DATE'] : null) : null,
        approvedBy: approvedBy is String ? approvedBy : approvedBy?.toString() ?? '',
        approvedDate: approvedDate is String ? approvedDate : approvedDate?.toString() ?? '',
        approvedUserType: approvedUserType is String ? approvedUserType : approvedUserType?.toString() ?? '',
        regionId: data['REGION_ID'] is List ? data['REGION_ID'].first.toString() : data['REGION_ID'] ?? '',
        regionName: data['REGION_NAME'] is List ? data['REGION_NAME'].first.toString() : data['REGION_NAME'] ?? '',
        fiveGallonBottle: data['FILLED_FIVE_GALLON_BOTTLE'] is int ? data['FILLED_FIVE_GALLON_BOTTLE'] :
        (data['FILLED_FIVE_GALLON_BOTTLE'] is String ? int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE']) ?? 0 : 0),
        emptyFiveGallonBottle: data['EMPTY_FIVE_GALLON_BOTTLE'] is int ? data['EMPTY_FIVE_GALLON_BOTTLE'] :
        (data['EMPTY_FIVE_GALLON_BOTTLE'] is String ? int.tryParse(data['EMPTY_FIVE_GALLON_BOTTLE']) ?? 0 : 0),
        otherProducts: data['OTHER_PRODUCTS'] ?? [],
        transferToRoute: data['TRANSFER_TO_ROUTE_NUMBER'] is List ? data['TRANSFER_TO_ROUTE_NUMBER'].first.toString() : data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
        transferToRouteId: data['TRANSFER_TO_ROUTE_ID'] is List ? data['TRANSFER_TO_ROUTE_ID'].first.toString() : data['TRANSFER_TO_ROUTE_ID'] ?? '',
      );
    } catch (e, stackTrace) {
      print("Error in TransferModel.fromJson: $e");
      print("Stack trace: $stackTrace");
      rethrow;
    }
  }

  Map toJson() {
    try {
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
        'FILLED_FIVE_GALLON_BOTTLE': fiveGallonBottle,
        'EMPTY_FIVE_GALLON_BOTTLE': emptyFiveGallonBottle,
        'OTHER_PRODUCTS': otherProducts,
      };
    } catch (e) {
      print("Error in TransferModel.toJson: $e");
      rethrow;
    }
  }
}


class TransferModel2 {
  String? id;
  String? transferId;
  String? transferType;
  String? transferStatus;
  String? transferTo;
  String? routeNumber;
  List? participants;
  String? executiveName;
  String? addedBy;
  String? addedByType;
  DateTime? addedDate;
  String? approvedBy;
  DateTime? approvedDate;
  String? approvedUserType;
  String? regionId;
  String? transferToRegionId;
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
    this.transferToRegionId,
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
      routeNumber: data['ROUTE_NUMBER']?.toString() ?? '',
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
      transferToRegionId: data['TRANSFER_TO_REGION_ID'] ?? '',
      regionName: data['REGION_NAME'] ?? '',
      fiveGallonBottle: data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0,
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
      'TRANSFER_TO_REGION_ID': transferToRegionId,
      'REGION_NAME': regionName,
      'FILLED_FIVE_GALLON_BOTTLE': fiveGallonBottle,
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
class ProductStock {
  final String productId;
  final String name;
  final String categoryName;
  final int stock;
  final DateTime lastUpdated;
  final String productImage;

  ProductStock({
    required this.productId,
    required this.name,
    required this.categoryName,
    required this.stock,
    required this.lastUpdated,
    required this.productImage,
  });

  factory ProductStock.fromMap(Map<String, dynamic> map) {
    return ProductStock(
      productId: map['PRODUCT_ID'] ?? '',
      name: map['NAME'] ?? '',
      categoryName: map['PRODUCT_CATEGORY_NAME'] ?? '',
      stock: map['STOCK'] ?? 0,
      lastUpdated: map['LAST_UPDATE'] is Timestamp
          ? (map['LAST_UPDATE'] as Timestamp).toDate()
          : DateTime.now(),
      productImage: map['PRODUCT_IMAGE'] ?? '',
    );
  }
}





class StockTransferClassForReport {
  String? transferToRouteNumber;
  String? transferToExecutiveId;
  String? dailyClosingStatus;
  String? dailyClosingUpdatedByType;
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
  int? saleProductQuantity;

  StockTransferClassForReport({
    this.transferToRouteNumber,
    this.transferToExecutiveId,
    this.dailyClosingStatus,
    this.dailyClosingUpdatedByType,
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
    this.saleProductQuantity,
  });

  factory StockTransferClassForReport.fromMap(Map<String, dynamic> data) {
    return StockTransferClassForReport(
      transferToRouteNumber: data['TRANSFER_TO_ROUTE_NUMBER']?.toString(),
      transferToExecutiveId: data['TRANSFER_TO_EXECUTIVE_ID']?.toString(),
      dailyClosingStatus: data['DAILY_CLOSING_STATUS']?.toString(),
      dailyClosingUpdatedByType: data['DAILY_CLOSING_UPDATED_BY_TYPE']?.toString(),
      executiveName: data['EXECUTIVE_NAME']?.toString(),
      routeNumber: data['ROUTE_NUMBER']?.toString(),
      regionName: data['REGION_NAME']?.toString(),
      regionId: data['REGION_ID']?.toString(),
      transferType: data['TRANSFER_TYPE']?.toString(),
      transferId: data['TRANSFER_ID']?.toString(),
      id: data['ID']?.toString(),
      fiveGallonBottle: int.tryParse(data['FILLED_FIVE_GALLON_BOTTLE']?.toString() ?? '0'),
      emptyFiveGallonBottle: int.tryParse(data['EMPTY_FIVE_GALLON_BOTTLE']?.toString() ?? '0'),
      otherProducts: data.containsKey('OTHER_PRODUCTS') ? {'OTHER_PRODUCTS': data['OTHER_PRODUCTS']} : null,
      addedBy: data['ADDED_BY']?.toString(),
      addedByType: data['ADDED_BY_TYPE']?.toString(),
      addedDate: data['ADDED_DATE']?.toString(),
      transferTo: data['TRANSFER_TO']?.toString(),
      transferStatus: data['TRANSFER_STATUS']?.toString(),
      approvedDate: data['APPROVED_DATE']?.toString(),
      approvedBy: data['APPROVED_BY']?.toString(),
      approvedUserType: data['APPROVED_USER_TYPE']?.toString(),
      unloadedFiveGallonBottle: int.tryParse(data['UNLOADED_FIVE_GALLON_BOTTLE']?.toString() ?? '0'),
      unloadedEmptyFiveGallonBottle: int.tryParse(data['UNLOADED_EMPTY_FIVE_GALLON_BOTTLE']?.toString() ?? '0'),
      saleProductQuantity: int.tryParse(data['SALE_PRODUCT_QUANTITY']?.toString() ?? '0'),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'TRANSFER_TO_ROUTE_NUMBER': transferToRouteNumber,
      'TRANSFER_TO_EXECUTIVE_ID': transferToExecutiveId,
      'DAILY_CLOSING_STATUS': dailyClosingStatus,
      'DAILY_CLOSING_UPDATED_BY_TYPE': dailyClosingUpdatedByType,
      'EXECUTIVE_NAME': executiveName,
      'ROUTE_NUMBER': routeNumber,
      'REGION_NAME': regionName,
      'REGION_ID': regionId,
      'TRANSFER_TYPE': transferType,
      'TRANSFER_ID': transferId,
      'ID': id,
      'FILLED_FIVE_GALLON_BOTTLE': fiveGallonBottle,
      'EMPTY_FIVE_GALLON_BOTTLE': emptyFiveGallonBottle,
      'OTHER_PRODUCTS': otherProducts?['OTHER_PRODUCTS'],
      'ADDED_BY': addedBy,
      'ADDED_BY_TYPE': addedByType,
      'ADDED_DATE': addedDate,
      'TRANSFER_TO': transferTo,
      'TRANSFER_STATUS': transferStatus,
      'APPROVED_DATE': approvedDate,
      'APPROVED_BY': approvedBy,
      'APPROVED_USER_TYPE': approvedUserType,
      'UNLOADED_FIVE_GALLON_BOTTLE': unloadedFiveGallonBottle,
      'UNLOADED_EMPTY_FIVE_GALLON_BOTTLE': unloadedEmptyFiveGallonBottle,
      'SALE_PRODUCT_QUANTITY': saleProductQuantity,
    };
  }
}