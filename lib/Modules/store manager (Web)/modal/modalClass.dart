import 'package:ant_design_flutter/ant_design_flutter.dart';

import '../../Admin(web)/views/routes/product_wise_sales_report_for_admin.dart';
import '../../Salesman/models/salesDetailsModel.dart';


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

//
// // all report classeess...........
// class InventoryTransaction {
//   final String id;
//   final int totalCount; // ഒരൊറ്റ മൊത്തം കണക്ക് വേരിയബിൾ
//   final String regionName;
//   final String addedBy;
//   final DateTime addedDate;
//   final String inventoryStatus;
//   final String unitName;
//   final String remarks;
//   final int emptyFiveGallonBottle;
//   final int filledFiveGallonBottle;
//   final List<ProductDetail> otherProducts;
//
//   InventoryTransaction({
//     required this.id,
//     required this.totalCount, // ഇനി ഒരൊറ്റ മൊത്തം കണക്ക്
//     required this.regionName,
//     required this.addedBy,
//     required this.addedDate,
//     required this.inventoryStatus,
//     required this.unitName,
//     required this.remarks,
//     required this.emptyFiveGallonBottle,
//     required this.filledFiveGallonBottle,
//     required this.otherProducts,
//   });
//
//   // ഫയർബേസ് ഡോക്യുമെന്റിൽ നിന്ന് ഡാറ്റ നേടുന്ന ഫാക്ടറി കണ്സ്ട്രക്ടർ
//   factory InventoryTransaction.fromFirestore(Map<String, dynamic> doc) {
//     // ഉൽപ്പന്നങ്ങൾ
//     List<ProductDetail> products = (doc['OTHER_PRODUCTS'] as List?)
//         ?.map((product) => ProductDetail.fromMap(product))
//         .toList() ?? [];
//
//     // മൊത്തം ഉൽപ്പന്ന കണക്ക് കണക്കാക്കൽ
//     int totalProductCount = products.fold(
//         0,
//             (sum, product) => sum + (product.productQuantity ?? 0)
//     );
//
//     // മൊത്തം കണക്ക് - എല്ലാ ഉൽപ്പന്നങ്ങളുടെയും കണക്ക്
//     int totalCount = (doc['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) +
//         (doc['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) +
//         totalProductCount;
//
//     return InventoryTransaction(
//       id: doc['ID'] ?? '',
//       regionName: doc['REGION_NAME'] ?? '',
//       addedBy: doc['ADDED_BY'] ?? '',
//       addedDate: DateTime.parse(doc['ADDED_DATE'] ?? DateTime.now().toString()),
//       inventoryStatus: doc['INVENTORY_STATUS'] ?? '',
//       unitName: doc['UNIT_NAME'] ?? '',
//       remarks: doc['REMARKS'] ?? '',
//       emptyFiveGallonBottle: doc['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
//       filledFiveGallonBottle: doc['FILLED_FIVE_GALLON_BOTTLE'] ?? 0,
//       otherProducts: products,
//
//       totalCount: totalCount,
//     );
//   }
// }
