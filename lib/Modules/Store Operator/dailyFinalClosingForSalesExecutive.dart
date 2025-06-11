import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Store%20Operator/Widgets/alertBoxForProcessCompletedForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import 'Provider/DbProviderForStoreOperator.dart';
import 'Widgets/dailyClosingTable.dart';


class DailyfinalclosingscreenForSalesExecutive extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  final String? salesExecutiveName;
   DailyfinalclosingscreenForSalesExecutive({
    super.key,
    required this.addedByPhone,
     required this.addedById,
     required this.addedByName,
    this.salesExecutiveName,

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

                  // Initialize these lists

                  List<Map<String, dynamic>> fiveGallonLoadingListt = [];
                  List<Map<String, dynamic>> fiveGallonUnloadingListt = [];
                  fiveGallonLoadingListt = value.fiveGallonLoadingListt;
                  fiveGallonUnloadingListt = value.fiveGallonUnloadingListt;

                  List<String> allTransferIds = value.getAllTransferIds();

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
                      value.petBottlesLoadingList,
                      value.petBottlesUnloadingList
                  );

                  // Get all unique accessory product names
                  List<Map<String, dynamic>> totalAccessoriesStock =
                  value.calculateTotalStockForDailyClosingExecutive(
                      value.accessoriesLoadingList,
                      value.accessoriesUnloadingList
                  );
                  List<String> allAccessoryProducts = getAllUniqueProductNames(
                      value.accessoriesLoadingList,
                      value.accessoriesUnloadingList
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
                        //     ListView.builder(
                        //       shrinkWrap: true,
                        //       physics: NeverScrollableScrollPhysics(),
                        //       itemCount: gallonBottleName.length,
                        //       itemBuilder: (context, index) {
                        //         String productName = gallonBottleName[index];
                        //
                        //         // Find loaded quantity
                        //         int loadedCount = 0;
                        //         var loadedItem = fiveGallonLoadingListt.firstWhere(
                        //                 (e) => e["productName"] == productName,
                        //             orElse: () => {"quantity": 0}
                        //         );
                        //         if (loadedItem.containsKey("quantity")) {
                        //           loadedCount = loadedItem["quantity"] ?? 0;
                        //         }
                        //
                        //
                        //         int unloadedCount = 0;
                        //         var unloadedItem = fiveGallonUnloadingListt.firstWhere(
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
                        //         // Find loaded quantity or default to 0
                        //         int loadedQuantity = value.petBottlesLoadingList
                        //             .where((item) => item['productName'].toString() == productName)
                        //             .map((item) => int.tryParse(item['quantity']?.toString() ?? '0') ?? 0)
                        //             .fold(0, (prev, quantity) => prev + quantity);
                        //
                        //         // Calculate unloaded quantities
                        //         int unloadedQuantity = value.petBottlesUnloadingList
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
                        //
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
                        //         // Find loaded quantity or default to 0
                        //         int loadedQuantity = value.accessoriesLoadingList
                        //             .where((item) => item['productName'].toString() == productName)
                        //             .map((item) => int.tryParse(item['quantity']?.toString() ?? '0') ?? 0)
                        //             .fold(0, (prev, quantity) => prev + quantity);
                        //
                        //         // Calculate unloaded quantities for accessories
                        //         int unloadedQuantity = value.accessoriesUnloadingList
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
                        //
                        //     // if (value.petBottlesLoadingList.isNotEmpty || value.accessoriesLoadingList.isNotEmpty)
                        //     //   sizedBoxHT15,
                        //     // Container(
                        //     //   padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                        //     //   //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        //     //   decoration: BoxDecoration(
                        //     //     color: whiteFFFF,
                        //     //     borderRadius: BorderRadius.circular(16),
                        //     //     boxShadow: [
                        //     //       BoxShadow(
                        //     //         color: grey.withOpacity(0.2),
                        //     //         spreadRadius: 1,
                        //     //         blurRadius: 4,
                        //     //         offset: const Offset(0, 1),
                        //     //       ),
                        //     //     ],
                        //     //   ),
                        //     //   child: Column(
                        //     //     children: [
                        //     //       Row(
                        //     //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //     //         children: [
                        //     //           SizedBox(
                        //     //             child: Column(
                        //     //               crossAxisAlignment: CrossAxisAlignment.start,
                        //     //               children: [
                        //     //                 Text_Widget(
                        //     //                   text: routeName ?? "Route Name",
                        //     //                   fontSize: font16,
                        //     //                   fontweight: wt500,
                        //     //                 ),
                        //     //                 Text_Widget(
                        //     //                   text: '08/12/2024',
                        //     //                   fontSize: font14,
                        //     //                   fontweight: wt500,
                        //     //                 ),
                        //     //               ],
                        //     //             ),
                        //     //           ),
                        //     //           SizedBox(
                        //     //             child: Column(
                        //     //               crossAxisAlignment: CrossAxisAlignment.end,
                        //     //               children: [
                        //     //                 Text_Widget(
                        //     //                   text: 'Approved',
                        //     //                   fontSize: font14,
                        //     //                   fontweight: wt500,
                        //     //                   color: greenB315,
                        //     //                 ),
                        //     //                 Text_Widget(
                        //     //                   text: '09:00 AM',
                        //     //                   fontSize: font14,
                        //     //                   fontweight: wt500,
                        //     //                   color: grey5454,
                        //     //                 ),
                        //     //               ],
                        //     //             ),
                        //     //           ),
                        //     //         ],
                        //     //       ),
                        //     //       // loaded
                        //     //       StockTransferContainer_Widget(
                        //     //         title: 'Loaded',
                        //     //         filledCount: 10,
                        //     //         emptyCount: 0,
                        //     //         items: [
                        //     //           // Loaded PET Bottles
                        //     //           ...value.petBottlesLoadingList.map((item) {
                        //     //             return {
                        //     //               'label': item["productName"], // Product Name
                        //     //               'count': (item["quantity"] ?? 0).toString(), // Quantity
                        //     //             };
                        //     //           }),
                        //     //
                        //     //           // Loaded Accessories
                        //     //           ...value.accessoriesLoadingList.map((item) {
                        //     //             return {
                        //     //               'label': item["productName"], // Product Name
                        //     //               'count': (item["quantity"] ?? 0).toString(), // Quantity
                        //     //             };
                        //     //           }),
                        //     //         ],
                        //     //         icon: CupertinoIcons.arrow_up_circle_fill,
                        //     //         color: greenA140, // Keeping your original color
                        //     //         backgroundColor: Color.fromRGBO(186, 255, 186, 0.5),
                        //     //       ),
                        //     //
                        //     //     ],
                        //     //   ),
                        //     // ),
                        //     //
                        //     // // Second List Loaded And UnLoadedf
                        //     // sizedBoxHT10,
                        //     // if (value.petBottlesLoadingList.isNotEmpty &&
                        //     //     value.petBottlesUnloadingList.isNotEmpty ||
                        //     //     value.accessoriesLoadingList.isNotEmpty &&
                        //     //         value.accessoriesUnloadingList.isNotEmpty)
                        //     //   ListView.builder(
                        //     //     shrinkWrap: true,
                        //     //     itemCount: 1,
                        //     //     physics: ScrollPhysics(),
                        //     //     itemBuilder: (context, index) {
                        //     //       return Container(
                        //     //         padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                        //     //         decoration: BoxDecoration(
                        //     //           color: whiteFFFF,
                        //     //           borderRadius: BorderRadius.circular(16),
                        //     //           boxShadow: [
                        //     //             BoxShadow(
                        //     //               color: grey.withOpacity(0.2),
                        //     //               spreadRadius: 1,
                        //     //               blurRadius: 4,
                        //     //               offset: const Offset(0, 1),
                        //     //             ),
                        //     //           ],
                        //     //         ),
                        //     //         margin: const EdgeInsets.only(bottom: 8), // Add spacing if needed
                        //     //         child: Column(
                        //     //           children: [
                        //     //             // Header Section (Route & Date)
                        //     //             Row(
                        //     //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //     //               children: [
                        //     //                 SizedBox(
                        //     //                   child: Column(
                        //     //                     crossAxisAlignment: CrossAxisAlignment.start,
                        //     //                     children: [
                        //     //                       Text_Widget(
                        //     //                         text: "Route 106",
                        //     //                         fontSize: font16,
                        //     //                         fontweight: wt500,
                        //     //                       ),
                        //     //                       Text_Widget(
                        //     //                         text: '08/12/2024',
                        //     //                         fontSize: font14,
                        //     //                         fontweight: wt500,
                        //     //                       ),
                        //     //                     ],
                        //     //                   ),
                        //     //                 ),
                        //     //                 SizedBox(
                        //     //                   child: Column(
                        //     //                     crossAxisAlignment: CrossAxisAlignment.end,
                        //     //                     children: [
                        //     //                       Text_Widget(
                        //     //                         text: 'Approved',
                        //     //                         fontSize: font14,
                        //     //                         fontweight: wt500,
                        //     //                         color: greenB315,
                        //     //                       ),
                        //     //                       Text_Widget(
                        //     //                         text: '11:30 AM',
                        //     //                         fontSize: font14,
                        //     //                         fontweight: wt500,
                        //     //                         color: grey5454,
                        //     //                       ),
                        //     //                     ],
                        //     //                   ),
                        //     //                 ),
                        //     //               ],
                        //     //             ),
                        //     //
                        //     //             // **Unloaded Section (only show if unloading data exists)**
                        //     //             if (value.petBottlesUnloadingList.isNotEmpty || value.accessoriesUnloadingList.isNotEmpty)
                        //     //               StockTransferContainer_WidgetClose(
                        //     //                 title: 'UnLoaded',
                        //     //                 filledCount: 10,
                        //     //                 emptyCount: 0,
                        //     //                 items: [
                        //     //                   // Unloaded PET Bottles
                        //     //                   ...value.petBottlesUnloadingList.map((item) {
                        //     //                     return {
                        //     //                       'label': item["productName"],
                        //     //                       'count': (item["quantity"] ?? 0).toString(),
                        //     //                     };
                        //     //                   }),
                        //     //                   // Unloaded Accessories
                        //     //                   ...value.accessoriesUnloadingList.map((item) {
                        //     //                     return {
                        //     //                       'label': item["productName"],
                        //     //                       'count': (item["quantity"] ?? 0).toString(),
                        //     //                     };
                        //     //                   }),
                        //     //                 ],
                        //     //                 icon: CupertinoIcons.arrow_down_circle_fill,
                        //     //                 color: grey5454,
                        //     //                 backgroundColor: const Color.fromRGBO(255, 208, 202, 0.5),
                        //     //                 items2: [],
                        //     //               ),
                        //     //
                        //     //             StockTransferContainer_WidgetClose(
                        //     //               title: 'Loaded',
                        //     //               filledCount: 10,
                        //     //               emptyCount: 0,
                        //     //               items: [
                        //     //                 // Loaded PET Bottles
                        //     //                 ...value.petBottlesLoadingList.map((item) {
                        //     //                   return {
                        //     //                     'label': item["productName"],
                        //     //                     'count': (item["quantity"] ?? 0).toString(),
                        //     //                   };
                        //     //                 }),
                        //     //                 // Loaded Accessories
                        //     //                 ...value.accessoriesLoadingList.map((item) {
                        //     //                   return {
                        //     //                     'label': item["productName"],
                        //     //                     'count': (item["quantity"] ?? 0).toString(),
                        //     //                   };
                        //     //                 }),
                        //     //               ],
                        //     //               icon: CupertinoIcons.arrow_up_circle_fill,
                        //     //               color: greenA140,
                        //     //               backgroundColor: const Color.fromRGBO(186, 255, 186, 0.5),
                        //     //               items2: [],
                        //     //             ),
                        //     //           ],
                        //     //         ),
                        //     //       );
                        //     //     },
                        //     //   ),
                        //     //
                        //     //
                        //     // // Last UnLoaded Container
                        //     // sizedBoxHT10,
                        //     // if (value.petBottlesUnloadingList.isNotEmpty || value.accessoriesUnloadingList.isNotEmpty)
                        //     //   Container(
                        //     //     padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                        //     //     //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        //     //     decoration: BoxDecoration(
                        //     //       color: whiteFFFF,
                        //     //       borderRadius: BorderRadius.circular(16),
                        //     //       boxShadow: [
                        //     //         BoxShadow(
                        //     //           color: grey.withOpacity(0.2),
                        //     //           spreadRadius: 1,
                        //     //           blurRadius: 4,
                        //     //           offset: const Offset(0, 1),
                        //     //         ),
                        //     //       ],
                        //     //     ),
                        //     //     child: Column(
                        //     //       children: [
                        //     //         Row(
                        //     //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //     //           children: [
                        //     //             SizedBox(
                        //     //               child: Column(
                        //     //                 crossAxisAlignment: CrossAxisAlignment.start,
                        //     //                 children: [
                        //     //                   Text_Widget(
                        //     //                     text: routeName ?? "Route Name",
                        //     //                     fontSize: font16,
                        //     //                     fontweight: wt500,
                        //     //                   ),
                        //     //                   Text_Widget(
                        //     //                     text: '08/12/2024',
                        //     //                     fontSize: font14,
                        //     //                     fontweight: wt500,
                        //     //                   ),
                        //     //                 ],
                        //     //               ),
                        //     //             ),
                        //     //             SizedBox(
                        //     //               child: Column(
                        //     //                 crossAxisAlignment: CrossAxisAlignment.end,
                        //     //                 children: [
                        //     //                   Text_Widget(
                        //     //                     text: 'Approved',
                        //     //                     fontSize: font14,
                        //     //                     fontweight: wt500,
                        //     //                     color: greenB315,
                        //     //                   ),
                        //     //                   Text_Widget(
                        //     //                     text: '06:00 PM',
                        //     //                     fontSize: font14,
                        //     //                     fontweight: wt500,
                        //     //                     color: grey5454,
                        //     //                   ),
                        //     //                 ],
                        //     //               ),
                        //     //             ),
                        //     //           ],
                        //     //         ),
                        //     //         // unloaded
                        //     //
                        //     //
                        //     //         StockTransferContainer_Widget(
                        //     //           title: 'UnLoaded',
                        //     //           filledCount: 10,
                        //     //           emptyCount: 0,
                        //     //           items: [
                        //     //             // Unloaded PET Bottles
                        //     //             ...value.petBottlesUnloadingList.map((item) {
                        //     //               return {
                        //     //                 'label': item["productName"], // Product Name
                        //     //                 'count': (item["quantity"] ?? 0).toString(), // Quantity
                        //     //               };
                        //     //             }),
                        //     //
                        //     //             // Unloaded Accessories
                        //     //             ...value.accessoriesUnloadingList.map((item) {
                        //     //               return {
                        //     //                 'label': item["productName"], // Product Name
                        //     //                 'count': (item["quantity"] ?? 0).toString(), // Quantity
                        //     //               };
                        //     //             }),
                        //     //           ],
                        //     //           icon: CupertinoIcons.arrow_down_circle_fill,
                        //     //           color: grey5454, // Keeping your original color
                        //     //           backgroundColor: Color.fromRGBO(255, 208, 202, 0.5), // Keeping your original background color
                        //     //         ),
                        //     //
                        //     //       ],
                        //     //     ),
                        //     //   ),//
                        //   ],
                        // ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            BottleTrackerTable(),
                          ],
                        ),
                      ),
                    ),
                    bottomNavigationBar: Padding(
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
      margin: EdgeInsets.only(bottom: 8),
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
