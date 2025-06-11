import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../Provider/DbProviderForStoreOperator.dart';
import '../views/navBar_StoreOperator/navBar_storeOperator.dart';
import '../views/routeHomeScreen/Widget/LoadedAndUnLoadedList_Approved.dart';
import 'dailyClosingTable.dart';


class DailyfinalclosingscreenForRoute extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  final String? routeName;
  final bool isApprovalPending;
  DailyfinalclosingscreenForRoute({
    super.key,
    required this.addedByPhone,
    required this.addedById,
    required this.addedByName,
    this.routeName,
    this.isApprovalPending = false,

  });


  @override
  Widget build(BuildContext context) {


    final List<String> gallonBottleImg = [
      'assets/bottleFilled_Img.png',
      'assets/bottleEmpty_Img.png'
    ];
    final List<String> gallonBottleName = [
      "Five Gallon Bottle",

      'Empty Five Gallon',
    ];

    final List<String> petBottleImg = [
      "assets/petBottles/220ml.png",
      "assets/petBottles/b330ml.png",
      "assets/petBottles/b500ml.png",
      'assets/petBottles/petBottle.png'
    ];

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<DbProviderForStoreOperator>(
        builder: (context1,value,child) {
          // WidgetsBinding.instance.addPostFrameCallback((_) {
          //   final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
          //   provider.refreshRouteStockData(routeName??'');
          // });
          // Initialize these lists

          List<Map<String, dynamic>> fiveGallonLoadingList = [];
          List<Map<String, dynamic>> fiveGallonUnloadingList = [];
          fiveGallonLoadingList = value.fiveGallonLoadingListForRoute;
          fiveGallonUnloadingList = value.fiveGallonUnloadingListForRoute;



          List<String> getAllUniqueProductNames(List<Map<String, dynamic>> list1, List<Map<String, dynamic>> list2) {
            Set<String> productNames = {};

            for (var item in list1) {
              productNames.add(item["productName"]);
            }

            for (var item in list2) {
              productNames.add(item["productName"]);
            }

            return productNames.toList();
          }

          // Get all unique pet bottle product names
          List<String> allPetBottleProducts = getAllUniqueProductNames(
              value.petBottlesLoadingListForRoute,
              value.petBottlesUnloadingListForRoute
          );

          // Get all unique accessory product names
          List<Map<String, dynamic>> totalAccessoriesStock =
          value.calculateTotalStockForDailyClosingRoute(
              value.accessoriesLoadingListForRoute,
              value.accessoriesUnloadingListForRoute
          );

          List<String> getAllUniqueAccessoryNames(List<Map<String, dynamic>> list1, List<Map<String, dynamic>> list2) {
            Set<String> productNames = {};

            for (var item in list1) {
              productNames.add(item["productName"]);
            }

            for (var item in list2) {
              productNames.add(item["productName"]);
            }

            return productNames.toList();
          }


          List<String> allAccessoryProducts = getAllUniqueAccessoryNames(
              value.accessoriesLoadingListForRoute,
              value.accessoriesUnloadingListForRoute
          );

          return Scaffold(
              backgroundColor: whiteF7F7,
              appBar: Appbar_Widget(
                  title: "Daily Final Closing",
                  onBackPressed: () {
                    Navigator.pop(
                      context,
                    );
                  },
                  height: height / 12.7),
              body: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  // child: Column(
                  //   crossAxisAlignment: CrossAxisAlignment.start,
                  //   children: [
                  //     Text_Widget(
                  //       text: 'Transfer Log',
                  //       fontSize: font22,
                  //       fontweight: wt500,
                  //     ),
                  //     sizedBoxHT10,
                  //     Row(
                  //       children: [
                  //         Icon(
                  //           CupertinoIcons.arrow_up_circle_fill,
                  //           color: greenA140,
                  //           size: 20,
                  //         ),
                  //         sizedBoxWT5,
                  //         Text_Widget(
                  //           text: 'Loaded',
                  //           fontSize: font11,
                  //           color: grey5454,
                  //           fontweight: wt400,
                  //         ),
                  //         sizedBoxWT10,
                  //         Icon(
                  //           CupertinoIcons.arrow_down_circle_fill,
                  //           size: 20,
                  //           color: grey5D5D,
                  //         ),
                  //         sizedBoxWT5,
                  //         Text_Widget(
                  //           text: 'UnLoaded',
                  //           color: grey5454,
                  //           fontSize: font11,
                  //           fontweight: wt400,
                  //         ),
                  //       ],
                  //     ),
                  //     sizedBoxHT5,
                  //     // Five Gallon Bottles Section
                  //     // fiveGallonLoadingList.isEmpty?SizedBox():
                  //     Padding(
                  //       padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4),
                  //       child: Text_Widget(
                  //         text: '5 Gallon Bottles',
                  //         fontSize: font14,
                  //         fontweight: wt600,
                  //       ),
                  //     ),
                  //     sizedBoxHT5,
                  //     // Five Gallon Products List
                  //     // fiveGallonLoadingList.isEmpty?SizedBox():
                  //     ListView.builder(
                  //       shrinkWrap: true,
                  //       physics: NeverScrollableScrollPhysics(),
                  //       itemCount: gallonBottleName.length,
                  //       itemBuilder: (context, index) {
                  //         String productName = gallonBottleName[index];
                  //
                  //         // Find loaded quantity
                  //         int loadedCount = 0;
                  //         var loadedItem = fiveGallonLoadingList.firstWhere(
                  //                 (e) => e["productName"] == productName,
                  //             orElse: () => {"quantity": 0}
                  //         );
                  //         if (loadedItem.containsKey("quantity")) {
                  //           loadedCount = loadedItem["quantity"] ?? 0;
                  //         }
                  //
                  //
                  //         int unloadedCount = 0;
                  //         var unloadedItem = fiveGallonUnloadingList.firstWhere(
                  //                 (e) => e["productName"] == productName,
                  //             orElse: () => {"quantity": 0}
                  //         );
                  //         if (unloadedItem.containsKey("quantity")) {
                  //           unloadedCount = unloadedItem["quantity"] ?? 0;
                  //         }
                  //         return ProductCard(
                  //           productName: productName,
                  //           productImage: gallonBottleImg[index],
                  //           loadedCount: loadedCount,
                  //           unloadedCount: unloadedCount,
                  //         );
                  //       },
                  //     ),
                  //     allPetBottleProducts.isEmpty?SizedBox():
                  //     Padding(
                  //       padding: const EdgeInsets.symmetric(vertical: 8.0),
                  //       child: Text_Widget(
                  //         text: 'Pet Bottles',
                  //         fontSize: font14,
                  //         fontweight: wt600,
                  //       ),
                  //     ),
                  //     ListView.builder(
                  //       shrinkWrap: true,
                  //       physics: NeverScrollableScrollPhysics(),
                  //       itemCount: allPetBottleProducts.length,
                  //       itemBuilder: (context, index) {
                  //         String productName = allPetBottleProducts[index];
                  //
                  //         int loadedQuantity = value.petBottlesLoadingListForRoute
                  //             .where((item) => item['productName'].toString() == productName)
                  //             .map((item) => int.tryParse(item['quantity']?.toString() ?? '0') ?? 0)
                  //             .fold(0, (prev, quantity) => prev + quantity);
                  //
                  //         // Calculate unloaded quantities
                  //         int unloadedQuantity = value.petBottlesUnloadingListForRoute
                  //             .where((item) => item['productName'].toString() == productName)
                  //             .map((item) => int.tryParse(item['quantity']?.toString() ?? '0') ?? 0)
                  //             .fold(0, (prev, quantity) => prev + quantity);
                  //
                  //         return ProductCard(
                  //           productName: productName,
                  //           productImage: petBottleImg[index % petBottleImg.length],
                  //           loadedCount: loadedQuantity,
                  //           unloadedCount: unloadedQuantity,
                  //         );
                  //       },
                  //     ),
                  //     totalAccessoriesStock.isEmpty?SizedBox():
                  //     Padding(
                  //       padding: const EdgeInsets.symmetric(vertical: 8.0),
                  //       child: Text_Widget(
                  //         text: 'Accessories',
                  //         fontSize: font14,
                  //         fontweight: wt600,
                  //       ),
                  //     ),
                  //
                  //     ListView.builder(
                  //       shrinkWrap: true,
                  //       physics: NeverScrollableScrollPhysics(),
                  //       itemCount: allAccessoryProducts.length,
                  //       itemBuilder: (context, index) {
                  //         String productName = allAccessoryProducts[index];
                  //
                  //         // Calculate loaded quantities for accessories
                  //         int loadedQuantity = value.accessoriesLoadingListForRoute
                  //             .where((item) => item['productName'].toString() == productName)
                  //             .map((item) => int.tryParse(item['quantity']?.toString() ?? '0') ?? 0)
                  //             .fold(0, (prev, quantity) => prev + quantity);
                  //
                  //         // Calculate unloaded quantities for accessories
                  //         int unloadedQuantity = value.accessoriesUnloadingListForRoute
                  //             .where((item) => item['productName'].toString() == productName)
                  //             .map((item) => int.tryParse(item['quantity']?.toString() ?? '0') ?? 0)
                  //             .fold(0, (prev, quantity) => prev + quantity);
                  //
                  //         return ProductCard(
                  //             productName: productName,
                  //             productImage: petBottleImg[index % petBottleImg.length],
                  //             loadedCount: loadedQuantity,
                  //             unloadedCount: unloadedQuantity,
                  //         );
                  //   },
                  // ),
                  //
                  // //
                  // //       // only loaded ............
                  // //       sizedBoxHT15,
                  // //     if (hasOnlyLoadedItems)
                  // //     Container(
                  // //       padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                  // //       //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  // //       decoration: BoxDecoration(
                  // //         color: whiteFFFF,
                  // //         borderRadius: BorderRadius.circular(16),
                  // //         boxShadow: [
                  // //           BoxShadow(
                  // //             color: grey.withOpacity(0.2),
                  // //             spreadRadius: 1,
                  // //             blurRadius: 4,
                  // //             offset: const Offset(0, 1),
                  // //           ),
                  // //         ],
                  // //       ),
                  // //       child: Column(
                  // //         children: [
                  // //           Row(
                  // //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  // //             children: [
                  // //               SizedBox(
                  // //                 child: Column(
                  // //                   crossAxisAlignment: CrossAxisAlignment.start,
                  // //                   children: [
                  // //                     Text_Widget(
                  // //                       text: "Route No:${routeName ?? 'Route Name'}",
                  // //                       fontSize: font16,
                  // //                       fontweight: wt500,
                  // //                     ),
                  // //                     Text_Widget(
                  // //                       text: '08/12/2024',
                  // //                       fontSize: font14,
                  // //                       fontweight: wt500,
                  // //                     ),
                  // //                   ],
                  // //                 ),
                  // //               ),
                  // //               SizedBox(
                  // //                 child: Column(
                  // //                   crossAxisAlignment: CrossAxisAlignment.end,
                  // //                   children: [
                  // //                     Text_Widget(
                  // //                       text: 'Approved',
                  // //                       fontSize: font14,
                  // //                       fontweight: wt500,
                  // //                       color: greenB315,
                  // //                     ),
                  // //                     Text_Widget(
                  // //                       text: '09:00 AM',
                  // //                       fontSize: font14,
                  // //                       fontweight: wt500,
                  // //                       color: grey5454,
                  // //                     ),
                  // //                   ],
                  // //                 ),
                  // //               ),
                  // //             ],
                  // //           ),
                  // //           // loaded
                  // //       StockTransferContainer_WidgetClose(
                  // //         title: 'Loaded',
                  // //         filledCount: fiveGallonLoadingList
                  // //             .where((item) => item["productName"] == "Five Gallon Bottle")
                  // //             .map((item) => (item["quantity"] ?? 0) as int)
                  // //             .fold(0, (prev, qty) => prev + qty),
                  // //
                  // //         emptyCount: fiveGallonLoadingList
                  // //             .where((item) => item["productName"] == "Empty Five Gallon")
                  // //             .map((item) => (item["quantity"] ?? 0) as int)
                  // //             .fold(0, (prev, qty) => prev + qty),
                  // //         items: [
                  // //           // Loaded PET Bottles
                  // //           ...value.petBottlesLoadingListForRoute.map((item) {
                  // //             return {
                  // //               'label': item["productName"],
                  // //               'count': (item["quantity"] ?? 0).toString(),
                  // //             };
                  // //           }),
                  // //           // Loaded Accessories
                  // //           ...value.accessoriesLoadingListForRoute.map((item) {
                  // //             return {
                  // //               'label': item["productName"],
                  // //               'count': (item["quantity"] ?? 0).toString(),
                  // //             };
                  // //           }),
                  // //         ],
                  // //         icon: CupertinoIcons.arrow_up_circle_fill,
                  // //         color: greenA140,
                  // //         backgroundColor: const Color.fromRGBO(186, 255, 186, 0.5),
                  // //         items2: [],
                  // //       ),
                  // //       ]
                  // //     ),
                  // //
                  // //     ),
                  // //
                  // //
                  // // // loaded and unloaded at a same time list .......
                  // //     if (hasBothLoadedAndUnloadedItems)
                  // //     sizedBoxHT10,
                  // //       ListView.builder(
                  // //         shrinkWrap: true,
                  // //         itemCount: 1,
                  // //         physics: ScrollPhysics(),
                  // //         itemBuilder: (context, index) {
                  // //           return Container(
                  // //             padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                  // //             decoration: BoxDecoration(
                  // //               color: whiteFFFF,
                  // //               borderRadius: BorderRadius.circular(16),
                  // //               boxShadow: [
                  // //                 BoxShadow(
                  // //                   color: grey.withOpacity(0.2),
                  // //                   spreadRadius: 1,
                  // //                   blurRadius: 4,
                  // //                   offset: const Offset(0, 1),
                  // //                 ),
                  // //               ],
                  // //             ),
                  // //             margin: const EdgeInsets.only(bottom: 8), // Add spacing if needed
                  // //             child: Column(
                  // //               children: [
                  // //                 // Header Section (Route & Date)
                  // //                 Row(
                  // //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  // //                   children: [
                  // //                     SizedBox(
                  // //                       child: Column(
                  // //                         crossAxisAlignment: CrossAxisAlignment.start,
                  // //                         children: [
                  // //                           Text_Widget(
                  // //                             text: "Route 106",
                  // //                             fontSize: font16,
                  // //                             fontweight: wt500,
                  // //                           ),
                  // //                           Text_Widget(
                  // //                             text: '08/12/2024',
                  // //                             fontSize: font14,
                  // //                             fontweight: wt500,
                  // //                           ),
                  // //                         ],
                  // //                       ),
                  // //                     ),
                  // //                     SizedBox(
                  // //                       child: Column(
                  // //                         crossAxisAlignment: CrossAxisAlignment.end,
                  // //                         children: [
                  // //                           Text_Widget(
                  // //                             text: 'Approved',
                  // //                             fontSize: font14,
                  // //                             fontweight: wt500,
                  // //                             color: greenB315,
                  // //                           ),
                  // //                           Text_Widget(
                  // //                             text: '11:30 AM',
                  // //                             fontSize: font14,
                  // //                             fontweight: wt500,
                  // //                             color: grey5454,
                  // //                           ),
                  // //                         ],
                  // //                       ),
                  // //                     ),
                  // //                   ],
                  // //                 ),
                  // //
                  // //                 // **Unloaded Section (only show if unloading data exists)**
                  // //
                  // //                 StockTransferContainer_WidgetClose(
                  // //                   title: 'UnLoaded',
                  // //                   filledCount: fiveGallonUnloadingList
                  // //                       .where((item) => item["productName"] == "Five Gallon Bottle")
                  // //                       .map((item) => (item["quantity"] ?? 0) as int)
                  // //                       .fold(0, (prev, qty) => prev + qty),
                  // //
                  // //                   emptyCount: fiveGallonUnloadingList
                  // //                       .where((item) => item["productName"] == "Empty Five Gallon")
                  // //                       .map((item) => (item["quantity"] ?? 0) as int)
                  // //                       .fold(0, (prev, qty) => prev + qty),
                  // //                   items: [
                  // //                     // Unloaded PET Bottles
                  // //                     ...value.petBottlesUnloadingListForRoute.map((item) {
                  // //                       return {
                  // //                         'label': item["productName"],
                  // //                         'count': (item["quantity"] ?? 0).toString(),
                  // //                       };
                  // //                     }),
                  // //                     // Unloaded Accessories
                  // //                     ...value.accessoriesUnloadingListForRoute.map((item) {
                  // //                       return {
                  // //                         'label': item["productName"],
                  // //                         'count': (item["quantity"] ?? 0).toString(),
                  // //                       };
                  // //                     }),
                  // //                   ],
                  // //                   icon: CupertinoIcons.arrow_down_circle_fill,
                  // //                   color: grey5454,
                  // //                   backgroundColor: const Color.fromRGBO(255, 208, 202, 0.5),
                  // //                   items2: [],
                  // //                 ),
                  // //
                  // //                 StockTransferContainer_WidgetClose(
                  // //                   title: 'Loaded',
                  // //                   filledCount: fiveGallonLoadingList
                  // //                       .where((item) => item["productName"] == "Five Gallon Bottle")
                  // //                       .map((item) => (item["quantity"] ?? 0) as int)
                  // //                       .fold(0, (prev, qty) => prev + qty),
                  // //
                  // //                   emptyCount: fiveGallonLoadingList
                  // //                       .where((item) => item["productName"] == "Empty Five Gallon")
                  // //                       .map((item) => (item["quantity"] ?? 0) as int)
                  // //                       .fold(0, (prev, qty) => prev + qty),
                  // //                   items: [
                  // //                     // Loaded PET Bottles
                  // //                     ...value.petBottlesLoadingListForRoute.map((item) {
                  // //                       return {
                  // //                         'label': item["productName"],
                  // //                         'count': (item["quantity"] ?? 0).toString(),
                  // //                       };
                  // //                     }),
                  // //                     // Loaded Accessories
                  // //                     ...value.accessoriesLoadingListForRoute.map((item) {
                  // //                       return {
                  // //                         'label': item["productName"],
                  // //                         'count': (item["quantity"] ?? 0).toString(),
                  // //                       };
                  // //                     }),
                  // //                   ],
                  // //                   icon: CupertinoIcons.arrow_up_circle_fill,
                  // //                   color: greenA140,
                  // //                   backgroundColor: const Color.fromRGBO(186, 255, 186, 0.5),
                  // //                   items2: [],
                  // //                 ),
                  // //               ],
                  // //             ),
                  // //           );
                  // //         },
                  // //       ),
                  // //
                  // //     //  UnLoaded only ......
                  // //     if (hasOnlyUnloadedItems)
                  // //     sizedBoxHT10,
                  // //       Container(
                  // //         padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                  // //         //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  // //         decoration: BoxDecoration(
                  // //           color: whiteFFFF,
                  // //           borderRadius: BorderRadius.circular(16),
                  // //           boxShadow: [
                  // //             BoxShadow(
                  // //               color: grey.withOpacity(0.2),
                  // //               spreadRadius: 1,
                  // //               blurRadius: 4,
                  // //               offset: const Offset(0, 1),
                  // //             ),
                  // //           ],
                  // //         ),
                  // //         child: Column(
                  // //           children: [
                  // //             Row(
                  // //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  // //               children: [
                  // //                 SizedBox(
                  // //                   child: Column(
                  // //                     crossAxisAlignment: CrossAxisAlignment.start,
                  // //                     children: [
                  // //                       Text_Widget(
                  // //                         text: routeName ?? "Route Name",
                  // //                         fontSize: font16,
                  // //                         fontweight: wt500,
                  // //                       ),
                  // //                       Text_Widget(
                  // //                         text: '08/12/2024',
                  // //                         fontSize: font14,
                  // //                         fontweight: wt500,
                  // //                       ),
                  // //                     ],
                  // //                   ),
                  // //                 ),
                  // //                 SizedBox(
                  // //                   child: Column(
                  // //                     crossAxisAlignment: CrossAxisAlignment.end,
                  // //                     children: [
                  // //                       Text_Widget(
                  // //                         text: 'Approved',
                  // //                         fontSize: font14,
                  // //                         fontweight: wt500,
                  // //                         color: greenB315,
                  // //                       ),
                  // //                       Text_Widget(
                  // //                         text: '06:00 PM',
                  // //                         fontSize: font14,
                  // //                         fontweight: wt500,
                  // //                         color: grey5454,
                  // //                       ),
                  // //                     ],
                  // //                   ),
                  // //                 ),
                  // //               ],
                  // //             ),
                  // //             // unloaded
                  // //
                  // //
                  // //             StockTransferContainer_WidgetClose(
                  // //               title: 'UnLoaded',
                  // //               filledCount: fiveGallonUnloadingList
                  // //                   .where((item) => item["productName"] == "Five Gallon Bottle")
                  // //                   .map((item) => (item["quantity"] ?? 0) as int)
                  // //                   .fold(0, (prev, qty) => prev + qty),
                  // //
                  // //               emptyCount: fiveGallonUnloadingList
                  // //                   .where((item) => item["productName"] == "Empty Five Gallon")
                  // //                   .map((item) => (item["quantity"] ?? 0) as int)
                  // //                   .fold(0, (prev, qty) => prev + qty),
                  // //               items: [
                  // //                 // Unloaded PET Bottles
                  // //                 ...value.petBottlesUnloadingListForRoute.map((item) {
                  // //                   return {
                  // //                     'label': item["productName"],
                  // //                     'count': (item["quantity"] ?? 0).toString(),
                  // //                   };
                  // //                 }),
                  // //                 // Unloaded Accessories
                  // //                 ...value.accessoriesUnloadingListForRoute.map((item) {
                  // //                   return {
                  // //                     'label': item["productName"],
                  // //                     'count': (item["quantity"] ?? 0).toString(),
                  // //                   };
                  // //                 }),
                  // //               ],
                  // //               icon: CupertinoIcons.arrow_down_circle_fill,
                  // //               color: grey5454,
                  // //               backgroundColor: const Color.fromRGBO(255, 208, 202, 0.5),
                  // //               items2: [],
                  // //             ),
                  // //
                  // //           ],
                  // //         ),
                  // //       ),//
                  //   ],
                  //
                  // ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BottleTrackerTable(),
                    ],
                  ),
                ),
              ),

              bottomNavigationBar: isApprovalPending
                  ? null
                  :Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 23),
                child: PrimaryButton_Widget(
                  text: "Daily Final Closing",
                  onPressed: () => showDialog(
                    context: context,
                    builder: (context) =>
                        AlertBox_ProcessCompletedForStoreOperator(
                          onCancel: () {
                            callNext(NavBar_storeOparator(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,regionId: '',), context);
                          },
                          onConfirm: () async {
                            // Show loading indicator
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (BuildContext context) {
                                return Center(child: CircularProgressIndicator());
                              },
                            );

                            try {
                              List<String> allTransferIds = value.getAllTransferIdsForRoute().cast<String>();
                              // Call the function to update status
                              print("Transfer IDs to update: ${allTransferIds.length}");
                              for (String id in allTransferIds) {
                                print("ID: $id");
                              }
                              await value.updateExecutiveStatus(allTransferIds);

                              // Close loading dialog
                              Navigator.of(context).pop();

                              // Navigate back to main screen
                              Future.delayed(Duration(milliseconds: 500), () {
                                callNextReplacement(NavBar_storeOparator(addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,regionId: '',), context);
                              });
                            } catch (e) {
                              // Close loading dialog
                              Navigator.of(context).pop();

                              // Show error message
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Error updating status: $e"))
                              );
                            }
                          },
                        ),
                  ),
                ),
              )
          );
        }
    );
  }
}


