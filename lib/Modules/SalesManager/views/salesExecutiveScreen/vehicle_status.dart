// import 'package:flutter/material.dart';
// import 'package:riviere/Constants/my_functions.dart';
//
// import '../../../../Constants/SizedBox.dart';
// import '../../../../Constants/fontSize.dart';
// import '../../../../Constants/fontWeights.dart';
// import '../../../../Constants/myColors.dart';
// import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
// import '../../../../Widgets/containerWidgets/bottleStatus_Widgets.dart';
// import '../../../../Widgets/textWidget/texts_Widget.dart';
// import 'inventory_screen.dart';
//
// class VehicleStatus extends StatelessWidget {
//   VehicleStatus({super.key});
//   List<String> petbottlesName = [
//     '220 ml x 1 Carton',
//     '330 ml x 24 Pcs',
//     '500 ml x 24 Pcs',
//     '1.5 Ltr x 12 Pcs',
//   ];
//   List<double> petbottlesScale = [4.8, 4.6, 4.4, 4];
//   List<String> petbottlesImg = [
//     'assets/petBottles/220ml.png',
//     'assets/petBottles/220ml.png',
//     'assets/petBottles/220ml.png',
//     'assets/petBottles/220ml.png',
//   ];
//   List<String> accessoriesName = [
//     'Hot&Cool Dispenser',
//     'Mini Water Dispenser',
//     'Manual Pump',
//     'Tissue 1x5 150 Doubly ply',
//     'Bottle Rak',
//   ];
//   List<String> accessoriesImg = [
//     'assets/hot&Cool Dispenser.png',
//     'assets/dispenser_Img.png',
//     'assets/manual pump.png',
//     'assets/Tissue.png',
//     'assets/bottleRak.png'
//   ];
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: whiteF7F7,
//       appBar: Appbar_Widget(
//         title: "Vehicle Status",
//         fontSize: 16,
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 15.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Container(
//                 padding:  EdgeInsets.all(13),
//                 margin:  EdgeInsets.symmetric(horizontal: 2, vertical: 12),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(4),
//                   color: whiteFFFF,
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   // crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Text_Widget(
//                       text: 'Daily Closing Status : ',
//                       fontSize: font14,
//                     ),
//                     Text_Widget(
//                       text: 'Pending',
//                       color: orange9500,
//                       fontSize: font14,
//                       fontweight: wt600,
//                     ),
//                   ],
//                 ),
//               ),
//               Bottlestatus_Widget(
//                   title: '5 Gallon Bottles - 50',
//                   filledCount: '30',
//                   emptyCount: '20',
//                   damagedCount: '0'
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 10),
//                 child: Text_Widget(
//                   text: 'Pet Bottles',
//                   fontSize: font14,
//                   fontweight: wt600,
//                 ),
//               ),
//               ListView.builder(
//                   physics: NeverScrollableScrollPhysics(),
//                   itemCount: 4,
//                   shrinkWrap: true,
//                   itemBuilder: (BuildContext context, int index) {
//                     return Container(
//                         padding: const EdgeInsets.symmetric(
//                             vertical: 10, horizontal: 10),
//                         margin: const EdgeInsets.symmetric(vertical: 5),
//                         width: width / 1.1,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(15),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           children: [
//                             Container(
//                                 height: height / 19,
//                                 width: width / 8,
//                                 margin: const EdgeInsets.only(right: 10),
//                                 padding: const EdgeInsets.all(6),
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(10),
//                                   boxShadow: const [
//                                     BoxShadow(
//                                       color: grey0D0D,
//                                       blurRadius: 1,
//                                       spreadRadius: 1,
//                                     ),
//                                   ],
//                                   color: whiteFFFF,
//                                 ),
//                                 child: Image.asset(
//                                   petbottlesImg[index],
//                                   scale: petbottlesScale[index],
//                                 )),
//                             Text_Widget(
//                               text: petbottlesName[index],
//                               fontSize: font14,
//                             ),
//                             const Spacer(),
//                             Text_Widget(
//                               text: '20',
//                               fontSize: font16,
//                               fontweight: wt600,
//                             )
//                           ],
//                         )
//                     );
//                   }
//                   ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 10),
//                 child: Text_Widget(
//                   text: 'Accessories',
//                   fontSize: font14,
//                   fontweight: wt600,
//                 ),
//               ),
//               ListView.builder(
//                   physics: NeverScrollableScrollPhysics(),
//                   itemCount: accessoriesName.length,
//                   shrinkWrap: true,
//                   itemBuilder: (BuildContext context, int index) {
//                     return Container(
//                         padding: const EdgeInsets.symmetric(
//                             vertical: 10, horizontal: 10),
//                         margin: const EdgeInsets.symmetric(vertical: 5),
//                         width: width / 1.1,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(15),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           children: [
//                             Container(
//                                 height: height / 19,
//                                 width: width / 8,
//                                 margin: const EdgeInsets.only(right: 10),
//                                 padding: const EdgeInsets.all(6),
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(10),
//                                   boxShadow: const [
//                                     BoxShadow(
//                                       color: grey0D0D,
//                                       blurRadius: 1,
//                                       spreadRadius: 1,
//                                     ),
//                                   ],
//                                   color: whiteFFFF,
//                                 ),
//                                 child: Image.asset(accessoriesImg[index])),
//                             Text_Widget(
//                               text: accessoriesName[index],
//                               fontSize: font14,
//                             ),
//                             const Spacer(),
//                             Text_Widget(
//                               text: '2',
//                               fontSize: font16,
//                               fontweight: wt600,
//                             )
//                           ],
//                         ));
//                   }),
//               SizedBox(
//                 height: 10,
//               ),
//               InkWell(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                         builder: (context) => InventoryScreenexecutive()),
//                   );
//                 },
//                 child: Container(
//                   padding: const EdgeInsets.only(left: 15),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(8),
//                     color: blue8ED0,
//                   ),
//                   child: Row(
//                     children: [
//                       Image.asset(
//                         'assets/icons/inventory_Icon.png',
//                         scale: 2.5,
//                       ),
//                       sizedBoxWT10,
//                       Text_Widget(
//                         text: 'Inventory',
//                         fontSize: font14,
//                         fontweight: wt500,
//                         color: whiteFFFF,
//                       ),
//                       const Spacer(),
//                       IconButton(
//                         onPressed: () {
//                           callNext(InventoryScreenexecutive(), context);
//                         },
//                         icon: Icon(Icons.navigate_next_outlined,
//                             color: whiteFFFF, size: 17),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               sizedBoxHT20,
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Driver/views/specialOrderRequest.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/widgets/customAlertDialog2.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import 'package:riviere/Widgets/AccessoriesWidget.dart';
import 'package:riviere/Widgets/petBottlesWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../Salesman/controllers/salesManProvider.dart';
import '../../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../Store Operator/Provider/DbProviderForStoreOperator.dart';
import '../../../Store Operator/modals/class.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';

