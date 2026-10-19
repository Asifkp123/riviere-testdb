import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:riviere/Constants/my_functions.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Driver/views/stockTransferScreen/TransferPreviewDriver.dart';
import '../../Controllers/dashboardScreenControllerForStoreManager.dart';
import '../../Controllers/store_manager_web_controller.dart';
import '../../modal/modalClass.dart';
import '../Stock Transfer/transfer_preview_storeweb.dart' hide StockTransferContainer_Widget_StockTranfer;


// class WareHouseTransferPreviewStoreManager extends StatelessWidget {
//
//   WareHouseTransferPreviewStoreManager({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final provider =
//     Provider.of<DashboardScreenProviderForStoreManager>(context);
//
//     final stockProvider =
//     Provider.of<StoreManagerWebProvider>(context);
//     final stockDetails = stockProvider.stockTransferData;
//     List<Map<String, dynamic>> loadedPetBottles = [];
//     List<Map<String, dynamic>> loadedAccessories = [];
//     List<Map<String, dynamic>> loadedOthers = [];
//     List<Map<String, dynamic>> unloadedPetBottles = [];
//     List<Map<String, dynamic>> unloadedAccessories = [];
//     List<Map<String, dynamic>> unloadedOthers = [];
//     List<Map<String, dynamic>> unloadedDamage = [];
//
//     if (stockProvider.stockTransferData?.otherProducts != null) {
//       Map<String, dynamic> otherProducts = stockProvider
//           .stockTransferData!.otherProducts as Map<String, dynamic>;
//       if (otherProducts.containsKey('LOADED')) {
//         List<dynamic> loadedProducts = otherProducts['LOADED'] as List<dynamic>;
//
//         for (var product in loadedProducts) {
//           if (product is Map) {
//             String category = product['productCategory']?.toString() ?? '';
//             if (category == 'Pet Bottles') {
//               loadedPetBottles.add(Map<String, dynamic>.from(product));
//             } else if (category == 'Accessories') {
//               loadedAccessories.add(Map<String, dynamic>.from(product));
//             } else if (category == 'Others') {
//               loadedOthers.add(Map<String, dynamic>.from(product));
//             }
//           }
//         }
//       }
//
//       if (otherProducts.containsKey('UNLOADED')) {
//         List<dynamic> unloadedProducts = otherProducts['UNLOADED'] as List<dynamic>;
//
//         for (var product in unloadedProducts) {
//           if (product is Map) {
//             String category = product['productCategory']?.toString() ?? '';
//             if (category == 'Pet Bottles') {
//               unloadedPetBottles.add(Map<String, dynamic>.from(product));
//             } else if (category == 'Accessories') {
//               unloadedAccessories.add(Map<String, dynamic>.from(product));
//             } else if (category == 'Five Gallon Filled Damage Bottle' ||
//                 category == 'Empty Gallon Damage Bottle') {
//               unloadedDamage.add(Map<String, dynamic>.from(product));
//             } else if (category == 'Others') {
//               unloadedOthers.add(Map<String, dynamic>.from(product));
//             }
//           }
//         }
//       }
//     }
//
//     bool hasLoadedItems = (stockDetails?.fiveGallonBottle ?? 0) > 0 ||
//         (stockDetails?.emptyFiveGallonBottle ?? 0) > 0 ||
//         loadedPetBottles.isNotEmpty ||
//         loadedAccessories.isNotEmpty||
//         loadedOthers.isNotEmpty;
//
//     bool hasUnloadedItems = (stockDetails?.unloadedFiveGallonBottle ?? 0) > 0 ||
//         (stockDetails?.unloadedEmptyFiveGallonBottle ?? 0) > 0 ||
//         unloadedPetBottles.isNotEmpty ||
//         unloadedAccessories.isNotEmpty||
//         unloadedOthers.isNotEmpty||
//         unloadedDamage.isNotEmpty;
//
//     List<Map<String, dynamic>> petBottlesToShow = [];
//     List<Map<String, dynamic>> accessoriesToShow = [];
//     List<Map<String, dynamic>> damageToShow = [];
//
//     if (hasLoadedItems && !hasUnloadedItems) {
//       petBottlesToShow = loadedPetBottles;
//       accessoriesToShow = [...loadedAccessories, ...loadedOthers];
//     } else if (!hasLoadedItems && hasUnloadedItems) {
//       petBottlesToShow = unloadedPetBottles;
//       accessoriesToShow = [...unloadedAccessories, ...unloadedOthers, ...damageToShow];
//     } else if (hasLoadedItems && hasUnloadedItems) {
//       Map<String, dynamic> remainingInventory =
//       stockProvider.calculateRemainingInventory(
//         stockDetails,
//         loadedPetBottles,
//         unloadedPetBottles,
//         loadedAccessories,
//         unloadedAccessories,
//         loadedOthers,
//         unloadedOthers,
//         unloadedDamage,
//       );
//
//       petBottlesToShow = remainingInventory['remainingPetBottles'];
//       accessoriesToShow = [...remainingInventory['remainingAccessories'], ...remainingInventory['remainingOthers']];
//       damageToShow = remainingInventory['remainingDamage'] as List<Map<String, dynamic>>;
//       //
//       // print("Loaded Pet Bottles: $loadedPetBottles");
//       // print(" Unloaded Pet Bottles: $unloadedPetBottles");
//       // print(" Final Pet Bottles to Show: $petBottlesToShow");
//     }
//
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Consumer<StoreManagerWebProvider>(builder: (context2, value, child) {
//       return Scaffold(
//         backgroundColor: whiteFFFF,
//         body: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
//             child: Column(
//               children: [
//                 Container(
//                   padding:
//                   const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                   decoration: BoxDecoration(
//                       color: whiteFFFF,
//                       border: Border.all(color: greyEBEB),
//                       borderRadius: BorderRadius.circular(12)),
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       InkWell(
//                         onTap: () {
//                           // provider.selectedIndex == 0
//                           //     ? provider.backToTransferStatusScreenForRoute()
//                           //     : provider.backToTransferStatusScreen();
//                           back(context);
//                         },
//                         child: Container(
//                           height: 30,
//                           width: 30,
//                           decoration: BoxDecoration(
//                               shape: BoxShape.circle,
//                               color: whiteFFFF,
//                               boxShadow: const [
//                                 BoxShadow(
//                                   color: Color(
//                                       0x14000000), // Equivalent to #00000014 (8% opacity)
//                                   offset: Offset(0, 0), // No offset
//                                   blurRadius: 16, // Blur radius
//                                   spreadRadius: 0, // Spread radius
//                                 ),
//                               ],
//                               border: Border.all(color: greyEBEB)),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Icon(
//                                 Icons.chevron_left,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       SizedBox(
//                         width: width / 50,
//                       ),
//                       Text_Widget(
//                         text: "Transfer Preview",
//                         fontSize: 18,
//                         fontweight: FontWeight.w500,
//                         color: black1111,
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(
//                   height: 20,
//                 ),
//                 Visibility(
//                   visible: hasLoadedItems,
//                   child: Padding(
//                     padding: const EdgeInsets.all(10),
//                     child: StockTransferContainer_Widget_StockTranfer(
//                       title: 'Loaded',
//                       filledCount: stockDetails.fiveGallonBottle ?? 0,
//                       emptyCount: stockDetails.emptyFiveGallonBottle ?? 0,
//                       backgroundColor: green80FFBA,
//                       items: [
//                         ...loadedAccessories
//                             .map<Map<String, String>>((item) => {
//                           'label': (item['productName'] ?? 'Unknown')
//                               .toString(),
//                           'count': (item['quantity'] ?? 0).toString(),
//                         })
//                             .toList(),
//                         ...loadedPetBottles
//                             .map<Map<String, String>>((item) => {
//                           'label': (item['productName'] ?? 'Unknown')
//                               .toString(),
//                           'count': (item['quantity'] ?? 0).toString(),
//                         })
//                             .toList(),
//                         ...loadedOthers
//                             .map<Map<String, String>>((item) => {
//                           'label': (item['productName'] ?? 'Unknown').toString(),
//                           'count': (item['quantity'] ?? 0).toString(),
//                         })
//                             .toList(),
//                       ],
//                       icon: CupertinoIcons.arrow_up_circle_fill,
//                       color: greenA140,
//                     ),
//                   ),
//                 ),
//                 if (hasUnloadedItems) sizedBoxHT10,
//                 if (hasUnloadedItems)
//                   Padding(
//                     padding: const EdgeInsets.all(10),
//                     child: StockTransferContainer_Widget_StockTranfer(
//                       title: 'Unloaded',
//                       filledCount: stockDetails.unloadedFiveGallonBottle ?? 0,
//                       emptyCount:
//                       stockDetails.unloadedEmptyFiveGallonBottle ?? 0,
//                       backgroundColor: peechFE4E0,
//                       items: [
//                         ...unloadedAccessories
//                             .map<Map<String, String>>((item) => {
//                           'label': (item['productName'] ?? 'Unknown')
//                               .toString(),
//                           'count': (item['quantity'] ?? 0).toString(),
//                         })
//                             .toList(),
//                         ...unloadedPetBottles
//                             .map<Map<String, String>>((item) => {
//                           'label': (item['productName'] ?? 'Unknown')
//                               .toString(),
//                           'count': (item['quantity'] ?? 0).toString(),
//                         })
//                             .toList(),
//                         ...unloadedOthers
//                             .map<Map<String, String>>((item) => {
//                           'label': (item['productName'] ?? 'Unknown').toString(),
//                           'count': (item['quantity'] ?? 0).toString(),
//                         })
//                             .toList(),
//                       ],
//                       icon: CupertinoIcons.arrow_down_circle_fill,
//                       color: Color(0xff5D5D5D),
//                     ),
//                   ),
//                 if (hasUnloadedItems) sizedBoxHT5,
//                 if (hasLoadedItems)
//                   Row(
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.only(left: 15, bottom: 15),
//                         child: Text_Widget(
//                           text: 'Transfer Preview',
//                           fontSize: font16,
//                           fontweight: wt600,
//                           color: black1111,
//                         ),
//                       ),
//                     ],
//                   ),
//                 Container(
//                   height: height / 10,
//                   width: width / 1.1,
//                   margin: EdgeInsets.only(top: 5, left: 16, right: 16),
//                   decoration: BoxDecoration(
//                     color: whiteFFFF,
//                   ),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceAround,
//                         children: [
//                           Row(
//                             children: [
//                               CircleAvatar(
//                                 radius: 8,
//                                 backgroundColor: blue8ED0,
//                               ),
//                               sizedBoxWT10,
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text_Widget(
//                                     text: ((int.tryParse(value
//                                         .loadingFiveGallonBottleController
//                                         .text) ??
//                                         0) -
//                                         (int.tryParse(value
//                                             .unloadedFiveGallonBottleController
//                                             .text) ??
//                                             0))
//                                         .abs()
//                                         .toString(),
//                                     color: violet3F9D,
//                                     fontSize: font14,
//                                     fontweight: wt600,
//                                   ),
//                                   Text_Widget(
//                                     text: "Filled",
//                                     color: grey5454,
//                                     fontSize: font12,
//                                     fontweight: wt400,
//                                   ),
//                                 ],
//                               )
//                             ],
//                           ),
//                           Row(
//                             children: [
//                               CircleAvatar(
//                                 radius: 8,
//                                 backgroundColor: greyE9E9,
//                               ),
//                               sizedBoxWT10,
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text_Widget(
//                                     text: ((int.tryParse(value
//                                         .loadedEmptyFiveGallonBottleController
//                                         .text) ??
//                                         0) -
//                                         (int.tryParse(value
//                                             .unloadedEmptyFiveGallonBottleController
//                                             .text) ??
//                                             0))
//                                         .abs()
//                                         .toString(),
//                                     color: violet3F9D,
//                                     fontSize: font14,
//                                     fontweight: wt600,
//                                   ),
//                                   Text_Widget(
//                                     text: "Empty",
//                                     color: grey5454,
//                                     fontSize: font12,
//                                     fontweight: wt400,
//                                   ),
//                                 ],
//                               )
//                             ],
//                           ),
//                           Row(
//                             children: [
//                               CircleAvatar(
//                                 radius: 8,
//                                 backgroundColor: grey7C7C,
//                               ),
//                               sizedBoxWT10,
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text_Widget(
//                                     text: "0",
//                                     color: violet3F9D,
//                                     fontSize: font14,
//                                     fontweight: wt600,
//                                   ),
//                                   Text_Widget(
//                                     text: "Damaged",
//                                     color: grey5454,
//                                     fontSize: font12,
//                                     fontweight: wt400,
//                                   ),
//                                 ],
//                               )
//                             ],
//                           ),
//
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 if (loadedPetBottles.isNotEmpty || unloadedPetBottles.isNotEmpty)
//                   Row(
//                     children: [
//                       Padding(
//                         padding:
//                         const EdgeInsets.only(left: 15, top: 5, bottom: 5),
//                         child: Text_Widget(
//                           text: 'Pet Bottles',
//                           fontSize: font16,
//                           fontweight: wt600,
//                           color: black1111,
//                         ),
//                       ),
//                     ],
//                   ),
//                 Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 14.0),
//                     child: Container(
//                         child: petBottlesToShow.isNotEmpty
//                             ? ListView.builder(
//                           physics: const NeverScrollableScrollPhysics(),
//                           itemCount: petBottlesToShow.length,
//                           shrinkWrap: true,
//                           itemBuilder: (BuildContext context, int index) {
//                             final petBottle = petBottlesToShow[index];
//                             return Container(
//                               padding: const EdgeInsets.symmetric(
//                                   vertical: 10, horizontal: 10),
//                               margin: EdgeInsets.symmetric(
//                                   horizontal: 3, vertical: 8),
//                               width: width / 1.1,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(15),
//                                 color: whiteFFFF,
//                               ),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     height: 50,
//                                     width: 50,
//                                     margin: EdgeInsets.only(right: 10),
//                                     padding: EdgeInsets.all(3),
//                                     decoration: BoxDecoration(
//                                       borderRadius:
//                                       BorderRadius.circular(10),
//                                       boxShadow: const [
//                                         BoxShadow(
//                                           color: grey0D0D,
//                                           blurRadius: 1,
//                                           spreadRadius: 1,
//                                         ),
//                                       ],
//                                       color: whiteFFFF,
//                                     ),
//                                     child: petBottle['productImage'] != null &&
//                                         petBottle['productImage'].isNotEmpty
//                                         ? Image.network(
//                                       'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${petBottle['productImage']}',
//                                       scale: 3,
//                                       errorBuilder: (context, error, stackTrace) => Image.asset(
//                                         'assets/petBottles/petBottle.png',
//                                         scale: 3,
//                                       ),
//                                     )
//                                         : Image.asset(
//                                       'assets/petBottles/petBottle.png',
//                                       scale: 3,
//                                     ),
//                                   ),
//                                   Text_Widget(
//                                     text: petBottle['productName'] ??
//                                         'Unknown',
//                                     fontSize: font14,
//                                   ),
//                                   const Spacer(),
//                                   Text_Widget(
//                                     text: '${petBottle['quantity'] ?? 0}',
//                                     fontSize: font16,
//                                     fontweight: wt600,
//                                   ),
//                                 ],
//                               ),
//                             );
//                           },
//                         )
//                             : Container())),
//                 if (loadedAccessories.isNotEmpty || unloadedAccessories.isNotEmpty)
//                   Row(
//                     children: [
//                       Padding(
//                         padding:
//                         const EdgeInsets.only(left: 15, top: 5, bottom: 5),
//                         child: Text_Widget(
//                           text: 'Accessories',
//                           fontSize: font16,
//                           fontweight: wt600,
//                           color: black1111,
//                         ),
//                       ),
//                     ],
//                   ),
//                 Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 14.0),
//                     child: Container(
//                         child: accessoriesToShow.isNotEmpty
//                             ? ListView.builder(
//                           physics: const NeverScrollableScrollPhysics(),
//                           itemCount: accessoriesToShow.length,
//                           shrinkWrap: true,
//                           itemBuilder: (BuildContext context, int index) {
//                             final accessories = accessoriesToShow[index];
//                             return Container(
//                               padding: const EdgeInsets.symmetric(
//                                   vertical: 10, horizontal: 10),
//                               margin: EdgeInsets.symmetric(
//                                   horizontal: 3, vertical: 8),
//                               width: width / 1.1,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(15),
//                                 color: whiteFFFF,
//                               ),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     height: 50,
//                                     width: 50,
//                                     margin: EdgeInsets.only(right: 10),
//                                     padding: EdgeInsets.all(3),
//                                     decoration: BoxDecoration(
//                                       borderRadius:
//                                       BorderRadius.circular(10),
//                                       boxShadow: const [
//                                         BoxShadow(
//                                           color: grey0D0D,
//                                           blurRadius: 1,
//                                           spreadRadius: 1,
//                                         ),
//                                       ],
//                                       color: whiteFFFF,
//                                     ),
//                                     child: accessories['productImage'] != null &&
//                                         accessories['productImage'].isNotEmpty
//                                         ? Image.network(
//                                       'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${accessories['productImage']}',
//                                       scale: 3,
//                                       errorBuilder: (context, error, stackTrace) => Image.asset(
//                                         'assets/petBottles/petBottle.png',
//                                         scale: 3,
//                                       ),
//                                     )
//                                         : Image.asset(
//                                       'assets/petBottles/petBottle.png',
//                                       scale: 3,
//                                     ),
//                                   ),
//                                   Text_Widget(
//                                     text: accessories['productName'] ??
//                                         'Unknown',
//                                     fontSize: font14,
//                                   ),
//                                   const Spacer(),
//                                   Text_Widget(
//                                     text:
//                                     '${accessories['quantity'] ?? 0}',
//                                     fontSize: font16,
//                                     fontweight: wt600,
//                                   ),
//                                 ],
//                               ),
//                             );
//                           },
//                         )
//                             : Container())),
//
//
//                 if (unloadedDamage.isNotEmpty)
//                   Row(
//                     children: [
//                       Padding(
//                         padding:
//                         const EdgeInsets.only(left: 15, top: 5, bottom: 5),
//                         child: Text_Widget(
//                           text: 'Damage Products',
//                           fontSize: font16,
//                           fontweight: wt600,
//                           color: black1111,
//                         ),
//                       ),
//                     ],
//                   ),
//                 Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 14.0),
//                     child: Container(
//                         child: unloadedDamage.isNotEmpty
//                             ? ListView.builder(
//                           physics: const NeverScrollableScrollPhysics(),
//                           itemCount: unloadedDamage.length,
//                           shrinkWrap: true,
//                           itemBuilder: (BuildContext context, int index) {
//                             final others = unloadedDamage[index];
//                             return Container(
//                               padding: const EdgeInsets.symmetric(
//                                   vertical: 10, horizontal: 10),
//                               margin: EdgeInsets.symmetric(
//                                   horizontal: 3, vertical: 8),
//                               width: width / 1.1,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(15),
//                                 color: whiteFFFF,
//                               ),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     height: 50,
//                                     width: 50,
//                                     margin: EdgeInsets.only(right: 10),
//                                     padding: EdgeInsets.all(3),
//                                     decoration: BoxDecoration(
//                                       borderRadius:
//                                       BorderRadius.circular(10),
//                                       boxShadow: const [
//                                         BoxShadow(
//                                           color: grey0D0D,
//                                           blurRadius: 1,
//                                           spreadRadius: 1,
//                                         ),
//                                       ],
//                                       color: whiteFFFF,
//                                     ),
//                                     child: others['productImage'] != null &&
//                                         others['productImage'].isNotEmpty
//                                         ? Image.network(
//                                       'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${others['productImage']}',
//                                       scale: 3,
//                                       errorBuilder: (context, error, stackTrace) => Image.asset(
//                                         'assets/petBottles/petBottle.png',
//                                         scale: 3,
//                                       ),
//                                     )
//                                         : Image.asset(
//                                       'assets/petBottles/petBottle.png',
//                                       scale: 3,
//                                     ),
//                                   ),
//                                   Text_Widget(
//                                     text: others['productName'] ??
//                                         'Unknown',
//                                     fontSize: font14,
//                                   ),
//                                   if (others['productName'] == "Others" &&
//                                       others['remark'] != null &&
//                                       others['remark'].toString().isNotEmpty)
//                                     Padding(
//                                       padding: const EdgeInsets.only(top: 4, left: 15),
//                                       child: Container(
//                                         padding: const EdgeInsets.symmetric(
//                                             horizontal: 8, vertical: 4),
//                                         decoration: BoxDecoration(
//                                           color: Colors.red.withOpacity(0.24),
//                                           borderRadius: BorderRadius.circular(6),
//                                           border: Border.all(color: Colors.grey[300]!),
//                                         ),
//                                         child: Text_Widget(
//                                           text: others['remark'].toString(),
//                                           fontSize: font12,
//                                           color: Colors.black,
//                                         ),
//                                       ),
//                                     ),
//                                   const Spacer(),
//                                   Text_Widget(
//                                     text:
//                                     '${others['quantity'] ?? 0}',
//                                     fontSize: font16,
//                                     fontweight: wt600,
//                                   ),
//                                 ],
//                               ),
//                             );
//                           },
//                         )
//                             : Container())),
//                 sizedBoxHT15,
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     Expanded(
//                       child: Builder(
//                         builder: (context) {
//                           return SecondaryButton_Widget(
//                               text: 'Back',
//                               height: height / 16,
//                               onPressed: () {
//                                 provider.backToPreviousScreen();
//                               });
//                         }
//                       ),
//                     ),
//                     sizedBoxWT20,
//                     Expanded(
//                       child: Consumer<StoreManagerWebProvider>(
//                         builder: (context2,storeManPro,_) {
//                           return PrimaryButton_Widget(
//                               text: 'Submit',
//                               height: height / 16,
//                               onPressed: () {
//                                 showDialog(
//                                   context: context,
//                                   builder: (BuildContext context) {
//                                     return AlertBox_ProcessCompletedStoreMnager(
//                                       fromStoreManagerInventory: false,
//                                       fromStoreManagerStockTransfer: false,
//                                       stockTransferScreenForDriver: false,
//                                       stockTransfer3ForStoreOperator: false,
//                                       stockTransferScreenForSalesExecutive: false,
//                                       stockTransferScreenForStoreManagerWeb: false,
//                                       stockInventoryTransferScreenForStoreManagerWeb: true,
//                                       onConfirm: () {
//                                         storeManPro.addStockTranferStoreManagerWareHouse();
//                                         Navigator.pop(context);
//                                         // callNextReplacement(HomeScreenHorStoreManagerWeb(), context);
//                                       },
//                                       onCancel: () {
//                                         Navigator.pop(context);
//                                       },
//                                     );
//                                   },
//                                 );
//                               });
//                         }
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       );
//     });
//   }
// }

class WareHouseTransferPreviewStoreManager extends StatelessWidget {
  WareHouseTransferPreviewStoreManager({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForStoreManager>(context);
    final stockProvider = Provider.of<StoreManagerWebProvider>(context,listen: true);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    List<LoadedClassStoreManager> loadedPetBottles = stockProvider.warehouseLoadedList
        .where((item) => item.productCategory == "Pet Bottles" && item.controller.text.isNotEmpty)
        .toList();

    List<LoadedClassStoreManager> loadedAccessories = stockProvider.warehouseLoadedList
        .where((item) => (item.productCategory == "Accessories" || item.productCategory == "Others") && item.controller.text.isNotEmpty)
        .toList();
    List loadedCoupons = stockProvider.regionCoupons
        .where((coupon) =>
    (stockProvider.couponQuantityControllers[coupon.couponId]?.text ?? '').isNotEmpty)
        .toList();
    List<SerializedTransferEntry> loadedSerializedCoupons = stockProvider.isWarehouseSerializedTransfer
        ? stockProvider.getWarehouseSerializedTransferEntries().where((e) {
            if (e.coupon == null) return false;
            return e.ranges.any((r) {
              final s = int.tryParse(r.startController.text.trim());
              final end = int.tryParse(r.endController.text.trim());
              return s != null && end != null && s > 0 && end >= s;
            });
          }).toList()
        : [];
    int filledCount = int.tryParse(stockProvider.loadedFiveGallonBottleWareHouseController.text) ?? 0;
    int emptyCount = int.tryParse(stockProvider.loadedEmptyFiveGallonBottleWareHouseController.text) ?? 0;

    bool hasLoadedItems = filledCount > 0 ||
        emptyCount > 0 ||
        loadedPetBottles.isNotEmpty ||
        loadedAccessories.isNotEmpty ||
        (stockProvider.isWarehouseSerializedTransfer ? loadedSerializedCoupons.isNotEmpty : loadedCoupons.isNotEmpty);

    return Consumer<StoreManagerWebProvider>(
        builder: (context2, value, child) {
          return Scaffold(
            backgroundColor: whiteFFFF,
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                child: Column(
                  children: [
                    // Header
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          border: Border.all(color: greyEBEB),
                          borderRadius: BorderRadius.circular(12)
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Consumer<DashboardScreenProviderForStoreManager>(
                            builder: (context,dashPro,_) {
                              return InkWell(
                                onTap: () {
                                  dashPro.backToTransferWareHouseStatusScreen();
                                },
                                child: Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: whiteFFFF,
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color(0x14000000),
                                          offset: Offset(0, 0),
                                          blurRadius: 16,
                                          spreadRadius: 0,
                                        ),
                                      ],
                                      border: Border.all(color: greyEBEB)
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.chevron_left),
                                    ],
                                  ),
                                ),
                              );
                            }
                          ),
                          SizedBox(width: width / 50),
                          Text_Widget(
                            text: "Transfer Preview",
                            fontSize: 18,
                            fontweight: FontWeight.w500,
                            color: black1111,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),

                    // Selected Warehouse
                    if (value.selectedRegion.isNotEmpty)
                      Container(
                        padding: EdgeInsets.all(15),
                        margin: EdgeInsets.only(bottom: 15),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.blue.withOpacity(0.3)),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.warehouse, color: Colors.blue),
                            SizedBox(width: 10),
                            Text_Widget(
                              text: "Warehouse: ${value.selectedRegion}",
                              fontSize: font16,
                              fontweight: wt600,
                              color: black1111,
                            ),
                          ],
                        ),
                      ),

                    // Loaded Section
                    Visibility(
                      visible: hasLoadedItems,
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: StockTransferContainer_Widget_StockTranfer(
                          title: 'Loading',
                          filledCount: filledCount,
                          emptyCount: emptyCount,
                          backgroundColor: green80FFBA,
                          items: [
                            ...loadedAccessories.map<Map<String, String>>((item) => {
                              'label': item.productName,
                              'count': item.controller.text,
                            }).toList(),
                            ...loadedPetBottles.map<Map<String, String>>((item) => {
                              'label': item.productName,
                              'count': item.controller.text,
                            }).toList(),
                          ],
                          icon: CupertinoIcons.arrow_up_circle_fill,
                          color: greenA140,
                        ),
                      ),
                    ),

                    if (hasLoadedItems)
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 15, bottom: 15),
                            child: Text_Widget(
                              text: 'Transfer Preview',
                              fontSize: font16,
                              fontweight: wt600,
                              color: black1111,
                            ),
                          ),
                        ],
                      ),

                    // Five Gallon Bottles Summary
                    Container(
                      height: height / 10,
                      width: width / 1.1,
                      margin: EdgeInsets.only(top: 5, left: 16, right: 16),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 8,
                                    backgroundColor: blue8ED0,
                                  ),
                                  sizedBoxWT10,
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: filledCount.toString(),
                                        color: violet3F9D,
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Text_Widget(
                                        text: "Filled",
                                        color: grey5454,
                                        fontSize: font12,
                                        fontweight: wt400,
                                      ),
                                    ],
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 8,
                                    backgroundColor: greyE9E9,
                                  ),
                                  sizedBoxWT10,
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: emptyCount.toString(),
                                        color: violet3F9D,
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Text_Widget(
                                        text: "Empty",
                                        color: grey5454,
                                        fontSize: font12,
                                        fontweight: wt400,
                                      ),
                                    ],
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 8,
                                    backgroundColor: grey7C7C,
                                  ),
                                  sizedBoxWT10,
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: "0",
                                        color: violet3F9D,
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Text_Widget(
                                        text: "Damaged",
                                        color: grey5454,
                                        fontSize: font12,
                                        fontweight: wt400,
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Pet Bottles Section
                    if (loadedPetBottles.isNotEmpty)
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 15, top: 5, bottom: 5),
                            child: Text_Widget(
                              text: 'Pet Bottles',
                              fontSize: font16,
                              fontweight: wt600,
                              color: black1111,
                            ),
                          ),
                        ],
                      ),

                    Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14.0),
                        child: loadedPetBottles.isNotEmpty
                            ? ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: loadedPetBottles.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            final petBottle = loadedPetBottles[index];
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 10, horizontal: 10),
                              margin: EdgeInsets.symmetric(
                                  horizontal: 3, vertical: 8),
                              width: width / 1.1,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: whiteFFFF,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    height: 50,
                                    width: 50,
                                    margin: EdgeInsets.only(right: 10),
                                    padding: EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: grey0D0D,
                                          blurRadius: 1,
                                          spreadRadius: 1,
                                        ),
                                      ],
                                      color: whiteFFFF,
                                    ),
                                    child: Image.asset(
                                      'assets/petBottles/petBottle.png',
                                      scale: 3,
                                    ),
                                  ),
                                  Text_Widget(
                                    text: petBottle.productName,
                                    fontSize: font14,
                                  ),
                                  const Spacer(),
                                  Text_Widget(
                                    text: petBottle.controller.text,
                                    fontSize: font16,
                                    fontweight: wt600,
                                  ),
                                ],
                              ),
                            );
                          },
                        )
                            : Container()
                    ),

                    // Accessories Section
                    if (loadedAccessories.isNotEmpty)
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 15, top: 5, bottom: 5),
                            child: Text_Widget(
                              text: 'Accessories',
                              fontSize: font16,
                              fontweight: wt600,
                              color: black1111,
                            ),
                          ),
                        ],
                      ),

                    Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14.0),
                        child: loadedAccessories.isNotEmpty
                            ? ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: loadedAccessories.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            final accessory = loadedAccessories[index];
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 10, horizontal: 10),
                              margin: EdgeInsets.symmetric(
                                  horizontal: 3, vertical: 8),
                              width: width / 1.1,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: whiteFFFF,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    height: 50,
                                    width: 50,
                                    margin: EdgeInsets.only(right: 10),
                                    padding: EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: grey0D0D,
                                          blurRadius: 1,
                                          spreadRadius: 1,
                                        ),
                                      ],
                                      color: whiteFFFF,
                                    ),
                                    child: Image.asset(
                                      'assets/petBottles/petBottle.png',
                                      scale: 3,
                                    ),
                                  ),
                                  Text_Widget(
                                    text: accessory.productName,
                                    fontSize: font14,
                                  ),
                                  const Spacer(),
                                  Text_Widget(
                                    text: accessory.controller.text,
                                    fontSize: font16,
                                    fontweight: wt600,
                                  ),
                                ],
                              ),
                            );
                          },
                        )
                            : Container()
                    ),

                    sizedBoxHT15,
