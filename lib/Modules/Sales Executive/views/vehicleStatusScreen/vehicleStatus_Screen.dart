import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/views/vehicleStatusScreen/productionDistributionReport.dart';
import 'package:riviere/Modules/Sales%20Executive/views/vehicleStatusScreen/productionDistributionScreen.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Driver/Provider/Driver_provider.dart';
import '../../../SalesManager/Widgets/showBottomSheet/showBottomSheetSalesManager.dart';
import '../../../Store Operator/modals/class.dart';
import '../../Inventory_Screen.dart';
import '../../controller/salesExecutiveProvider.dart';

class VehicleStatusScreen extends StatelessWidget {
  VehicleStatusScreen({super.key});
  List<String> PetBottlesImages = [
    "assets/petBottles/petBottle.png",
    "assets/petBottles/petBottle.png",
    "assets/petBottles/petBottle.png",
    "assets/petBottles/petBottle.png",
  ];
  List<String> petbottlesName = [
    "220 ml x 1 Carton",
    "330 ml x 24 Pcs",
    "500 ml x 24 Pcs",
    "1.5 Ltr x 12 Pcs",
  ];
  List<double> scales = [
    3,
    2.6,
    2.3,
    1,
  ];
  List<double> petbottlesScale = [3.6, 3.4, 3.2, 3];
  List<String> petbottlesImg = [
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
  ];
  List<String> accessoriesName = [
    "Hot & Cool Dispenser",
    "Bottle Rak",
    "Mini Water Dispenser",
    "Manual Pump",
    "Tissue 1*5 150 double ply",
  ];
  List<String> accessoriesImg = [
    'assets/hot&Cool Dispenser.png',
    "assets/images/bottle rak.png",
    "assets/miniwaterdispenser.png",
    "assets/manual pump.png",
    "assets/Tissue.png"
  ];
  // CustomAlertDialogNewScreen alertDialog = CustomAlertDialogNewScreen();

