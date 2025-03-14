import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/AlertBoxes/AlertBox_ClosingCompleted.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Operator/Widgets/dailyFinalClosingScreen.dart';


class DailyClosingPageStoreManagerWeb extends StatelessWidget {
  const DailyClosingPageStoreManagerWeb({super.key});

  @override
  Widget build(BuildContext context) {

    final provider =
    Provider.of<DashboardScreenProviderForStoreManager>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                  color: whiteFFFF, border: Border.all(color: greyEBEB)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      provider.backToPreviusDailyClosing();
                    },
                    child: Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: whiteFFFF,
                          boxShadow: [
                            BoxShadow(
                              color: Color(
                                  0x14000000), // Equivalent to #00000014 (8% opacity)
                              offset: Offset(0, 0), // No offset
                              blurRadius: 16, // Blur radius
                              spreadRadius: 0, // Spread radius
                            ),
                          ],
                          border: Border.all(color: greyEBEB)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.chevron_left,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: width / 50,
                  ),
                  Text_Widget(
                    text: "Daily Final Closing",
                    fontSize: 18,
                    fontweight: FontWeight.w500,
                    color: black1111,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),

            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12),
                width: width,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  border: Border.all(
                    color: Colors.grey.withOpacity(0.55),
                    width: 0.34,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Container(
                        width: width,
                        height: 50,
                        decoration: BoxDecoration(
                            color: Colors.grey.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(8)
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10,top: 15),
                          child: Text(
                            "Route - 203",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              fontFamily: "Poppins",
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text_Widget(
                          text: 'Transfer Log',
                          fontSize: font17,
                          fontweight: wt500,
                        ),
                      ),
                      sizedBoxHT10,
                      Row(
                        children: [
                          Icon(
                            CupertinoIcons.arrow_up_circle_fill,
                            color: greenA140,
                            size: 20,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: 'Loaded',
                            fontSize: font11,
                            color: grey5454,
                            fontweight: wt400,
                          ),
                          sizedBoxWT10,
                          Icon(
                            CupertinoIcons.arrow_down_circle_fill,
                            size: 20,
                            color: grey5D5D,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: 'UnLoaded',
                            color: grey5454,
                            fontSize: font11,
                            fontweight: wt400,
                          ),
                        ],
                      ),
                      sizedBoxHT5,
                      // Five Gallon Bottles Section
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4),
                        child: Text_Widget(
                          text: '5 Gallon Bottles',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ),
                      sizedBoxHT5,
                      // Five Gallon Products List
                      // ListView.builder(
                      //   shrinkWrap: true,
                      //   physics: NeverScrollableScrollPhysics(),
                      //   itemCount: .length,
                      //   itemBuilder: (context, index) {
                      //     String productName = [index];
                      //
                      //     // Find loaded quantity
                      //     int loadedCount = 0;
                      //     var loadedItem =
                      //         .firstWhere((e) => e["productName"] == productName,
                      //         orElse: () => {"quantity": 0});
                      //     if (loadedItem.containsKey("quantity")) {
                      //       loadedCount = loadedItem["quantity"] ?? 0;
                      //     }
                      //
                      //     // Find unloaded quantity
                      //     int unloadedCount = 0;
                      //     var unloadedItem =
                      //         .firstWhere((e) => e["productName"] == productName,
                      //         orElse: () => {"quantity": 0});
                      //     if (unloadedItem.containsKey("quantity")) {
                      //       unloadedCount = unloadedItem["quantity"] ?? 0;
                      //     }
                      //
                      //     return ProductCard(
                      //       productName: productName,
                      //       productImage: [index],
                      //       loadedCount: loadedCount,
                      //       unloadedCount: unloadedCount,
                      //     );
                      //   },
                      // ),
                      //
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Text_Widget(
                          text: 'Pet Bottles',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ),
                      // ListView.builder(
                      //   shrinkWrap: true,
                      //   physics: NeverScrollableScrollPhysics(),
                      //   itemCount: allPetBottleProducts.length,
                      //   itemBuilder: (context, index) {
                      //     String productName = allPetBottleProducts[index];
                      //
                      //     // Find loaded quantity or default to 0
                      //     int loadedCount = 0;
                      //     var loadedItem = value.petBottlesLoadingList
                      //         .firstWhere((e) => e["productName"] == productName,
                      //         orElse: () => {"quantity": 0});
                      //     if (loadedItem.containsKey("quantity")) {
                      //       loadedCount = loadedItem["quantity"] ?? 0;
                      //     }
                      //
                      //     // Find unloaded quantity or default to 0
                      //     int unloadedCount = 0;
                      //     var unloadedItem = value.petBottlesUnloadingList
                      //         .firstWhere((e) => e["productName"] == productName,
                      //         orElse: () => {"quantity": 0});
                      //     if (unloadedItem.containsKey("quantity")) {
                      //       unloadedCount = unloadedItem["quantity"] ?? 0;
                      //     }
                      //
                      //     return ProductCard(
                      //       productName: productName,
                      //       productImage: petBottleImg[index % petBottleImg.length],
                      //       loadedCount: loadedCount,
                      //       unloadedCount: unloadedCount,
                      //     );
                      //   },
                      // ),

                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Text_Widget(
                          text: 'Accessories',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ),

                      // ListView.builder(
                      //   shrinkWrap: true,
                      //   physics: NeverScrollableScrollPhysics(),
                      //   itemCount: allAccessoryProducts.length,
                      //   itemBuilder: (context, index) {
                      //     String productName = allAccessoryProducts[index];
                      //
                      //     // Find loaded quantity or default to 0
                      //     int loadedCount = 0;
                      //     var loadedItem = value.accessoriesLoadingList
                      //         .firstWhere((e) => e["productName"] == productName,
                      //         orElse: () => {"quantity": 0});
                      //     if (loadedItem.containsKey("quantity")) {
                      //       loadedCount = loadedItem["quantity"] ?? 0;
                      //     }
                      //
                      //     // Find unloaded quantity or default to 0
                      //     int unloadedCount = 0;
                      //     var unloadedItem = value.accessoriesUnloadingList
                      //         .firstWhere((e) => e["productName"] == productName,
                      //         orElse: () => {"quantity": 0});
                      //     if (unloadedItem.containsKey("quantity")) {
                      //       unloadedCount = unloadedItem["quantity"] ?? 0;
                      //     }
                      //
                      //     return ProductCard(
                      //       productName: productName,
                      //       productImage: [index % petBottleImg.length],
                      //       loadedCount: loadedCount,
                      //       unloadedCount: unloadedCount,
                      //     );
                      //   },
                      // ),
                      //
                      //
                      //   sizedBoxHT15,
                      // Container(
                      //   padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                      //   //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      //   decoration: BoxDecoration(
                      //     color: whiteFFFF,
                      //     borderRadius: BorderRadius.circular(16),
                      //     boxShadow: [
                      //       BoxShadow(
                      //         color: grey.withOpacity(0.2),
                      //         spreadRadius: 1,
                      //         blurRadius: 4,
                      //         offset: const Offset(0, 1),
                      //       ),
                      //     ],
                      //   ),
                      //   child: Column(
                      //     children: [
                      //       Row(
                      //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //         children: [
                      //           SizedBox(
                      //             child: Column(
                      //               crossAxisAlignment: CrossAxisAlignment.start,
                      //               children: [
                      //                 Text_Widget(
                      //                   text: routeName ?? "Route Name",
                      //                   fontSize: font16,
                      //                   fontweight: wt500,
                      //                 ),
                      //                 Text_Widget(
                      //                   text: '08/12/2024',
                      //                   fontSize: font14,
                      //                   fontweight: wt500,
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //           SizedBox(
                      //             child: Column(
                      //               crossAxisAlignment: CrossAxisAlignment.end,
                      //               children: [
                      //                 Text_Widget(
                      //                   text: 'Approved',
                      //                   fontSize: font14,
                      //                   fontweight: wt500,
                      //                   color: greenB315,
                      //                 ),
                      //                 Text_Widget(
                      //                   text: '09:00 AM',
                      //                   fontSize: font14,
                      //                   fontweight: wt500,
                      //                   color: grey5454,
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //         ],
                      //       ),
                      //       // loaded
                      //       StockTransferContainer_Widget(
                      //         title: 'Loaded',
                      //         filledCount: 10,
                      //         emptyCount: 0,
                      //         items: [
                      //           // Loaded PET Bottles
                      //           ...value.petBottlesLoadingList.map((item) {
                      //             return {
                      //               'label': item["productName"], // Product Name
                      //               'count': (item["quantity"] ?? 0).toString(), // Quantity
                      //             };
                      //           }),
                      //
                      //           // Loaded Accessories
                      //           ...value.accessoriesLoadingList.map((item) {
                      //             return {
                      //               'label': item["productName"], // Product Name
                      //               'count': (item["quantity"] ?? 0).toString(), // Quantity
                      //             };
                      //           }),
                      //         ],
                      //         icon: CupertinoIcons.arrow_up_circle_fill,
                      //         color: greenA140, // Keeping your original color
                      //         backgroundColor: Color.fromRGBO(186, 255, 186, 0.5),
                      //       ),
                      //
                      //     ],
                      //   ),
                      // ),
                      //
                      // // Second List Loaded And UnLoadedf
                      // sizedBoxHT10,
                      //
                      //   ListView.builder(
                      //     shrinkWrap: true,
                      //     itemCount: 1,
                      //     physics: ScrollPhysics(),
                      //     itemBuilder: (context, index) {
                      //       return Container(
                      //         padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                      //         decoration: BoxDecoration(
                      //           color: whiteFFFF,
                      //           borderRadius: BorderRadius.circular(16),
                      //           boxShadow: [
                      //             BoxShadow(
                      //               color: grey.withOpacity(0.2),
                      //               spreadRadius: 1,
                      //               blurRadius: 4,
                      //               offset: const Offset(0, 1),
                      //             ),
                      //           ],
                      //         ),
                      //         margin: const EdgeInsets.only(bottom: 8), // Add spacing if needed
                      //         child: Column(
                      //           children: [
                      //             // Header Section (Route & Date)
                      //             Row(
                      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //               children: [
                      //                 SizedBox(
                      //                   child: Column(
                      //                     crossAxisAlignment: CrossAxisAlignment.start,
                      //                     children: [
                      //                       Text_Widget(
                      //                         text: "Route 106",
                      //                         fontSize: font16,
                      //                         fontweight: wt500,
                      //                       ),
                      //                       Text_Widget(
                      //                         text: '08/12/2024',
                      //                         fontSize: font14,
                      //                         fontweight: wt500,
                      //                       ),
                      //                     ],
                      //                   ),
                      //                 ),
                      //                 SizedBox(
                      //                   child: Column(
                      //                     crossAxisAlignment: CrossAxisAlignment.end,
                      //                     children: [
                      //                       Text_Widget(
                      //                         text: 'Approved',
                      //                         fontSize: font14,
                      //                         fontweight: wt500,
                      //                         color: greenB315,
                      //                       ),
                      //                       Text_Widget(
                      //                         text: '11:30 AM',
                      //                         fontSize: font14,
                      //                         fontweight: wt500,
                      //                         color: grey5454,
                      //                       ),
                      //                     ],
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //
                      //             // **Unloaded Section (only show if unloading data exists)**
                      //             if (value.petBottlesUnloadingList.isNotEmpty || value.accessoriesUnloadingList.isNotEmpty)
                      //               StockTransferContainer_WidgetClose(
                      //                 title: 'UnLoaded',
                      //                 filledCount: 10,
                      //                 emptyCount: 0,
                      //                 items: [
                      //                   // Unloaded PET Bottles
                      //                   ...value.petBottlesUnloadingList.map((item) {
                      //                     return {
                      //                       'label': item["productName"],
                      //                       'count': (item["quantity"] ?? 0).toString(),
                      //                     };
                      //                   }),
                      //                   // Unloaded Accessories
                      //                   ...value.accessoriesUnloadingList.map((item) {
                      //                     return {
                      //                       'label': item["productName"],
                      //                       'count': (item["quantity"] ?? 0).toString(),
                      //                     };
                      //                   }),
                      //                 ],
                      //                 icon: CupertinoIcons.arrow_down_circle_fill,
                      //                 color: grey5454,
                      //                 backgroundColor: const Color.fromRGBO(255, 208, 202, 0.5),
                      //                 items2: [],
                      //               ),
                      //
                      //             StockTransferContainer_WidgetClose(
                      //               title: 'Loaded',
                      //               filledCount: 10,
                      //               emptyCount: 0,
                      //               items: [
                      //                 // Loaded PET Bottles
                      //                 ...value.petBottlesLoadingList.map((item) {
                      //                   return {
                      //                     'label': item["productName"],
                      //                     'count': (item["quantity"] ?? 0).toString(),
                      //                   };
                      //                 }),
                      //                 // Loaded Accessories
                      //                 ...value.accessoriesLoadingList.map((item) {
                      //                   return {
                      //                     'label': item["productName"],
                      //                     'count': (item["quantity"] ?? 0).toString(),
                      //                   };
                      //                 }),
                      //               ],
                      //               icon: CupertinoIcons.arrow_up_circle_fill,
                      //               color: greenA140,
                      //               backgroundColor: const Color.fromRGBO(186, 255, 186, 0.5),
                      //               items2: [],
                      //             ),
                      //           ],
                      //         ),
                      //       );
                      //     },
                      //   ),
                      //
                      //
                      // // Last UnLoaded Container
                      // sizedBoxHT10,
                      //
                      //   Container(
                      //     padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                      //     //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      //     decoration: BoxDecoration(
                      //       color: whiteFFFF,
                      //       borderRadius: BorderRadius.circular(16),
                      //       boxShadow: [
                      //         BoxShadow(
                      //           color: grey.withOpacity(0.2),
                      //           spreadRadius: 1,
                      //           blurRadius: 4,
                      //           offset: const Offset(0, 1),
                      //         ),
                      //       ],
                      //     ),
                      //     child: Column(
                      //       children: [
                      //         Row(
                      //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //           children: [
                      //             SizedBox(
                      //               child: Column(
                      //                 crossAxisAlignment: CrossAxisAlignment.start,
                      //                 children: [
                      //                   Text_Widget(
                      //                     text: routeName ?? "Route Name",
                      //                     fontSize: font16,
                      //                     fontweight: wt500,
                      //                   ),
                      //                   Text_Widget(
                      //                     text: '08/12/2024',
                      //                     fontSize: font14,
                      //                     fontweight: wt500,
                      //                   ),
                      //                 ],
                      //               ),
                      //             ),
                      //             SizedBox(
                      //               child: Column(
                      //                 crossAxisAlignment: CrossAxisAlignment.end,
                      //                 children: [
                      //                   Text_Widget(
                      //                     text: 'Approved',
                      //                     fontSize: font14,
                      //                     fontweight: wt500,
                      //                     color: greenB315,
                      //                   ),
                      //                   Text_Widget(
                      //                     text: '06:00 PM',
                      //                     fontSize: font14,
                      //                     fontweight: wt500,
                      //                     color: grey5454,
                      //                   ),
                      //                 ],
                      //               ),
                      //             ),
                      //           ],
                      //         ),
                      //         // unloaded
                      //
                      //
                      //         StockTransferContainer_Widget(
                      //           title: 'UnLoaded',
                      //           filledCount: 10,
                      //           emptyCount: 0,
                      //           items: [
                      //             // Unloaded PET Bottles
                      //             ...value.petBottlesUnloadingList.map((item) {
                      //               return {
                      //                 'label': item["productName"], // Product Name
                      //                 'count': (item["quantity"] ?? 0).toString(), // Quantity
                      //               };
                      //             }),
                      //
                      //             // Unloaded Accessories
                      //             ...value.accessoriesUnloadingList.map((item) {
                      //               return {
                      //                 'label': item["productName"], // Product Name
                      //                 'count': (item["quantity"] ?? 0).toString(), // Quantity
                      //               };
                      //             }),
                      //           ],
                      //           icon: CupertinoIcons.arrow_down_circle_fill,
                      //           color: grey5454, // Keeping your original color
                      //           backgroundColor: Color.fromRGBO(255, 208, 202, 0.5), // Keeping your original background color
                      //         ),
                      //
                      //       ],
                      //     ),
                      //   ),//
                    ],
                  ),
                ),
              ),
            ),


          ],
        ),
      ),
    );
  }
}