class VehicleStatus extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String userRoute;
  String regionId;
  final bool isExecutive;
  VehicleStatus({
    super.key,required this.addedById,
    required this.addedByName,required this.
    addedByPhone,required this.userRoute,required this.regionId, required this.isExecutive,});

  final List<Map<String, dynamic>> items = const [
    {'label': 'Five Gallon Bottle', 'count': '2'},
    {'label': 'Mini Water Dispenser', 'count': '3'},
    {'label': '500 ML Bottle', 'count': '5'},
  ];

  List<String> PetBottlesImages = [
    "assets/petBottles/petBottle.png",
    "assets/petBottles/petBottle.png",
    "assets/petBottles/petBottle.png",
    "assets/petBottles/petBottle.png",
  ];
  List PetNames = [
    "220 ml x 1 Carton",
    "330 ml x 24 Pcs",
    "500 ml x 24 Pcs",
    "1.5 Ltr x 12 Pcs",
  ];
  List count = [
    "4",
    "3",
    '20',
    "10",
  ];
  List<double> scales = [
    3,
    2.6,
    2.3,
    1,
  ];
  List<String> accessories = [
    "assets/hot&Cool Dispenser.png",
    "assets/miniwaterdispenser.png",
    "assets/manual pump.png",
    "assets/Tissue.png",
    "assets/bottleRak.png",
  ];
  List assecName = [
    "Hot&Cool Dispenser",
    "Mini Water Dispenser",
    "Manual Pump",
    "Tissue 1x5 150 Doubly ply",
    "Bottle Rak",
  ];
  List countAcce = ["4", "3", '20', "10", "10"];

  @override
  Widget build(BuildContext context) {
    int phoneOrderCount = 11;
    bool showPhoneOrderCount = phoneOrderCount == 0 ? false : true;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesManagerMainProvider>(builder: (context2, value, child) {
      return Scaffold(
        backgroundColor: whiteF4F4,
        appBar: Appbar_Widget(
          title: "Vehicle Status",
          fontSize: 16,
          fontWeight: wt600,
        ),
        body:
        FutureBuilder<Map<String, List<StockTransferClass>>>(
            future:  isExecutive ? value.getStoreOperatorAddedStockTransfer(addedById):
            value.getStoreOperatorAddedStockTransferForSalesMen(userRoute),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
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

              return Consumer<SalesManagerMainProvider>(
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
                                       Text_Widget(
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

                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            sizedBoxHT10,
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
                                              SizedBox(
                                                  height: 50,
                                                  child: const Image(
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
                                                        text:
                                                        '${netInventory["filledBottles"].abs()}',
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
                                              SizedBox(
                                                  height: 50,
                                                  child: const Image(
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
                                                        text:
                                                        '${netInventory["emptyBottles"].abs()}',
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
                                              SizedBox(
                                                  height: 50,
                                                  child: const Image(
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
                                                        '${value.totalDamagedCount}',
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
                            // Image.asset("assets/gif/truck.gif"),
                            // // TruckAnimationWidget(),
                            // SizedBox(
                            //   height: 10,
                            // ),
                            petBottlesList.isEmpty?
                                SizedBox():
                            Text_Widget(
                              text: 'Pet Bottles',
                              fontSize: font14,
                              fontweight: wt600,
                            ),
                            ListView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: petBottlesList.length,
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context, int index) {
                                final petBottle = petBottlesList[index];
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
                                        child: Image.asset(PetBottlesImages[index],
                                            scale: scales[index]),
                                      ),
                                      Text_Widget(
                                        text: petBottle.key,
                                        fontSize: font14,
                                      ),
                                      const Spacer(),
                                      Text_Widget(
                                        text: '${petBottle.value.abs()}',
                                        fontSize: font16,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                            accessoriesList.isEmpty?
                            SizedBox():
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
                              itemCount: accessoriesList.length,
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context, int index) {
                                final accessory = accessoriesList[index];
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
                                        height: height / 19,
                                        width: 50,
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
                                          AssetImage(PetBottlesImages[index]),
                                        ),
                                      ),
                                      Text_Widget(
                                        text: accessory.key,
                                        fontSize: font14,
                                      ),
                                      const Spacer(),
                                      Text_Widget(
                                        text: '${accessory.value.abs()}',
                                        fontSize: font16,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  });
            }),
      );
    });
  }

  // void SpecialOrderDialog(BuildContext context) {
  //   showDialog(
  //     context: context,
  //     builder: (context) {
  //       return AlertDialog(
  //         backgroundColor: greyF3F3,
  //         insetPadding: const EdgeInsets.symmetric(horizontal: 15),
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(20),
  //         ),
  //         content: CustomAlertDialog1(
  //           onSubmit: () {},
  //         ),
  //       );
  //     },
  //   );
  // }

  void markStorageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: CustomAlertDialog2(
            onSubmit: () {},
          ),
        );
      },
    );
  }
}


