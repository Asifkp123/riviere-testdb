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
  String itemCode;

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
    this.itemCode = '',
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
  String itemCode;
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
    this.itemCode = '',
  }) : controller = TextEditingController();
}


class StockTransferClass {
  String? transferToRouteNumber;
  String? transferToRouteId;
  String? transferToExecutiveId;
  String? dailyClosingStatus;
  String? dailyClosingUpdatedByType;
  String? executiveName;
  String? routeNumber;
  String? routeId;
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
  final DateTime? actualAddedDate;

  StockTransferClass({
    this.transferToRouteNumber,
    this.transferToRouteId,
    this.transferToExecutiveId,
    this.dailyClosingStatus,
    this.dailyClosingUpdatedByType,
    this.executiveName,
    this.routeNumber,
    this.routeId,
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
    this.actualAddedDate,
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
      name: map['PRODUCT_NAME'] ?? map['NAME'] ?? '',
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
  final List<CouponItem> coupons;
  final List<StockItem> serviceCoolers;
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
    required this.coupons,
    required this.serviceCoolers,
    required this.lastUpdated,
  });

  @override
  String toString() {
    return '''
DriverStock Details:
-----------------------------------
Driver: $driverName ($driverId)
Region: $regionName ($regionId)
Routes: ${routes.join(', ')}
Route IDs: ${routeIds.join(', ')}
-----------------------------------
Stock - 5 Gallon:
  Filledddddddddddddd: $filledFiveGallonStock
  Empty:  $emptyFiveGallonStock
-----------------------------------
Lists:
  Pet Bottles: ${petBottles.length} items
  Accessories: ${accessories.length} items
  Others:      ${others.length} items
  Coupons:     ${coupons.length} items
Last Updated: ${lastUpdated.toLocal()}
-----------------------------------
''';
  }
}
class CouponItem {
  final String couponId;
  final String name;
  final String serialNumber;
  final int leafCount;
  int stock;
  final String image;

  CouponItem({
    required this.couponId,
    required this.name,
    required this.serialNumber,
    required this.leafCount,
    required this.stock,
    required this.image,
  });

  CouponItem copyWith({
    String? couponId,
    String? name,
    String? serialNumber,
    int? leafCount,
    int? stock,
    String? image,
  }) {
    return CouponItem(
      couponId: couponId ?? this.couponId,
      name: name ?? this.name,
      serialNumber: serialNumber ?? this.serialNumber,
      leafCount: leafCount ?? this.leafCount,
      stock: stock ?? this.stock,
      image: image ?? this.image,
    );
  }

  factory CouponItem.fromMap(Map<String, dynamic> map) {
    int rawStock = 0;
    if (map['STOCK'] is num) {
      rawStock = (map['STOCK'] as num).toInt();
    }
    return CouponItem(
      couponId: map['COUPON_ID'] ?? '',
      name: map['NAME'] ?? '',
      serialNumber: map['SERIAL_NUMBER'] ?? '',
      leafCount: map['LEAF_COUNT'] ?? 0,
      stock: rawStock < 0 ? 0 : rawStock,
      image: map['COUPON_IMAGE'] ?? '',
    );
  }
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
  String? addedByName;
  String? addedType;
  String? addedDate;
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