class AlertBox_ProcessCompletedForStoreOperator extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  AlertBox_ProcessCompletedForStoreOperator({
    super.key,
    required this.onCancel,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteFFFF,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: 'Closing Completed',
                fontSize: font16,
                fontweight: wt500,
              ),
              Text_Widget(
                text:
                'Daily Closing Process completed. Confirm to update in records.',
                fontSize: font12,
                fontweight: wt400,
              ),
            ],
          ),
          sizedBoxHT25,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              InkWell(
                onTap: onCancel,
                child: Container(
                  height: height / 23,
                  width: width / 5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: greyF4F4,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "Cancel",
                      fontSize: font14,
                      fontweight: wt600,
                      color: black1111,
                    ),
                  ),
                ),
              ),
              sizedBoxWT10,
              InkWell(
                onTap: onConfirm,
                child: Container(
                  height: height / 23,
                  width: width / 5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: blue3F9D,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "Confirm",
                      fontSize: font14,
                      fontweight: wt600,
                      color: whiteFFFF,
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}



class ProductCard extends StatelessWidget {
  const ProductCard(
      {super.key,
        required this.productName,
        required this.productImage,
        required this.loadedCount,
        required this.unloadedCount});
  final String productName;
  final String productImage;
  final int loadedCount;
  final int unloadedCount;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      margin: EdgeInsets.symmetric(vertical: 3),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      //margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
      width: width / 1.1,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Row(
        children: [
          Flexible(
            flex: 5,
            child: Row(
              children: [
                Container(
                  height: height / 19,
                  width: width / 8,
                  margin: EdgeInsets.only(right: 4),
                  padding: EdgeInsets.all(6),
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
                  child: Image(
                    image: AssetImage(productImage),
                  ),
                ),
                Expanded(
                  child: Text_Widget(
                    text: productName,
                    fontSize: font14,
                    textOverflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          //const Spacer(),
          Flexible(
            flex: 3,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        CupertinoIcons.arrow_up_circle_fill,
                        size: 24,
                        color: greenA140,
                      ),
                      Text_Widget(
                        text: loadedCount.toString(),
                        fontSize: font16,
                        fontweight: wt600,
                      ),
                    ],
                  ),
                ),
                sizedBoxWT5,
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        CupertinoIcons.arrow_down_circle_fill,
                        size: 24,
                        color: grey5D5D,
                      ),
                      Text_Widget(
                        text: unloadedCount.toString(),
                        fontSize: font16,
                        fontweight: wt600,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
