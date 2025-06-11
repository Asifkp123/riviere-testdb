import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/AlertBoxes/AlertBox_ClosingCompleted.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Operator/Widgets/dailyClosingTable.dart';
import '../../../Store Operator/Widgets/dailyFinalClosingScreen.dart';
import '../../../Store Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import '../../../Store Operator/views/routeHomeScreen/Widget/LoadedAndUnLoadedList_Approved.dart';
import '../../Controllers/store_manager_web_controller.dart';
import '../homeScreen/home_screen.dart';
import 'bottleTrackerStoreManager.dart';


class DailyClosingPageStoreManagerWeb extends StatelessWidget {
  final bool executive;
  const DailyClosingPageStoreManagerWeb({super.key,this.executive = false});

  @override
  Widget build(BuildContext context) {
    final storeProvider = Provider.of<StoreManagerWebProvider>(context);

    final List<Map<String, dynamic>> accessoriesData = [
      {
        "image": 'assets/hot&Cool Dispenser.png',
      },
      {"image": 'assets/bottleRak.png', },
      {
        "image": 'assets/icons/miniwaterdispenser.png',

      },
      {"image": 'assets/manual pump.png', "text": 'Manual Pump', "count": '15'},
      {
        "image": 'assets/Tissue.png',

      },
    ];

    final List<String> gallonBottleImg = [
      'assets/bottleFilled_Img.png',
      'assets/bottleEmpty_Img.png'
    ];
    final List<String> petBottleImg = [
      "assets/petBottles/220ml.png",
      "assets/petBottles/b330ml.png",
      "assets/petBottles/b500ml.png",
      'assets/petBottles/petBottle.png'
    ];

    final selectedRoute = storeProvider.selectedRoutee;
    final transferType = selectedRoute?.transferType?.toUpperCase() ?? '';
    final transferStatus = selectedRoute?.dailyClosingStatus ?? "";
    bool isLoaded = false;
    bool isUnloaded = false;
    bool isBoth = false;

    if (transferType == 'LOADED') {
      isLoaded = true;
    } else if (transferType == 'UNLOADED') {
      isUnloaded = true;
    } else if (transferType == 'BOTH' || (transferType != 'LOADED' && transferType != 'UNLOADED' && selectedRoute != null)) {
      isBoth = true;
    }


    print("Transfer Type: $transferType");
    print("isLoaded: $isLoaded, isUnloaded: $isUnloaded, isBoth: $isBoth");



    bool isDetailsView = true; // Set this to true on your details/closing page
    bool showBothTypes = isDetailsView && storeProvider.originalLoadedData != null &&
        storeProvider.originalUnloadedData != null;



    // Create a list for 5 gallon bottles (filled and empty)
    final List<Map<String, dynamic>> fiveGallonBottles = [
      {
        'productName': 'Filled 5 Gallon Bottle',
        'quantity': selectedRoute?.fiveGallonBottle ?? 0,
        'transferType': transferType,
        'imageIndex': 0,
      },
      {
        'productName': 'Empty 5 Gallon Bottle',
        'quantity': selectedRoute?.emptyFiveGallonBottle ?? 0,
        'transferType': transferType,
        'imageIndex': 1,
      },
    ];


    List<Map<String, dynamic>> allProducts = [];
    if (selectedRoute?.otherProducts != null &&
        selectedRoute!.otherProducts!.containsKey('items') &&
        selectedRoute.otherProducts!['items'] is List) {
      allProducts = List<Map<String, dynamic>>.from(
          selectedRoute.otherProducts!['items']);
    }

    // Filter products by category
    List<Map<String, dynamic>> petBottlesList = allProducts
        .where((item) => item['productCategory'] == 'Pet Bottles')
        .toList();

    List<Map<String, dynamic>> accessoriesList = allProducts
        .where((item) => item['productCategory'] == 'Accessories')
        .toList();






    final provider = Provider.of<DashboardScreenProviderForStoreManager>(context);
    final value = Provider.of<StoreManagerWebProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: SingleChildScrollView(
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
              BottleTrackerTableStoreManager(),
          //             Expanded(
          //               child: Container(
          //                 padding: EdgeInsets.symmetric(horizontal: 12),
          //                 width: width,
          //                 decoration: BoxDecoration(
          //                   color: Colors.transparent,
          //                   border: Border.all(
          //                     color: Colors.grey.withOpacity(0.55),
          //                     width: 0.34,
          //                   ),
          //                   borderRadius: BorderRadius.circular(8),
          //                 ),
          //                 child: SingleChildScrollView(
          //                   child: Column(
          //                     mainAxisSize: MainAxisSize.min,
          //                     children: [    Padding(
          //                       padding: const EdgeInsets.symmetric(vertical: 12),
          //                       child: Container(
          //                         width: width,
          //                         height: 50,
          //                         decoration: BoxDecoration(
          //                             color: Colors.grey.withOpacity(0.12),
          //                             borderRadius: BorderRadius.circular(8)
          //                         ),
          //                         child: Padding(
          //                           padding: const EdgeInsets.only(left: 10,top: 15),
          //                           child: Text(
          //                             executive
          //                                 ? 'Executive - ${value.selectedExecutiveName?.executiveName ?? "No Executive Selected"}'
          //                                 : 'Route - ${selectedRoute?.routeNumber ?? "No Route Selected"}',
          //                             style: TextStyle(
          //                               fontSize: 15,
          //                               fontWeight: FontWeight.w800,
          //                               fontFamily: "Poppins",
          //                               color: Colors.black,
          //                             ),
          //                           ),
          //                         ),
          //                       ),
          //                     ),
          //                       Align(
          //                         alignment: Alignment.topLeft,
          //                         child: Text_Widget(
          //                           text: 'Transfer Log',
          //                           fontSize: font17,
          //                           fontweight: wt500,
          //                         ),
          //                       ),
          //                       sizedBoxHT10,
          //                       Row(
          //                         children: [
          //                           Icon(
          //                             CupertinoIcons.arrow_up_circle_fill,
          //                             color: greenA140,
          //                             size: 20,
          //                           ),
          //                           sizedBoxWT5,
          //                           Text_Widget(
          //                             text: 'Loaded',
          //                             fontSize: font11,
          //                             color: grey5454,
          //                             fontweight: wt400,
          //                           ),
          //                           sizedBoxWT10,
          //                           Icon(
          //                             CupertinoIcons.arrow_down_circle_fill,
          //                             size: 20,
          //                             color: grey5D5D,
          //                           ),
          //                           sizedBoxWT5,
          //                           Text_Widget(
          //                             text: 'UnLoaded',
          //                             color: grey5454,
          //                             fontSize: font11,
          //                             fontweight: wt400,
          //                           ),
          //                         ],
          //                       ),
          //                       sizedBoxHT5,
          //                       // Five Gallon Bottles Section
          //                       Align(
          //                         alignment: Alignment.topLeft,
          //                         child: Padding(
          //                           padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4),
          //                           child: Text_Widget(
          //                             text: '5 Gallon Bottles',
          //                             fontSize: font14,
          //                             fontweight: wt600,
          //                           ),
          //                         ),
          //                       ),
          //                       sizedBoxHT5,
          //                       // Five Gallon Products List
          //                       ListView.builder(
          //                         shrinkWrap: true,
          //                         physics: NeverScrollableScrollPhysics(),
          //                         itemCount: fiveGallonBottles.length,
          //                         itemBuilder: (context, index) {
          //                           final item = fiveGallonBottles[index];
          //                           final bool isFilledBottle = index == 0;
          //
          //                           return ProductCard(
          //                             productName: item['productName'],
          //                             productImage: gallonBottleImg[item['imageIndex']],
          //
          //                             loadedCount: showBothTypes
          //                                 ? (isFilledBottle
          //                                 ? storeProvider.originalLoadedData?.fiveGallonBottle?.abs() ?? 0
          //                                 : storeProvider.originalLoadedData?.emptyFiveGallonBottle?.abs() ?? 0)
          //                                 : (isLoaded ? item['quantity'].abs() : 0),
          //
          //                             unloadedCount: showBothTypes
          //                                 ? (isFilledBottle
          //                                 ? storeProvider.originalUnloadedData?.fiveGallonBottle?.abs() ?? 0
          //                                 : storeProvider.originalUnloadedData?.emptyFiveGallonBottle?.abs() ?? 0)
          //                                 : (isUnloaded ? item['quantity'].abs() : 0),
          //                           );
          //                         },
          //                       ),
          //                       petBottlesList.isEmpty?SizedBox():
          //                       Align(
          //                         alignment: Alignment.topLeft,
          //                         child: Padding(
          //                           padding: const EdgeInsets.symmetric(vertical: 8.0),
          //                           child: Text_Widget(
          //                             text: 'Pet Bottles',
          //                             fontSize: font14,
          //                             fontweight: wt600,
          //                           ),
          //                         ),
          //                       ),
          //                       ListView.builder(
          //                         shrinkWrap: true,
          //                         physics: NeverScrollableScrollPhysics(),
          //                         itemCount: petBottlesList.length,
          //                         itemBuilder: (context, index) {
          //                           final item = petBottlesList[index];
          //
          //                           return ProductCard(
          //                             productName: item['productName'] ?? 'Unknown Product',
          //                             productImage:  "assets/petBottles/220ml.png",
          //                             loadedCount: showBothTypes
          //                                 ? storeProvider.getQuantityForProduct(storeProvider.originalLoadedData, item['productName'])
          //                                 : (isLoaded ? item['quantity'] ?? 0 : 0),
          //
          //                             unloadedCount: showBothTypes
          //                                 ? storeProvider.getQuantityForProduct(storeProvider.originalUnloadedData, item['productName'])
          //                                 : (isUnloaded ? item['quantity'] ?? 0 : 0),
          //                           );
          //                         },
          //                       ),
          //                       //
          //                       accessoriesList.isEmpty?
          //                           SizedBox():
          //                       Align(
          //                         alignment: Alignment.topLeft,
          //                         child: Padding(
          //                           padding: const EdgeInsets.symmetric(vertical: 8.0),
          //                           child: Text_Widget(
          //                             text: 'Accessories',
          //                             fontSize: font14,
          //                             fontweight: wt600,
          //                           ),
          //                         ),
          //                       ),
          //
          //                       ListView.builder(
          //                         shrinkWrap: true,
          //                         physics: NeverScrollableScrollPhysics(),
          //                         itemCount: accessoriesList.length,
          //                         itemBuilder: (context, index) {
          //                           final item = accessoriesList[index];
          //                           return ProductCard(
          //                             productName: item['productName'] ?? 'Unknown Product',
          //                             productImage: 'assets/icons/miniwaterdispenser.png',
          //                             loadedCount: showBothTypes
          //                                 ? storeProvider.getQuantityForProduct(storeProvider.originalLoadedData, item['productName'])
          //                                 : (isLoaded ? item['quantity'] ?? 0 : 0),
          //
          //                             unloadedCount: showBothTypes
          //                                 ? storeProvider.getQuantityForProduct(storeProvider.originalUnloadedData, item['productName'])
          //                                 : (isUnloaded ? item['quantity'] ?? 0 : 0),
          //                           );
          //                         },
          //                       ),
          //                       //
          //                       //
          // //                   if (isLoaded || isBoth) ...[
          // //                         sizedBoxHT15,
          // //                       Container(
          // //                         padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          // //                         //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          // //                         decoration: BoxDecoration(
          // //                           color: whiteFFFF,
          // //                           borderRadius: BorderRadius.circular(16),
          // //                           boxShadow: [
          // //                             BoxShadow(
          // //                               color: grey.withOpacity(0.2),
          // //                               spreadRadius: 1,
          // //                               blurRadius: 4,
          // //                               offset: const Offset(0, 1),
          // //                             ),
          // //                           ],
          // //                         ),
          // //                         child: Column(
          // //                           children: [
          // //                             Row(
          // //                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
          // //                               children: [
          // //                                 SizedBox(
          // //                                   child: Column(
          // //                                     crossAxisAlignment: CrossAxisAlignment.start,
          // //                                     children: [
          // //                                       Text_Widget(
          // //                                         text: "Route - ${selectedRoute?.routeNumber}",
          // //                                         fontSize: font16,
          // //                                         fontweight: wt500,
          // //                                       ),
          // //                                       Text_Widget(
          // //                                         text: '08/12/2024',
          // //                                         fontSize: font14,
          // //                                         fontweight: wt500,
          // //                                       ),
          // //                                     ],
          // //                                   ),
          // //                                 ),
          // //                                 SizedBox(
          // //                                   child: Column(
          // //                                     crossAxisAlignment: CrossAxisAlignment.end,
          // //                                     children: [
          // //                                       Text_Widget(
          // //                                         text: 'Approved',
          // //                                         fontSize: font14,
          // //                                         fontweight: wt500,
          // //                                         color: greenB315,
          // //                                       ),
          // //                                       Text_Widget(
          // //                                         text: '09:00 AM',
          // //                                         fontSize: font14,
          // //                                         fontweight: wt500,
          // //                                         color: grey5454,
          // //                                       ),
          // //                                     ],
          // //                                   ),
          // //                                 ),
          // //                               ],
          // //                             ),
          // //                             // loaded
          // //
          // //                               StockTransferContainer_Widget(
          // //                                 title: 'Loaded',
          // //                                 filledCount:storeProvider.originalLoadedData?.fiveGallonBottle ?? 0,
          // //                                 emptyCount:storeProvider.originalLoadedData?.emptyFiveGallonBottle ?? 0,
          // //                                 items: [
          // //                                   // Loaded PET Bottles
          // //                                   ...petBottlesList.map((item) {
          // //                                     return {
          // //                                       'label': item["productName"], // Product Name
          // //                                       'count': (item["quantity"] ?? 0).toString(), // Quantity
          // //                                     };
          // //                                   }),
          // //
          // //                                   // Loaded Accessories
          // //                                   ...accessoriesList.map((item) {
          // //                                     return {
          // //                                       'label': item["productName"], // Product Name
          // //                                       'count': (item["quantity"] ?? 0).toString(), // Quantity
          // //                                     };
          // //                                   }),
          // //                                 ],
          // //                                 icon: CupertinoIcons.arrow_up_circle_fill,
          // //                                 color: greenA140, // Keeping your original color
          // //                                 backgroundColor: Color.fromRGBO(186, 255, 186, 0.5),
          // //                               ),
          // //                           ],
          // //                         ),
          // //                       ),
          // //                       ],
          // //
          // //                       // // Second List Loaded And UnLoaded
          // //                 if (isBoth) ...[
          // //                       sizedBoxHT10,
          // //                         ListView.builder(
          // //                           shrinkWrap: true,
          // //                           itemCount: 1,
          // //                           physics: ScrollPhysics(),
          // //                           itemBuilder: (context, index) {
          // //                             return Container(
          // //                               padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          // //                               decoration: BoxDecoration(
          // //                                 color: whiteFFFF,
          // //                                 borderRadius: BorderRadius.circular(16),
          // //                                 boxShadow: [
          // //                                   BoxShadow(
          // //                                     color: grey.withOpacity(0.2),
          // //                                     spreadRadius: 1,
          // //                                     blurRadius: 4,
          // //                                     offset: const Offset(0, 1),
          // //                                   ),
          // //                                 ],
          // //                               ),
          // //                               margin: const EdgeInsets.only(bottom: 8), // Add spacing if needed
          // //                               child: Column(
          // //                                 children: [
          // //                                   // Header Section (Route & Date)
          // //                                   Row(
          // //                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          // //                                     children: [
          // //                                       SizedBox(
          // //                                         child: Column(
          // //                                           crossAxisAlignment: CrossAxisAlignment.start,
          // //                                           children: [
          // //                                             Text_Widget(
          // //                                               text: "Route 106",
          // //                                               fontSize: font16,
          // //                                               fontweight: wt500,
          // //                                             ),
          // //                                             Text_Widget(
          // //                                               text: '08/12/2024',
          // //                                               fontSize: font14,
          // //                                               fontweight: wt500,
          // //                                             ),
          // //                                           ],
          // //                                         ),
          // //                                       ),
          // //                                       SizedBox(
          // //                                         child: Column(
          // //                                           crossAxisAlignment: CrossAxisAlignment.end,
          // //                                           children: [
          // //                                             Text_Widget(
          // //                                               text: 'Approved',
          // //                                               fontSize: font14,
          // //                                               fontweight: wt500,
          // //                                               color: greenB315,
          // //                                             ),
          // //                                             Text_Widget(
          // //                                               text: '11:30 AM',
          // //                                               fontSize: font14,
          // //                                               fontweight: wt500,
          // //                                               color: grey5454,
          // //                                             ),
          // //                                           ],
          // //                                         ),
          // //                                       ),
          // //                                     ],
          // //                                   ),
          // //
          // //                                     StockTransferContainer_WidgetClose(
          // //                                       title: 'UnLoaded',
          // //                                       filledCount: 10,
          // //                                       emptyCount: 0,
          // //                                       items: [
          // //                                         // Unloaded PET Bottles
          // //                                         ...petBottlesList.map((item) {
          // //                                           return {
          // //                                             'label': item["productName"],
          // //                                             'count': (item["quantity"] ?? 0).toString(),
          // //                                           };
          // //                                         }),
          // //                                         // Loaded Accessories
          // //                                         ...accessoriesList.map((item) {
          // //                                           return {
          // //                                             'label': item["productName"],
          // //                                             'count': (item["quantity"] ?? 0).toString(),
          // //                                           };
          // //                                         }),
          // //                                       ],
          // //                                       icon: CupertinoIcons.arrow_down_circle_fill,
          // //                                       color: grey5454,
          // //                                       backgroundColor: const Color.fromRGBO(255, 208, 202, 0.5),
          // //                                       items2: [],
          // //                                     ),
          // //
          // //                                   StockTransferContainer_WidgetClose(
          // //                                     title: 'Loaded',
          // //                                     filledCount: 10,
          // //                                     emptyCount: 0,
          // //                                     items: [
          // //                                       // Loaded PET Bottles
          // //                                       ...petBottlesList.map((item) {
          // //                                         return {
          // //                                           'label': item["productName"],
          // //                                           'count': (item["quantity"] ?? 0).toString(),
          // //                                         };
          // //                                       }),
          // //                                       // Loaded Accessories
          // //                                       ...accessoriesList.map((item) {
          // //                                         return {
          // //                                           'label': item["productName"],
          // //                                           'count': (item["quantity"] ?? 0).toString(),
          // //                                         };
          // //                                       }),
          // //                                     ],
          // //                                     icon: CupertinoIcons.arrow_up_circle_fill,
          // //                                     color: greenA140,
          // //                                     backgroundColor: const Color.fromRGBO(186, 255, 186, 0.5),
          // //                                     items2: [],
          // //                                   ),
          // //                                 ],
          // //                               ),
          // //                             );
          // //                           },
          // //                         ),
          // //                       ],
          // //
          // //
          // //
          // //         if (isUnloaded || isBoth) ...[
          // //                       // Last UnLoaded Container
          // //                       sizedBoxHT10,
          // //                         Container(
          // //                           padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          // //                           //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          // //                           decoration: BoxDecoration(
          // //                             color: whiteFFFF,
          // //                             borderRadius: BorderRadius.circular(16),
          // //                             boxShadow: [
          // //                               BoxShadow(
          // //                                 color: grey.withOpacity(0.2),
          // //                                 spreadRadius: 1,
          // //                                 blurRadius: 4,
          // //                                 offset: const Offset(0, 1),
          // //                               ),
          // //                             ],
          // //                           ),
          // //                           child: Column(
          // //                             children: [
          // //                               Row(
          // //                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
          // //                                 children: [
          // //                                   SizedBox(
          // //                                     child: Column(
          // //                                       crossAxisAlignment: CrossAxisAlignment.start,
          // //                                       children: [
          // //                                         Text_Widget(
          // //                                           text: "Route - ${selectedRoute?.routeNumber}",
          // //                                           fontSize: font16,
          // //                                           fontweight: wt500,
          // //                                         ),
          // //                                         Text_Widget(
          // //                                           text: '08/12/2024',
          // //                                           fontSize: font14,
          // //                                           fontweight: wt500,
          // //                                         ),
          // //                                       ],
          // //                                     ),
          // //                                   ),
          // //                                   SizedBox(
          // //                                     child: Column(
          // //                                       crossAxisAlignment: CrossAxisAlignment.end,
          // //                                       children: [
          // //                                         Text_Widget(
          // //                                           text: 'Approved',
          // //                                           fontSize: font14,
          // //                                           fontweight: wt500,
          // //                                           color: greenB315,
          // //                                         ),
          // //                                         Text_Widget(
          // //                                           text: '06:00 PM',
          // //                                           fontSize: font14,
          // //                                           fontweight: wt500,
          // //                                           color: grey5454,
          // //                                         ),
          // //                                       ],
          // //                                     ),
          // //                                   ),
          // //                                 ],
          // //                               ),
          // //                               // unloaded
          // //
          // //
          // //                               StockTransferContainer_Widget(
          // //                                 title: 'UnLoaded',
          // //                                 filledCount:storeProvider.originalLoadedData?.fiveGallonBottle ?? 0,
          // //                                 emptyCount:storeProvider.originalLoadedData?.emptyFiveGallonBottle ?? 0,
          // //                                 items: [
          // //                                   // Loaded PET Bottles
          // //                                   ...petBottlesList.map((item) {
          // //                                     return {
          // //                                       'label': item["productName"], // Product Name
          // //                                       'count': (item["quantity"] ?? 0).toString(), // Quantity
          // //                                     };
          // //                                   }),
          // //
          // //                                   // Loaded Accessories
          // //                                   ...accessoriesList.map((item) {
          // //                                     return {
          // //                                       'label': item["productName"], // Product Name
          // //                                       'count': (item["quantity"] ?? 0).toString(), // Quantity
          // //                                     };
          // //                                   }),
          // //                                 ],
          // //                                 icon: CupertinoIcons.arrow_down_circle_fill,
          // //                                 color: grey5454, // Keeping your original color
          // //                                 backgroundColor: Color.fromRGBO(255, 208, 202, 0.5), // Keeping your original background color
          // //                               ),
          // //
          // //                             ],
          // //                           ),
          // //                         ),//
          // //                     ],
          // // ],
          // ]
          //                   ),
          //                 ),
          //               ),
          //             ),
          
          
            ],
          ),
        ),
      ),

        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 23),
          child: transferStatus == "Closed"?
              SizedBox():
          Consumer<DbProviderForStoreOperator>(
            builder: (context3,opera,child) {
              return PrimaryButton_Widget(
                  text: "Approve",
                  onPressed: () => showDialog(
                    context: context,
                    builder: (context) =>
                        AlertBox_ProcessCompletedForStoreOperator(
                          onCancel: () {
                            provider.backToPreviusDailyClosing();
                          },
                          onConfirm: ()async {
                            executive == true?
                            storeProvider.closedExecutiveStockTranfer(selectedRoute!.transferId):
                            storeProvider.closedStockTranfer(selectedRoute!.transferId);
                               provider.selectedIndex == 0
                              ? {
                                  back(context),
                                  provider.backToPreviusDailyClosing(),
                                  provider.backToTransferStatusScreenForRoute(),
                                  provider
                                      .backToPreviousrouteBottleStoreWebScreen(),
                                  provider.backToPreviousScreen(),
                                }
                              : {
                                  back(context),
                                  provider.backToPreviusDailyClosing(),
                                  provider.backToTransferStatusScreen(),
                                  provider.backToPreviousScreen(),
                                };
                            opera.getStockTransferForExecutive("");
                            opera.getStockTransferForRoute("");
                          },
                        ),
                  ));
            }
          )
        )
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
          Align(
            alignment: Alignment.topLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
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
                    width: 50,
                    margin: const EdgeInsets.only(
                        right: 10),
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      borderRadius:
                      BorderRadius.circular(10),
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
                      productImage,
                      fit: BoxFit.contain,
                    )),
                Text_Widget(
                  text: productName,
                  fontSize: font14,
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