  String? transferToCashierId;
  String? transferToCashierName;
  List? coupons;
  String? transferToStaffName;
  String? type;
  String? rejectedBy;
  String? rejectedDate;
  String? rejectedUserType;
  List? bookIds;
  String? startBookNumber;
  String? endBookNumber;
  String? seriesName;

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
    this.addedByName,
    this.addedType,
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
    this.transferToCashierId,
    this.transferToCashierName,
    this.coupons,
    this.transferToStaffName,
    this.type,
    this.rejectedBy,
    this.rejectedDate,
    this.rejectedUserType,
    this.bookIds,
    this.startBookNumber,
    this.endBookNumber,
    this.seriesName,
  });

  factory TransferModel.fromJson(Map data) {
    try {
      String safeGet(dynamic value) {
        if (value == null) return '';
        if (value is List) {
          return value.isNotEmpty ? value.first.toString() : '';
        }
        return value.toString();
      }

      int safeInt(dynamic value) {
        if (value == null) return 0;
        if (value is int) return value;
        if (value is String) return int.tryParse(value) ?? 0;
        return 0;
      }

      dynamic getFirstNonEmpty(List<dynamic> items) {
        for (var item in items) {
          if (item != null && item != '' && item != 'null') {
            return item;
          }
        }
        return null;
      }

      String parseDateField(dynamic value) {
        if (value == null || value == '' || value == 'null') return '';
        if (value is Timestamp) {
          return value.toDate().toString();
        }
        if (value is int) {
          return DateTime.fromMillisecondsSinceEpoch(value).toString();
        }
        return value.toString();
      }

      return TransferModel(
        id: safeGet(data['ID']),
        transferId: safeGet(data['TRANSFER_ID']),
        transferType: safeGet(data['TRANSFER_TYPE']),
        transferStatus: safeGet(data['TRANSFER_STATUS']),
        transferTo: safeGet(data['TRANSFER_TO']),
        routeNumber: safeGet(data['ROUTE_NUMBER']),
        executiveName: safeGet(data['SALES_EXECUTIVE_NAME']),
        addedBy: safeGet(data['ADDED_BY']),
        addedByType: safeGet(data['ADDED_BY_TYPE']),
        addedByName: safeGet(data['ADDED_BY_NAME']),
        addedType: safeGet(data['ADDED_TYPE'] ?? data['ADDED_BY_TYPE'] ?? data['TYPE']),
        addedDate: parseDateField(getFirstNonEmpty([
          data['ADDED_BY_DATE'],
          data['ADDED_DATE'],
          data['ADDED_BY_DATE_MILLIS'],
          data['ADDED_DATE_MILLIS'],
          data['DATE'],
        ])),
        approvedBy: safeGet(data['APPROVED_BY']),
        approvedDate: parseDateField(getFirstNonEmpty([
          data['APPROVED_DATE'],
          data['APPROVED_REJECTED_DATE'],
          data['APPROVED_DATE_MILLIS'],
        ])),
        approvedUserType: safeGet(data['APPROVED_USER_TYPE']),
        rejectedBy: safeGet(data['REJECTED_BY_NAME'] ?? data['REJECTED_BY']),
        rejectedDate: parseDateField(getFirstNonEmpty([
          data['REJECTED_DATE'],
          data['APPROVED_REJECTED_DATE'],
          data['REJECTED_DATE_MILLIS'],
        ])),
        rejectedUserType: safeGet(data['REJECTED_USER_TYPE']),
        regionId: safeGet(data['REGION_ID']),
        regionName: safeGet(data['REGION_NAME']),
        fiveGallonBottle: safeInt(data['FILLED_FIVE_GALLON_BOTTLE']),
        emptyFiveGallonBottle: safeInt(data['EMPTY_FIVE_GALLON_BOTTLE']),
        otherProducts: data['OTHER_PRODUCTS'] ?? [],
        transferToRoute: safeGet(data['TRANSFER_TO_ROUTE_NUMBER']),
        transferToRouteId: safeGet(data['TRANSFER_TO_ROUTE_ID']),
        transferToCashierId: safeGet(data['TRANSFER_TO_CASHIER_ID']),
        transferToCashierName: safeGet(data['TRANSFER_TO_CASHIER_NAME']),
        coupons: data['COUPONS'] ?? [],
        transferToStaffName: safeGet(data['TRANSFER_TO_STAFF_NAME']),
        type: safeGet(data['TYPE']),
        bookIds: data['BOOK_IDS'] is List
            ? data['BOOK_IDS']
            : (data['bookIds'] is List ? data['bookIds'] : []),
        startBookNumber: safeGet(data['START_BOOK_NUMBER'] ??
            data['startBookNumber'] ??
            data['START_BOOK'] ??
            data['startBook']),
        endBookNumber: safeGet(data['END_BOOK_NUMBER'] ??
            data['endBookNumber'] ??
            data['END_BOOK'] ??
            data['endBook']),
        seriesName: safeGet(data['SERIES_NAME'] ??
            data['seriesName'] ??
            data['serialNumber']),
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
        'ADDED_BY_NAME': addedByName,
        'ADDED_TYPE': addedType,
        'ADDED_DATE': addedDate,
        'APPROVED_BY': approvedBy,
        'APPROVED_DATE': approvedDate,
        'APPROVED_USER_TYPE': approvedUserType,
        'REJECTED_BY': rejectedBy,
        'REJECTED_DATE': rejectedDate,
        'REJECTED_USER_TYPE': rejectedUserType,
        'REGION_ID': regionId,
        'REGION_NAME': regionName,
        'FILLED_FIVE_GALLON_BOTTLE': fiveGallonBottle,
        'EMPTY_FIVE_GALLON_BOTTLE': emptyFiveGallonBottle,
        'OTHER_PRODUCTS': otherProducts,
        'TRANSFER_TO_CASHIER_ID': transferToCashierId,
        'TRANSFER_TO_CASHIER_NAME': transferToCashierName,
        'COUPONS': coupons,
        'TRANSFER_TO_STAFF_NAME': transferToStaffName,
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
  String? addedDate;
  String? approvedBy;
  String? approvedByName;
  String? approvedDate;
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
    this.approvedByName,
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
    String extractString(dynamic field) {
      if (field == null) return '';
      if (field is List) {
        return field.isNotEmpty ? field.first.toString() : '';
      }
      return field.toString();
    }

    int extractInt(dynamic field) {
      if (field == null) return 0;
      if (field is int) return field;
      if (field is String) return int.tryParse(field) ?? 0;
      return 0;
    }

    String? extractDate(dynamic field) {
      if (field == null) return null;
      if (field is String) return field;
      if (field is Timestamp) return field.toDate().toString();
      if (field is DateTime) return field.toString();
      return null;
    }

    return TransferModel2(
      id: extractString(data['ID']),
      transferId: extractString(data['TRANSFER_ID']),
      transferType: extractString(data['TRANSFER_TYPE']),
      transferStatus: extractString(data['TRANSFER_STATUS']),
      transferTo: extractString(data['TRANSFER_TO']),
      routeNumber: extractString(data['ROUTE_NUMBER']),
      participants: data['PARTICIPANTS'] ?? [],
      executiveName: extractString(data['SALES_EXECUTIVE_NAME']),
      addedBy: extractString(data['ADDED_BY']),
      addedByType: extractString(data['ADDED_BY_TYPE']),
      addedDate: extractDate(data['ADDED_DATE']),
      approvedBy: extractString(data['APPROVED_BY']),
      approvedByName: extractString(data['APPROVED_BY_NAME']),
      approvedDate: extractDate(data['APPROVED_DATE']),
      approvedUserType: extractString(data['APPROVED_USER_TYPE']),
      regionId: extractString(data['REGION_ID']),
      transferToRegionId: extractString(data['TRANSFER_TO_REGION_ID']),
      regionName: extractString(data['REGION_NAME']),
      fiveGallonBottle: extractInt(data['FILLED_FIVE_GALLON_BOTTLE']),
      emptyFiveGallonBottle: extractInt(data['EMPTY_FIVE_GALLON_BOTTLE']),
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
      'PARTICIPANTS': participants,
      'SALES_EXECUTIVE_NAME': executiveName,
      'ADDED_BY': addedBy,
      'ADDED_BY_TYPE': addedByType,
      'ADDED_DATE': addedDate,
      'APPROVED_BY': approvedBy,
      'APPROVED_BY_NAME': approvedByName,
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
      name: map['PRODUCT_NAME'] ?? map['NAME'] ?? '',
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
  String? addedByName;
  String? addedByType;
  String? addedDate;
  String? transferTo;
  String? transferStatus;
  String? approvedDate;
  String? approvedBy;
  String? approvedByName;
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
    this.addedByName,
    this.addedByType,
    this.addedDate,
    this.transferTo,
    this.transferStatus,
    this.approvedDate,
    this.approvedBy,
    this.approvedByName,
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
      executiveName: data['SALES_EXECUTIVE_NAME']?.toString(),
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
      addedByName: data['ADDED_BY_NAME']?.toString(),
      addedByType: data['ADDED_BY_TYPE']?.toString(),
      addedDate: data['ADDED_DATE']?.toString(),
      transferTo: data['TRANSFER_TO']?.toString(),
      transferStatus: data['TRANSFER_STATUS']?.toString(),
      approvedDate: data['APPROVED_DATE']?.toString(),
      approvedBy: data['APPROVED_BY']?.toString(),
      approvedByName: data['APPROVED_BY_NAME']?.toString(),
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
      'SALES_EXECUTIVE_NAME': executiveName,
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
      'ADDED_BY_NAME': addedByName,
      'ADDED_BY_TYPE': addedByType,
      'ADDED_DATE': addedDate,
      'TRANSFER_TO': transferTo,
      'TRANSFER_STATUS': transferStatus,
      'APPROVED_DATE': approvedDate,
      'APPROVED_BY': approvedBy,
      'APPROVED_BY_NAME': approvedByName,
      'APPROVED_USER_TYPE': approvedUserType,
      'UNLOADED_FIVE_GALLON_BOTTLE': unloadedFiveGallonBottle,
      'UNLOADED_EMPTY_FIVE_GALLON_BOTTLE': unloadedEmptyFiveGallonBottle,
      'SALE_PRODUCT_QUANTITY': saleProductQuantity,
    };
  }
}


class RouteStatsModel {
  final String routeNumber;
  final int totalLoaded;
  final int totalReturned;
  final int damage;
  final int emptyBottles;

  RouteStatsModel({
    required this.routeNumber,
    required this.totalLoaded,
    required this.totalReturned,
    required this.damage,
    required this.emptyBottles,
  });
}