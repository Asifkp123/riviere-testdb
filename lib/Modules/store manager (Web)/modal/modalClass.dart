import 'package:ant_design_flutter/ant_design_flutter.dart';

import '../../Admin(web)/views/routes/product_wise_sales_report_for_admin.dart';
import '../../Salesman/models/salesDetailsModel.dart';


class LoadedClassStoreManager {
  String productId;
  String productName;
  TextEditingController controller;
  String productCategory;
  String subCategoryName;
  String subCategoryId;
  String productImage;
  int quantity;
  String itemCode;

  LoadedClassStoreManager({
    this.productId = '',
    this.productName = '',
    this.productCategory = '',
    this.subCategoryName = '',
    this.subCategoryId= '',
    this.quantity = 0,
    this.productImage = '',
    this.itemCode = '',
  }) : controller = TextEditingController();
}


class UnloadedClassStoreManager {
  String productId;
  TextEditingController? additionalController;
  String productName;
  TextEditingController controller;
  String productCategory;
  String subCategoryName;
  String subCategoryId;
  String productImage;
  int quantity;
  String itemCode;

  UnloadedClassStoreManager({
    this.productId = '',
    this.additionalController,
    this.productName = '',
    this.productCategory = '',
    this.subCategoryName = '',
    this.subCategoryId= '',
    this.quantity = 0,
    this.productImage = '',
    this.itemCode = '',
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


// inventory report Classs..............

class ProductDetail {
  final String productId;
  final String productName;
  final String productCategory;
  final int productQuantity;

  ProductDetail({
    required this.productId,
    required this.productName,
    required this.productCategory,
    required this.productQuantity,
  });

  factory ProductDetail.fromMap(Map<String, dynamic> map) {
    return ProductDetail(
      productId: map['PRODUCT_ID'] ?? '',
      productName: map['PRODUCT_NAME'] ?? '',
      productCategory: map['PRODUCT_CATEGORY'] ?? '',
      productQuantity: map['PRODUCT_QUANTITY'] is int
          ? map['PRODUCT_QUANTITY']
          : int.tryParse(map['PRODUCT_QUANTITY']?.toString() ?? '0') ?? 0,
    );
  }
}

class InventoryReportClass {
  final String id;
  final String transferTo;
  final String executiveName;
  final String regionName;
  final String addedBy;
  final DateTime addedDate;
  final String inventoryStatus;
  final String unitName;
  final String remarks;
  final int emptyFiveGallonBottle;
  final int filledFiveGallonBottle;
  final List<ProductDetail> otherProducts;
  final String routeNo;
  final int loadedCount;
  final int unloadedCount;

  InventoryReportClass({
    required this.id,
    required this.transferTo,
    required this.executiveName,
    required this.regionName,
    required this.addedBy,
    required this.addedDate,
    required this.inventoryStatus,
    required this.unitName,
    required this.remarks,
    required this.emptyFiveGallonBottle,
    required this.filledFiveGallonBottle,
    required this.otherProducts,
    required this.routeNo,
    required this.loadedCount,
    required this.unloadedCount,
  });

  factory InventoryReportClass.fromFirestore(Map<String, dynamic> doc) {
    List<ProductDetail> products = (doc['OTHER_PRODUCTS'] as List?)
        ?.map((product) => ProductDetail.fromMap(
        product is Map<String, dynamic>
            ? product
            : <String, dynamic>{}
    ))
        .toList() ?? [];

    return InventoryReportClass(
      id: doc['ID'] ?? '',
      transferTo: doc['TRANSFER_TO'] ?? '',
      executiveName: doc['SALES_EXECUTIVE_NAME'] ?? '',
      regionName: doc['REGION_NAME'] ?? '',
      addedBy: doc['ADDED_BY'] ?? '',
      addedDate: DateTime.parse(doc['ADDED_DATE'] ?? DateTime.now().toString()),
      inventoryStatus: doc['INVENTORY_STATUS'] ?? '',
      unitName: doc['UNIT_NAME'] ?? '',
      remarks: doc['REMARKS'] ?? '',
      emptyFiveGallonBottle: doc['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
      filledFiveGallonBottle: doc['FILLED_FIVE_GALLON_BOTTLE'] ?? 0,
      otherProducts: products,
      routeNo: doc['ROUTE_NO'] ?? '',
      loadedCount: doc['LOADED_COUNT'] ?? 0,
      unloadedCount: doc['UNLOADED_COUNT'] ?? 0,
    );
  }
}

class UnitModel {
  final String id;
  final String name;

  UnitModel({
    required this.id,
    required this.name,
  });

  factory UnitModel.fromMap(Map<String, dynamic> map) {
    return UnitModel(
      id: map['PRODUCTION_UNIT_ID'] ?? '',
      name: map['PRODUCTION_UNIT_NAME'] ?? '',
    );
  }
}
class ProductSummaryForSM {
  final String name;
  final int loaded;
  final int unloaded;

  ProductSummaryForSM({required this.name, required this.loaded, required this.unloaded});
}


class RegionPriceExe {
  final double price;
  final double offerPrice;
  final double offPrice;

  RegionPriceExe({
    required this.price,
    required this.offerPrice,
    required this.offPrice,
  });
}
class DamageModel {
  final String id;
  final int filledCount;
  final int emptyCount;

  DamageModel({
    required this.id,
    required this.filledCount,
    required this.emptyCount,
  });

  factory DamageModel.fromMap(Map<String, dynamic> map) {
    return DamageModel(
      id: map["ID"] ?? "",
      filledCount: map["FILLED_FIVE_GALLON_BOTTLE"] ?? 0,
      emptyCount: map["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0,
    );
  }
}