  @override
  Widget build(BuildContext context) {
    // alertDialog.show(
    //   context: context,
    //   message: "This section will commence only after the successful completion of all tasks and functionalities related to the Operator module, ensuring that all required processes are fully implemented and operational",
    // );
    int phoneOrderCount = 11;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesExecutiveProvider>(builder: (context2, value, child) {
      return Scaffold(
        backgroundColor: whiteF7F7,
        body: FutureBuilder<Map<String, List<StockTransferClass>>>(
            future: value.getVehicleStatusExecutive(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              if (snapshot.hasError) {
                return Center(child: Text("Error: ${snapshot.error}"));
              }

              List<StockTransferClass> allTransfers = [];

              if (snapshot.hasData) {
                allTransfers = [
                  ...snapshot.data!['loadedOnly'] ?? [],
                  ...snapshot.data!['unloadedOnly'] ?? [],
                  ...snapshot.data!['loadedAndUnloaded'] ?? []
                ];
              }

              Map<String, dynamic> netInventory =
              value.calculateNetInventory(allTransfers);

              Map<String, int> petBottlesMap = netInventory['petBottles'];
              Map<String, int> accessoriesMap = netInventory['accessories'];

              List<MapEntry<String, int>> petBottlesList =
              petBottlesMap.entries.toList();
              List<MapEntry<String, int>> accessoriesList =
              accessoriesMap.entries.toList();

              return Consumer<SalesExecutiveProvider>(
                  builder: (context2, driver, child) {
                    return SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(14.55),
                        child: Column(
                          children: [
                            Container(
                              padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                              decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(8)),
                              child: Column(

                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Text_Widget(
                                        text: "Daily Closing Status : ",
                                        fontSize: 14,
                                        color: grey5454,
                                        fontweight: FontWeight.w400,
                                      ),
                                      Text_Widget(
                                        text: driver.dailyClosingStatus,
                                        fontSize: 14,
                                        color: orange9500,
                                        fontweight: FontWeight.w400,
                                      ),
                                      sizedBoxWT8,
                                    ],
                                  ),
                                  SizedBox(
                                    height: 13,
                                  ),


                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Consumer<SalesExecutiveProvider>(
                                builder: (context12,salesExPro,child) {
                                  final status = salesExPro.driverCurrentStatus;
                                  if (status == null) {
                                    return const Padding(
                                      padding: EdgeInsets.only(top:55),
                                      child: Center(
                                        child: SizedBox(
                                            width: 30,
                                            height: 30,
                                            child: CircularProgressIndicator(color: blue2C3F,)),
                                      ),
                                    ); // or a placeholder widget
                                  }
                                  return Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [

                                      const SizedBox(
                                        height: 13,
                                      ),

                                      Container(
                                        height: 108,
                                        width: double.infinity,
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 14, horizontal: 26),
                                        // margin: const EdgeInsets.symmetric(
                                        //   horizontal: 16,
                                        // ),
                                        decoration: BoxDecoration(
                                            color: blue4E9E,
                                            borderRadius: BorderRadius.circular(17),
                                            image: const DecorationImage(
                                              image:
                                              AssetImage('assets/bottleStatusBG_Img.png'),
                                              fit: BoxFit.cover,
                                            )),
                                        child: Column(
                                          children: [
                                            FittedBox(
                                              child: Text_Widget(
                                                text: '5 Gallon Bottles ',
                                                color: whiteFFFF,
                                                fontSize: font14,
                                                fontweight: wt600,
                                              ),
                                            ),
                                            sizedBoxHT10,
                                            SizedBox(
                                              height: 50,
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: Row(
                                                      children: [
                                                        const SizedBox(
                                                            height: 50,
                                                            child: Image(
                                                                image: AssetImage(
                                                                    'assets/bottleFilled_Img.png'))),
                                                        sizedBoxWT10,
                                                        Expanded(
                                                          child: Column(
                                                            mainAxisAlignment:
                                                            MainAxisAlignment.center,
                                                            crossAxisAlignment:
                                                            CrossAxisAlignment.start,
                                                            children: [
                                                              FittedBox(
                                                                child: Text_Widget(
                                                                  text: '${salesExPro.driverCurrentStatus!.filledFiveGallonStock}',
                                                                  fontSize: font14,
                                                                  fontweight: wt600,
                                                                  color: whiteFFFF,
                                                                ),
                                                              ),
                                                              FittedBox(
                                                                child: Text_Widget(
                                                                  text: "Filled",
                                                                  fontSize: font12,
                                                                  color: whiteFFFF,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Row(
                                                      children: [
                                                        const SizedBox(
                                                            height: 50,
                                                            child: Image(
                                                                image: AssetImage(
                                                                    'assets/bottleEmpty_Img.png'))),
                                                        sizedBoxWT10,
                                                        Expanded(
                                                          child: Column(
                                                            mainAxisAlignment:
                                                            MainAxisAlignment.center,
                                                            crossAxisAlignment:
                                                            CrossAxisAlignment.start,
                                                            children: [
                                                              FittedBox(
                                                                child: Text_Widget(
                                                                  text: '${salesExPro.driverCurrentStatus!.emptyFiveGallonStock}',
                                                                  fontSize: font14,
                                                                  fontweight: wt600,
                                                                  color: whiteFFFF,
                                                                ),
                                                              ),
                                                              FittedBox(
                                                                child: Text_Widget(
                                                                  text: 'Empty',
                                                                  fontSize: font12,
                                                                  color: whiteFFFF,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Row(
                                                      children: [
                                                        const SizedBox(
                                                            height: 50,
                                                            child: Image(
                                                                image: AssetImage(
                                                                    'assets/bottleDamage_Img.png'))),
                                                        sizedBoxWT10,
                                                        Expanded(
                                                          child: Column(
                                                            mainAxisAlignment:
                                                            MainAxisAlignment.center,
                                                            crossAxisAlignment:
                                                            CrossAxisAlignment.start,
                                                            children: [
                                                              FittedBox(
                                                                child: Text_Widget(
                                                                  text:
                                                                  '${salesExPro.totalDamagedCount}',
                                                                  fontSize: font14,
                                                                  fontweight: wt600,
                                                                  color: whiteFFFF,
                                                                ),
                                                              ),
                                                              FittedBox(
                                                                child: Text_Widget(
                                                                  text: 'Damaged',
                                                                  fontSize: font12,
                                                                  color: whiteFFFF,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),

                                      Text_Widget(
                                        text: 'Pet Bottles',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      ListView.builder(
                                        physics: const NeverScrollableScrollPhysics(),
                                        itemCount: salesExPro.driverCurrentStatus!.petBottles.length,
                                        shrinkWrap: true,
                                        itemBuilder: (BuildContext context, int index) {
                                          final petBottle = salesExPro.driverCurrentStatus!.petBottles[index];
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
                                                  height: 40,
                                                  width: 40,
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
                                                  child: Image.asset(PetBottlesImages[index],
                                                      scale: scales[index]),
                                                ),
                                                Text_Widget(
                                                  text: petBottle.name,
                                                  fontSize: font14,
                                                ),
                                                const Spacer(),
                                                Text_Widget(
                                                  text: '${petBottle.stock}',
                                                  fontSize: font16,
                                                  fontweight: wt600,
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                      Text_Widget(
                                        text: 'Accessories',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      SizedBox(
                                        height: 13,
                                      ),
                                      ListView.builder(
                                        physics: NeverScrollableScrollPhysics(),
                                        itemCount: salesExPro.driverCurrentStatus!.accessories.length,
                                        shrinkWrap: true,
                                        itemBuilder: (BuildContext context, int index) {
                                          final accessory = salesExPro.driverCurrentStatus!.accessories[index];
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
                                                  height:40,
                                                  width: 40,
                                                  margin: EdgeInsets.only(right: 10),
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
                                                    image:
                                                    AssetImage("assets/petBottles/petBottle.png",),
                                                  ),
                                                ),
                                                Text_Widget(
                                                  text: accessory.name,
                                                  fontSize: font14,
                                                ),
                                                const Spacer(),
                                                Text_Widget(
                                                  text: '${accessory.stock}',
                                                  fontSize: font16,
                                                  fontweight: wt600,
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                      const SizedBox(
                                        height: 20,
                                      ),
                                      Text_Widget(
                                        text: 'Others',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      SizedBox(
                                        height: 13,
                                      ),
                                      ListView.builder(
                                        physics: NeverScrollableScrollPhysics(),
                                        itemCount: salesExPro.driverCurrentStatus!.others.length,
                                        shrinkWrap: true,
                                        itemBuilder: (BuildContext context, int index) {
                                          final otherItem = salesExPro.driverCurrentStatus!.others[index];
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
                                                  height: 40,
                                                  width: 40,
                                                  margin: EdgeInsets.only(right: 10),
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
                                                    image:
                                                    AssetImage("assets/petBottles/petBottle.png",),
                                                  ),
                                                ),
                                                Text_Widget(
                                                  text: otherItem.name,
                                                  fontSize: font14,
                                                ),
                                                Spacer(),
                                                Text_Widget(
                                                  text: '${otherItem.stock}',
                                                  fontSize: font16,
                                                  fontweight: wt600,
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                      sizedBoxHT25,


                                    ],
                                  );
                                }
                            ),
                            sizedBoxHT10,

                            const SizedBox(
                              height: 20,
                            ),

                            // Image.asset("assets/gif/truck.gif"),
                            // // TruckAnimationWidget(),
                            // SizedBox(
                            //   height: 10,
                            // ),
                            // Text_Widget(
                            //   text: 'Pet Bottles',
                            //   fontSize: font14,
                            //   fontweight: wt600,
                            // ),
                            // ListView.builder(
                            //   physics: const NeverScrollableScrollPhysics(),
                            //   itemCount: petBottlesList.length,
                            //   shrinkWrap: true,
                            //   itemBuilder: (BuildContext context, int index) {
                            //     final petBottle = petBottlesList[index];
                            //     return Container(
                            //       padding: const EdgeInsets.symmetric(
                            //           vertical: 10, horizontal: 10),
                            //       margin: const EdgeInsets.symmetric(
                            //           horizontal: 3, vertical: 8),
                            //       width: width / 1.1,
                            //       decoration: BoxDecoration(
                            //         borderRadius: BorderRadius.circular(15),
                            //         color: whiteFFFF,
                            //       ),
                            //       child: Row(
                            //         children: [
                            //           Container(
                            //             height: 50,
                            //             width: 50,
                            //             margin: EdgeInsets.only(right: 10),
                            //             padding: EdgeInsets.all(3),
                            //             decoration: BoxDecoration(
                            //               borderRadius: BorderRadius.circular(10),
                            //               boxShadow: const [
                            //                 BoxShadow(
                            //                   color: grey0D0D,
                            //                   blurRadius: 1,
                            //                   spreadRadius: 1,
                            //                 ),
                            //               ],
                            //               color: whiteFFFF,
                            //             ),
                            //             child: Image.asset(PetBottlesImages[index],
                            //                 scale: scales[index]),
                            //           ),
                            //           Text_Widget(
                            //             text: petBottle.key,
                            //             fontSize: font14,
                            //           ),
                            //           const Spacer(),
                            //           Text_Widget(
                            //             text: '${petBottle.value.abs()}',
                            //             fontSize: font16,
                            //             fontweight: wt600,
                            //           ),
                            //         ],
                            //       ),
                            //     );
                            //   },
                            // ),
                            // Text_Widget(
                            //   text: 'Accessories',
                            //   fontSize: font14,
                            //   fontweight: wt600,
                            // ),
                            // SizedBox(
                            //   height: 13,
                            // ),
                            // ListView.builder(
                            //   physics: NeverScrollableScrollPhysics(),
                            //   itemCount: accessoriesList.length,
                            //   shrinkWrap: true,
                            //   itemBuilder: (BuildContext context, int index) {
                            //     final accessory = accessoriesList[index];
                            //     return Container(
                            //       padding: const EdgeInsets.symmetric(
                            //           vertical: 10, horizontal: 10),
                            //       margin: EdgeInsets.symmetric(
                            //           horizontal: 3, vertical: 8),
                            //       width: width / 1.1,
                            //       decoration: BoxDecoration(
                            //         borderRadius: BorderRadius.circular(15),
                            //         color: whiteFFFF,
                            //       ),
                            //       child: Row(
                            //         children: [
                            //           Container(
                            //             height: height / 19,
                            //             width: 50,
                            //             margin: EdgeInsets.only(right: 10),
                            //             padding: EdgeInsets.all(6),
                            //             decoration: BoxDecoration(
                            //               borderRadius: BorderRadius.circular(10),
                            //               boxShadow: const [
                            //                 BoxShadow(
                            //                   color: grey0D0D,
                            //                   blurRadius: 1,
                            //                   spreadRadius: 1,
                            //                 ),
                            //               ],
                            //               color: whiteFFFF,
                            //             ),
                            //             child: Image(
                            //               image:
                            //               AssetImage(PetBottlesImages[index]),
                            //             ),
                            //           ),
                            //           Text_Widget(
                            //             text: accessory.key,
                            //             fontSize: font14,
                            //           ),
                            //           const Spacer(),
                            //           Text_Widget(
                            //             text: '${accessory.value.abs()}',
                            //             fontSize: font16,
                            //             fontweight: wt600,
                            //           ),
                            //         ],
                            //       ),
                            //     );
                            //   },
                            // ),

                            SizedBox(
                              height: 13,
                            ),
                            // InkWell(
                            //   onTap: () {
                            //     Navigator.push(
                            //       context,
                            //       MaterialPageRoute(builder: (context) => InventoryScreen()),
                            //     );
                            //   },
                            //   child: Container(
                            //     padding: const EdgeInsets.only(left: 15),
                            //     decoration: BoxDecoration(
                            //       borderRadius: BorderRadius.circular(8),
                            //       color: blue8ED0,
                            //     ),
                            //     child: Row(
                            //       children: [
                            //         Image.asset(
                            //           'assets/icons/inventory_Icon.png',
                            //           scale: 2.5,
                            //         ),
                            //         sizedBoxWT10,
                            //         Text_Widget(
                            //           text: 'Inventory',
                            //           fontSize: font14,
                            //           fontweight: wt500,
                            //           color: whiteFFFF,
                            //         ),
                            //         const Spacer(),
                            //         IconButton(
                            //           onPressed: () {
                            //             callNext(InventoryScreen(), context);
                            //           },
                            //           icon: Icon(Icons.navigate_next_outlined,
                            //               color: whiteFFFF, size: 17),
                            //         ),
                            //       ],
                            //     ),
                            //   ),
                            // ),
                            // sizedBoxHT15,
                            // InkWell(
                            //   onTap: () {
                            //     Navigator.push(
                            //       context,
                            //       MaterialPageRoute(
                            //           builder: (context) => ProductDistributionScreen()),
                            //     );
                            //   },
                            //   child: Container(
                            //     padding: const EdgeInsets.only(left: 15),
                            //     decoration: BoxDecoration(
                            //         borderRadius: BorderRadius.circular(8),
                            //         color: blueF3FF,
                            //         border: Border.all(
                            //           color: blue3F9D,
                            //         )),
                            //     child: Row(
                            //       children: [
                            //         Image.asset(
                            //           'assets/icons/production_distribution.png',
                            //           scale: 4.5,
                            //           color: blue3F9D,
                            //         ),
                            //         sizedBoxWT10,
                            //         Text_Widget(
                            //           text: 'Product Distribution',
                            //           fontSize: font14,
                            //           fontweight: wt500,
                            //           color: blue3F9D,
                            //         ),
                            //         const Spacer(),
                            //         IconButton(
                            //           onPressed: () {
                            //             callNext(ProductDistributionScreen(), context);
                            //           },
                            //           icon: Icon(Icons.navigate_next_outlined,
                            //               color: blue3F9D, size: 17),
                            //         ),
                            //       ],
                            //     ),
                            //   ),
                            // ),
                            // sizedBoxHT15,
                            // InkWell(
                            //   onTap: () {
                            //     Navigator.push(
                            //       context,
                            //       MaterialPageRoute(
                            //           builder: (context) => ProductionDistributionReport()),
                            //     );
                            //   },
                            //   child: Container(
                            //     padding: const EdgeInsets.only(left: 15),
                            //     decoration: BoxDecoration(
                            //         borderRadius: BorderRadius.circular(8),
                            //         color: blueF3FF,
                            //         border: Border.all(
                            //           color: blue3F9D,
                            //         )),
                            //     child: Row(
                            //       children: [
                            //         Image.asset(
                            //           'assets/icons/production_distribution_report.png',
                            //           scale: 4.5,
                            //           color: blue3F9D,
                            //         ),
                            //         sizedBoxWT10,
                            //         Text_Widget(
                            //           text: 'Product Distribution Report',
                            //           fontSize: font14,
                            //           fontweight: wt500,
                            //           color: blue3F9D,
                            //         ),
                            //         const Spacer(),
                            //         IconButton(
                            //           onPressed: () {
                            //             callNext(ProductionDistributionReport(), context);
                            //           },
                            //           icon: Icon(Icons.navigate_next_outlined,
                            //               color: blue3F9D, size: 17),
                            //         ),
                            //       ],
                            //     ),
                            //   ),
                            // ),



                          ],
                        ),
                      ),
                    );
                  });
            }),
      );
    });
  }
}
