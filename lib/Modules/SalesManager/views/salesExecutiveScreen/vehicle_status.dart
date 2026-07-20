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
//                       text: ' : ',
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
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.userRoute,
    required this.regionId,
    required this.isExecutive,
  });

  @override
  Widget build(BuildContext context) {
    int phoneOrderCount = 11;
    bool showPhoneOrderCount = phoneOrderCount == 0 ? false : true;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesManagerMainProvider>(
        builder: (context2, value, child) {
      return Scaffold(
          backgroundColor: whiteF4F4,
          appBar: Appbar_Widget(
            title: "Vehicle Status",
            fontSize: 16,
            fontWeight: wt600,
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Column(
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 15),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(8)),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text_Widget(
                                text: " Daily Closing Status: ",
                                fontSize: 15,
                                color: grey5454,
                              ),
                              Text_Widget(
                                text: value.dailyClosingStatus,
                                // text: "Pending",
                                fontSize: 14,
                                color: value.dailyClosingStatus == "CLOSED"
                                    ? red30000
                                    : orange9500,
                              )
                            ],
                          ),
                          sizedBoxHT5,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text_Widget(
                                text: "Accounts Status: ",
                                fontSize: 15,
                                color: grey5454,
                              ),
                              Text_Widget(
                                text: value.accountClosingStatus,
                                // text: "Pending",
                                fontSize: 14,
                                color: value.accountClosingStatus == "CLOSED"
                                    ? red30000
                                    : orange9500,
                              )
                            ],
                          ),
            
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 22,
                    ),
                    Consumer<SalesManagerMainProvider>(
                        builder: (context12, driverPro, child) {
                          if (driverPro.istockLoading) {
                            return const CircularProgressIndicator();
                          }
            
                          if (driverPro.driverCurrentStatus == "NO_DATA" ||
                              driverPro.driverCurrentStatus == null) {
                            return const Text("No Stock available");
                          }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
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
                                                  value.istockLoading?
                                                  Text_Widget(
                                                    text: "Loading...",
                                                    fontweight: wt400,
                                                    color: Colors.white,
                                                    fontSize: font12,
                                                  ):
                                                  FittedBox(
                                                    child: Text_Widget(
                                                      text:
                                                          '${driverPro.driverCurrentStatus!.filledFiveGallonStock}',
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
                                                  value.istockLoading?
                                                  Text_Widget(
                                                    text: "Loading...",
                                                    fontweight: wt400,
                                                    color: Colors.white,
                                                    fontSize: font12,
                                                  ):
                                                  FittedBox(
                                                    child: Text_Widget(
                                                      text:
                                                          '${driverPro.driverCurrentStatus!.emptyFiveGallonStock}',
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
                                                          '${driverPro.totalDamagedCountHome}',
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
                          const SizedBox(
                            height: 20,
                          ),
                          Text_Widget(
                            text: 'Pet Bottles',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount:
                                driverPro.driverCurrentStatus!.petBottles.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              final petBottle = driverPro
                                  .driverCurrentStatus!.petBottles[index];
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
                                        child:
                                            Image.network(petBottle.productImage,
                                              errorBuilder: (context, error, stackTrace) {
                                                return Container(
                                                  color: Colors.grey[200],
                                                  child: const Icon(
                                                    Icons.broken_image_outlined,
                                                    color: Colors.grey,
                                                    size: 32,
                                                  ),
                                                );
                                              },
                                            )
                                        // Image.asset('assets/petBottles/petBottle.png',scale: 3,
                                        //   // scale: scales[index]
                                        // ),
                                        ),
                                    Text_Widget(
                                      text: petBottle.name,
                                      fontSize: font14,
                                    ),
                                    const Spacer(),
                                    value.istockLoading?
                                    Text_Widget(
                                      text: "Loading...",
                                      fontweight: wt400,
                                      color: Colors.black,
                                      fontSize: font14,
                                    ):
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
                          const SizedBox(
                            height: 13,
                          ),
                          ListView.builder(
                            physics: NeverScrollableScrollPhysics(),
                            itemCount:
                                driverPro.driverCurrentStatus!.accessories.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              final accessory = driverPro
                                  .driverCurrentStatus!.accessories[index];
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
                                        // child: Image(
                                        //   image:
                                        //   AssetImage("assets/petBottles/petBottle.png",),
                                        // ),
                                        child: Image.network(
                                            accessory.productImage,
                                          errorBuilder: (context, error, stackTrace) {
                                            return Container(
                                              color: Colors.grey[200],
                                              child: const Icon(
                                                Icons.broken_image_outlined,
                                                color: Colors.grey,
                                                size: 32,
                                              ),
                                            );
                                          },
                                        )),
                                    Text_Widget(
                                      text: accessory.name,
                                      fontSize: font14,
                                    ),
                                    const Spacer(),
                                    value.istockLoading?
                                    Text_Widget(
                                      text: "Loading...",
                                      fontweight: wt400,
                                      color: Colors.black,
                                      fontSize: font14,
                                    ):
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
                          const SizedBox(
                            height: 13,
                          ),
                          ListView.builder(
                            physics: NeverScrollableScrollPhysics(),
                            itemCount:
                                driverPro.driverCurrentStatus!.others.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              final otherItem =
                                  driverPro.driverCurrentStatus!.others[index];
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
                                        child:
                                            Image.network(otherItem.productImage,
                                              errorBuilder: (context, error, stackTrace) {
                                                return Container(
                                                  color: Colors.grey[200],
                                                  child: const Icon(
                                                    Icons.broken_image_outlined,
                                                    color: Colors.grey,
                                                    size: 32,
                                                  ),
                                                );
                                              },
                                            )
                                        // child: Image(
                                        //   image:
                                        //   AssetImage("assets/petBottles/petBottle.png",),
                                        // ),
                                        ),
                                    Text_Widget(
                                      text: otherItem.name,
                                      fontSize: font14,
                                    ),
                                    Spacer(),
                                    value.istockLoading?
                                    Text_Widget(
                                      text: "Loading...",
                                      fontweight: wt400,
                                      color: Colors.black,
                                      fontSize: font14,
                                    ):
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
                    }),
                  ],
                ),
              ),
            ),
          ));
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
  String? routeId;
  VehicleStatusForSalesMen(
      {super.key,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone,
      required this.userRoute,
      required this.regionId,
      this.routeId});
  @override
  Widget build(BuildContext context) {
    int phoneOrderCount = 11;
    bool showPhoneOrderCount = phoneOrderCount == 0 ? false : true;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<DriverProvider>(builder: (context3, value3, child) {
      return Consumer<SalesManagerMainProvider>(
          builder: (context2, value, child) {
            print('daily closing...'+value.dailyClosingStatus,);
        return Scaffold(
            backgroundColor: whiteF4F4,
            appBar: Appbar_Widget(
              title: "Vehicle Status",
              fontSize: 16,
              fontWeight: wt600,
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 10,
                      ),
                      // Container(
                      //   height: 41,
                      //   decoration: BoxDecoration(
                      //       color: whiteFFFF,
                      //       borderRadius: BorderRadius.circular(8)),
                      //   child: Row(
                      //     mainAxisAlignment: MainAxisAlignment.center,
                      //     children: [
                      //       const Text_Widget(
                      //         text: " Daily Closing Status: ",
                      //         fontSize: 15,
                      //         color: grey5454,
                      //       ),
                      //       Text_Widget(
                      //         text: value.dailyClosingStatus,
                      //         // text: "Pending",
                      //         fontSize: 14,
                      //         color: value.dailyClosingStatus == "CLOSED"
                      //             ? red30000
                      //             : orange9500,
                      //       )
                      //     ],
                      //   ),
                      // ),
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 15),
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(8)),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text_Widget(
                                  text: " Daily Closing Status: ",
                                  fontSize: 15,
                                  color: grey5454,
                                ),
                                Text_Widget(
                                  text: value.dailyClosingStatus,
                                  // text: "Pending",
                                  fontSize: 14,
                                  color: value.dailyClosingStatus == "CLOSED"
                                      ? red30000
                                      : orange9500,
                                )
                              ],
                            ),
                            sizedBoxHT5,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text_Widget(
                                  text: "Accounts Status: ",
                                  fontSize: 15,
                                  color: grey5454,
                                ),
                                Text_Widget(
                                  text: value.accountClosingStatus,//ss
                                  // text: "Pending",
                                  fontSize: 14,
                                  color: value.accountClosingStatus == "CLOSED"
                                      ? red30000
                                      : orange9500,
                                )
                              ],
                            ),
              
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 22,
                      ),
                      sizedBoxHT10,
                      Consumer<DriverProvider>(
                          builder: (context12, driverPro, child) {
                            if (driverPro.istockLoading) {
                              return const CircularProgressIndicator();
                            }
              
                            if (driverPro.driverCurrentStatus == "NO_DATA" ||
                                driverPro.driverCurrentStatus == null) {
                              return const Text("No Stock available");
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
                                                        driverPro.istockLoading?
                                                        Text("Loading...",style: TextStyle(color: Colors.white,fontSize: 12),) :
                                                        FittedBox(
                                                          child: Text_Widget(
                                                            text: '${driverPro.driverCurrentStatus!.filledFiveGallonStock}',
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
                                                        driverPro.istockLoading?
                                                        Text("Loading...",style: TextStyle(color: Colors.white,fontSize: 12),) :
                                                        FittedBox(
                                                          child: Text_Widget(
                                                            text: '${driverPro.driverCurrentStatus!.emptyFiveGallonStock}',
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
                                                            '${driverPro.totalDamagedCountHome}',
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
                                const SizedBox(
                                  height: 20,
                                ),
              
                                Text_Widget(
                                  text: 'Pet Bottles',
                                  fontSize: font14,
                                  fontweight: wt600,
                                ),
                                ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: driverPro.driverCurrentStatus!.petBottles.length,
                                  shrinkWrap: true,
                                  itemBuilder: (BuildContext context, int index) {
                                    final petBottle = driverPro.driverCurrentStatus!.petBottles[index];
                                    final base64Str = petBottle.productImageBase64.split(',').last;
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
                                            child:
                                            Image.network(petBottle.productImage,scale: 3,
                                              errorBuilder: (context, error, stackTrace) {
                                                return Container(
                                                  color: Colors.grey[200],
                                                  child: const Icon(
                                                    Icons.broken_image_outlined,
                                                    color: Colors.grey,
                                                    size: 32,
                                                  ),
                                                );
                                              },
                                              // scale: scales[index]
                                            ),
                                          ),
                                          Text_Widget(
                                            text: petBottle.name,
                                            fontSize: font14,
                                          ),
                                          const Spacer(),
                                          driverPro.istockLoading?
                                          Text("Loading...",style: TextStyle(color: Colors.black,fontSize: 13),) :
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
                                const SizedBox(
                                  height: 13,
                                ),
                                ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: driverPro.driverCurrentStatus!.accessories.length,
                                  shrinkWrap: true,
                                  itemBuilder: (BuildContext context, int index) {
                                    final accessory = driverPro.driverCurrentStatus!.accessories[index];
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
                                            height:40,
                                            width: 40,
                                            margin: const EdgeInsets.only(right: 10),
                                            padding: const EdgeInsets.all(6),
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
                                              NetworkImage(accessory.productImage,),
                                              errorBuilder: (context, error, stackTrace) {
                                                return Container(
                                                  color: Colors.grey[200],
                                                  child: const Icon(
                                                    Icons.broken_image_outlined,
                                                    color: Colors.grey,
                                                    size: 32,
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                          Text_Widget(
                                            text: accessory.name,
                                            fontSize: font14,
                                          ),
                                          const Spacer(),
                                          driverPro.istockLoading?
                                          Text("Loading...",style: TextStyle(color: Colors.black,fontSize: 13),) :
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
                                const SizedBox(
                                  height: 13,
                                ),
                                ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: driverPro.driverCurrentStatus!.others.length,
                                  shrinkWrap: true,
                                  itemBuilder: (BuildContext context, int index) {
                                    final otherItem = driverPro.driverCurrentStatus!.others[index];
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
                                            margin: const EdgeInsets.only(right: 10),
                                            padding: const EdgeInsets.all(6),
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
                                            child:  Image(
                                              image:
                                              NetworkImage(otherItem.productImage,),
                                              errorBuilder: (context, error, stackTrace) {
                                                return Container(
                                                  color: Colors.grey[200],
                                                  child: const Icon(
                                                    Icons.broken_image_outlined,
                                                    color: Colors.grey,
                                                    size: 32,
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                          Text_Widget(
                                            text: otherItem.name,
                                            fontSize: font14,
                                          ),
                                          const Spacer(),
                                          driverPro.istockLoading?
                                          Text("Loading...",style: TextStyle(color: Colors.black,fontSize: 13),) :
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
                    ],
                  ),
                ),
              ),
            ));
      });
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