// For Driver...

class VehicleStatusForSalesMen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String userRoute;
  String regionId;
  int damagedCount;
  VehicleStatusForSalesMen({
    super.key,required this.addedById,
    required this.addedByName,required this.
    addedByPhone,required this.userRoute,required this.regionId, required this.damagedCount});

  final List<Map<String, dynamic>> items = const [
    {'label': 'Five Gallon Bottle', 'count': '2'},
    {'label': 'Mini Water Dispenser', 'count': '3'},
    {'label': '500 ML Bottle', 'count': '5'},
  ];

  List<String> PetBottlesImages = [
    "assets/petBottles/petBottle.png",
    "assets/petBottles/petBottle.png",
    "assets/petBottles/petBottle.png",
    "assets/petBottles/petBottle.png",
  ];
  List PetNames = [
    "220 ml x 1 Carton",
    "330 ml x 24 Pcs",
    "500 ml x 24 Pcs",
    "1.5 Ltr x 12 Pcs",
  ];
  List count = [
    "4",
    "3",
    '20',
    "10",
  ];
  List<double> scales = [
    3,
    2.6,
    2.3,
    1,
  ];
  List<String> accessories = [
    "assets/hot&Cool Dispenser.png",
    "assets/miniwaterdispenser.png",
    "assets/manual pump.png",
    "assets/Tissue.png",
    "assets/bottleRak.png",
  ];
  List assecName = [
    "Hot&Cool Dispenser",
    "Mini Water Dispenser",
    "Manual Pump",
    "Tissue 1x5 150 Doubly ply",
    "Bottle Rak",
  ];
  List countAcce = ["4", "3", '20', "10", "10"];

  @override
  Widget build(BuildContext context) {
    int phoneOrderCount = 11;
    bool showPhoneOrderCount = phoneOrderCount == 0 ? false : true;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<DriverProvider>(
        builder: (context3,value3,child) {
          return Consumer<SalesManagerMainProvider>(builder: (context2, value, child) {
            return Scaffold(
              backgroundColor: whiteF4F4,
              appBar: Appbar_Widget(
                title: "Vehicle Status",
                fontSize: 16,
                fontWeight: wt600,
              ),
              body:
              FutureBuilder<Map<String, List<StockTransferClass>>>(
                  future:
                  value.getStoreOperatorAddedStockTransferForSalesMen(userRoute),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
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

                    return Consumer<SalesManagerMainProvider>(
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
                                            Text_Widget(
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

                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  sizedBoxHT10,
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
                                                    SizedBox(
                                                        height: 50,
                                                        child: const Image(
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
                                                              text:
                                                              '${netInventory["filledBottles"].abs()}',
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
                                                    SizedBox(
                                                        height: 50,
                                                        child: const Image(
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
                                                              text:
                                                              '${netInventory["emptyBottles"].abs()}',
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
                                                    SizedBox(
                                                        height: 50,
                                                        child: const Image(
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
                                                              damagedCount.toString(),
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
                                  // Image.asset("assets/gif/truck.gif"),
                                  // // TruckAnimationWidget(),
                                  // SizedBox(
                                  //   height: 10,
                                  // ),
                                  petBottlesList.isEmpty?
                                  SizedBox():
                                  Text_Widget(
                                    text: 'Pet Bottles',
                                    fontSize: font14,
                                    fontweight: wt600,
                                  ),
                                  ListView.builder(
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemCount: petBottlesList.length,
                                    shrinkWrap: true,
                                    itemBuilder: (BuildContext context, int index) {
                                      final petBottle = petBottlesList[index];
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
                                              child: Image.asset(PetBottlesImages[index],
                                                  scale: scales[index]),
                                            ),
                                            Text_Widget(
                                              text: petBottle.key,
                                              fontSize: font14,
                                            ),
                                            const Spacer(),
                                            Text_Widget(
                                              text: '${petBottle.value.abs()}',
                                              fontSize: font16,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                  accessoriesList.isEmpty?
                                  SizedBox():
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
                                    itemCount: accessoriesList.length,
                                    shrinkWrap: true,
                                    itemBuilder: (BuildContext context, int index) {
                                      final accessory = accessoriesList[index];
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
                                              height: height / 19,
                                              width: 50,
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
                                                AssetImage(PetBottlesImages[index]),
                                              ),
                                            ),
                                            Text_Widget(
                                              text: accessory.key,
                                              fontSize: font14,
                                            ),
                                            const Spacer(),
                                            Text_Widget(
                                              text: '${accessory.value.abs()}',
                                              fontSize: font16,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        });
                  }),
            );
          });
        }
    );
  }

  // void SpecialOrderDialog(BuildContext context) {
  //   showDialog(
  //     context: context,
  //     builder: (context) {
  //       return AlertDialog(
  //         backgroundColor: greyF3F3,
  //         insetPadding: const EdgeInsets.symmetric(horizontal: 15),
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(20),
  //         ),
  //         content: CustomAlertDialog1(
  //           onSubmit: () {},
  //         ),
  //       );
  //     },
  //   );
  // }

  void markStorageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: CustomAlertDialog2(
            onSubmit: () {},
          ),
        );
      },
    );
  }
}