// Coupons Section
                    if (stockProvider.isWarehouseSerializedTransfer ? loadedSerializedCoupons.isNotEmpty : loadedCoupons.isNotEmpty)
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 15, top: 5, bottom: 5),
                            child: Text_Widget(
                              text: stockProvider.isWarehouseSerializedTransfer ? 'Coupons (Serialized Book Ranges)' : 'Coupons (Bulk Quantity)',
                              fontSize: font16,
                              fontweight: wt600,
                              color: black1111,
                            ),
                          ),
                        ],
                      ),

                    Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14.0),
                        child: stockProvider.isWarehouseSerializedTransfer
                            ? (loadedSerializedCoupons.isNotEmpty
                                ? ListView.builder(
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemCount: loadedSerializedCoupons.length,
                                    shrinkWrap: true,
                                    itemBuilder: (BuildContext context, int index) {
                                      final entry = loadedSerializedCoupons[index];
                                      final coupon = entry.coupon!;
                                      final seriesName = coupon.serialNumber.trim().toUpperCase().isNotEmpty
                                          ? coupon.serialNumber.trim().toUpperCase()
                                          : coupon.name.split(' ').first.toUpperCase();
                                      final leafCount = coupon.leafCount > 0 ? coupon.leafCount : 11;

                                      final validRanges = entry.ranges.where((r) {
                                        final s = int.tryParse(r.startController.text.trim());
                                        final end = int.tryParse(r.endController.text.trim());
                                        return s != null && end != null && s > 0 && end >= s;
                                      }).toList();

                                      int totalBooks = 0;
                                      for (var r in validRanges) {
                                        final s = int.parse(r.startController.text.trim());
                                        final end = int.parse(r.endController.text.trim());
                                        totalBooks += (end - s + 1);
                                      }

                                      return Container(
                                        padding: const EdgeInsets.all(12),
                                        margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(15),
                                          color: whiteFFFF,
                                          border: Border.all(color: greyEBEB),
                                          boxShadow: const [
                                            BoxShadow(
                                              color: grey0D0D,
                                              blurRadius: 1,
                                              spreadRadius: 1,
                                            ),
                                          ],
                                        ),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  height: 44,
                                                  width: 44,
                                                  margin: const EdgeInsets.only(right: 10),
                                                  padding: const EdgeInsets.all(3),
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(10),
                                                    color: blueDBF3.withValues(alpha: 0.5),
                                                  ),
                                                  child: const Icon(Icons.menu_book, color: blue3F9D, size: 24),
                                                ),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text_Widget(
                                                        text: coupon.name,
                                                        fontSize: font14,
                                                        fontweight: wt600,
                                                      ),
                                                      Text(
                                                        'Series: $seriesName • $leafCount Leafs/Book',
                                                        style: const TextStyle(fontSize: 11, color: grey5454),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Container(
                                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                                  decoration: BoxDecoration(
                                                    color: greenA140.withValues(alpha: 0.15),
                                                    borderRadius: BorderRadius.circular(8),
                                                  ),
                                                  child: Text(
                                                    '$totalBooks Books (${totalBooks * leafCount} Leafs)',
                                                    style: const TextStyle(
                                                      fontSize: 13,
                                                      fontWeight: FontWeight.bold,
                                                      color: Colors.green,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const Divider(height: 16),
                                            Wrap(
                                              spacing: 8,
                                              runSpacing: 6,
                                              children: validRanges.map((r) {
                                                final s = int.parse(r.startController.text.trim());
                                                final end = int.parse(r.endController.text.trim());
                                                final count = end - s + 1;
                                                return Container(
                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                  decoration: BoxDecoration(
                                                    color: whiteF7F7,
                                                    borderRadius: BorderRadius.circular(6),
                                                    border: Border.all(color: whiteE6E6),
                                                  ),
                                                  child: Text(
                                                    'Book #$s to #$end ($count books)',
                                                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: black1111),
                                                  ),
                                                );
                                              }).toList(),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  )
                                : Container())
                            : (loadedCoupons.isNotEmpty
                                ? ListView.builder(
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemCount: loadedCoupons.length,
                                    shrinkWrap: true,
                                    itemBuilder: (BuildContext context, int index) {
                                      final coupon = loadedCoupons[index];
                                      return Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 10),
                                        margin: const EdgeInsets.symmetric(
                                            horizontal: 3, vertical: 8),
                                        width: width / 1.1,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(15),
                                          color: whiteFFFF,
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                              height: 50,
                                              width: 50,
                                              margin: const EdgeInsets.only(right: 10),
                                              padding: const EdgeInsets.all(3),
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(10),
                                                boxShadow: const [
                                                  BoxShadow(
                                                    color: grey0D0D,
                                                    blurRadius: 1,
                                                    spreadRadius: 1,
                                                  ),
                                                ],
                                                color: whiteFFFF,
                                              ),
                                              child: Image.asset(
                                                'assets/petBottles/petBottle.png',
                                                scale: 3,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: coupon.name,
                                              fontSize: font14,
                                            ),
                                            const Spacer(),
                                            Text_Widget(
                                              text: stockProvider.couponQuantityControllers[coupon.couponId]?.text ?? '0',
                                              fontSize: font16,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  )
                                : Container())),
                    // Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: SecondaryButton_Widget(
                              text: 'Back',
                              height: height / 16,
                              onPressed: () {
                                provider.backToPreviousScreen();
                              }
                          ),
                        ),
                        sizedBoxWT20,
                        Expanded(
                          child: Consumer2<StoreManagerWebProvider,DashboardScreenProviderForStoreManager>(
                              builder: (context2, storeManPro,dashPro, _) {
                                return PrimaryButton_Widget(
                                    text: 'Submit',
                                    height: height / 16,
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return AlertBox_ProcessCompletedStoreMnager(
                                            fromStoreManagerInventory: false,
                                            fromStoreManagerStockTransfer: false,
                                            stockTransferScreenForDriver: false,
                                            stockTransfer3ForStoreOperator: false,
                                            stockTransferScreenForSalesExecutive: false,
                                            stockTransferScreenForStoreManagerWeb: false,
                                            stockInventoryTransferScreenForStoreManagerWeb: true,
                                            onConfirm: () {
                                              showDialog(
                                                context: context,
                                                barrierDismissible: false,
                                                builder: (BuildContext context) {
                                                  return const Center(
                                                    child: CircularProgressIndicator(),
                                                  );
                                                },
                                              );
                                              storeManPro.addStockTranferStoreManagerWareHouse();
                                              Future.delayed(Duration(seconds: 1), () {
                                                dashPro.backToWareHouseScreen();
                                                dashPro.backToPreviousScreen();
                                                Navigator.pop(context);
                                                Navigator.pop(context);
                                              });

                                            },
                                            onCancel: () {
                                              Navigator.pop(context);
                                            },
                                          );
                                        },
                                      );
                                    }
                                );
                              }
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }
    );
  }
}
