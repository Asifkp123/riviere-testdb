import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/edit_driver_for_route.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/stockTransferScreenForVacationedDriver.dart';
import 'package:riviere/Widgets/containerWidgets/bottleStatus_Widgets.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import 'driverInventory.dart';

class VacationedDriverDetailScreen extends StatelessWidget {
  final String staffName;
  final String staffEmpId;
  final String staffPhoneNumber;
  final String staffEid;
  final String staffImage;
  final String staffRoute;
  final String staffLatitude;
  final String staffLongitude;
  final String staffregion;
  final String staffJobRole;
  VacationedDriverDetailScreen({super.key,
    required this.staffName,
    required this.staffEmpId,
    required this.staffPhoneNumber,
    required this.staffEid,
    required this.staffImage,
    required this.staffRoute,
    required this.staffLatitude,
    required this.staffLongitude,
    required this.staffregion,
    required this.staffJobRole,
  });
  List<String> petbottlesName = [
    '220 ml x 1 Carton',
    '330 ml x 24 Pcs',
    '500 ml x 24 Pcs',
    '1.5 Ltr x 12 Pcs',
  ];
  List<double> petbottlesScale = [4.8, 4.6, 4, 5];

  List<String> petbottlesImg = [
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
  ];
  List<String> accessoriesName = [
    'Hot&Cool Dispenser',
    'Mini Water Dispenser',
    'Manual Pump',
    'Tissue 1x5 150 Doubly ply',
    'Bottle Rak',
  ];
  List<String> accessoriesImg = [
    'assets/hot&Cool Dispenser.png',
    'assets/miniwaterdispenser.png',
    'assets/manual pump.png',
    'assets/Tissue.png',
    'assets/bottleRak.png'
  ];
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
        appBar: Appbar_Widget(title: "Drivers"),
        backgroundColor: whiteF4F4,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 15),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: height / 10,
                          width: width / 4,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            image: DecorationImage(
                                image: AssetImage(
                                  "assets/images/personimg.png",
                                ),
                                fit: BoxFit.fill),
                          ),
                        ),
                        sizedBoxWT5,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(

                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: "Ahsan Abdullah",
                                        fontSize: 14,
                                        fontweight: FontWeight.w500,
                                        color: black1111,
                                      ),
                                      Row(
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: "EMP ID ",
                                                      style: GoogleFonts.poppins(
                                                        fontSize: 10,
                                                        color: grey5454,
                                                        fontWeight: FontWeight.w400,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: "1030",
                                                      style: GoogleFonts.poppins(
                                                        fontSize: 12,
                                                        color: blue008E,
                                                        fontWeight: FontWeight.w600,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              sizedBoxWT3,
                                              Text_Widget(
                                                text: "055 7483347",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: grey5454,
                                              ),
                                              sizedBoxWT3,
                                              Text_Widget(
                                                text: "EID 784 9876 123",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: grey5454,
                                              ),
                                            ],
                                          ),
                                          // Expanded(
                                          //   child: Row(
                                          //     mainAxisAlignment:
                                          //         MainAxisAlignment.spaceEvenly,
                                          //     children: [
                                          //       Image.asset(
                                          //         'assets/mapButton.png',
                                          //         scale: 2.8,
                                          //       ),
                                          //       //sizedBoxWT5,
                                          //       Image.asset(
                                          //         'assets/whatsAppButton.png',
                                          //         scale: 2.8,
                                          //       ),
                                          //       //sizedBoxWT5,
                                          //       Image.asset(
                                          //         'assets/callButton.png',
                                          //         scale: 2.8,
                                          //       ),
                                          //     ],
                                          //   ),
                                          // ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      // InkWell(
                                      //   onTap: () {
                                      //     callNext(EditDriverForRoute(), context);
                                      //   },
                                      //   child: Image.asset(
                                      //     "assets/images/edits.png",
                                      //     scale: 4,
                                      //   ),
                                      // ),
                                      const SizedBox(height: 10),
                                      Row(

                                        children: [
                                          Image.asset(
                                            'assets/mapButton.png',
                                            scale:3,
                                          ),
                                          SizedBox(width: 3,),
                                          Image.asset(
                                            'assets/whatsAppButton.png',
                                            scale: 3,
                                          ),
                                          SizedBox(width: 3,),
                                          Image.asset(
                                            'assets/callButton.png',
                                            scale: 2.8,
                                          ),
                                        ],
                                      )
                                    ],
                                  )


                                ],
                              ),

                              Row(
                                children: [
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: "Start : ",
                                          style: GoogleFonts.poppins(
                                            fontSize: 10,
                                            color: grey5454,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        TextSpan(
                                          text: "01-12-2024",
                                          style: GoogleFonts.poppins(
                                            fontSize: 11,
                                            color: black0000,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  sizedBoxWT5,
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: "End : ",
                                          style: GoogleFonts.poppins(
                                            fontSize: 10,
                                            color: grey5454,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        TextSpan(
                                          text: "04-12-2024",
                                          style: GoogleFonts.poppins(
                                            fontSize: 11,
                                            color: black0000,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 5, vertical: 2),
                                decoration: BoxDecoration(
                                    color: Colors.orange[100],
                                    borderRadius: BorderRadius.circular(12)),
                                child: Text_Widget(
                                  text: "On Vacation",
                                  fontSize: 12,
                                  fontweight: FontWeight.w600,
                                  color: Colors.orange[700],
                                ),
                              ),
                            ],
                          ),
                        ),


                      ],
                    ),
                  ),
                ),
                sizedBoxHT15,
                Container(
                  // width: width,
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: whiteFFFF),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            callNext(Stocktransferscreenforvacationeddriver(),
                                context);
                          },
                          child: Container(
                            height: 46,
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: blue008E,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/icons/forward.png",
                                  scale: 3.5,
                                ),
                                sizedBoxWT10,
                                Text_Widget(
                                    text: "  Stock \nTransfer",
                                    fontSize: 12,
                                    fontweight: FontWeight.w500,
                                    color: whiteFFFF),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Column(
                      //   children: [
                      //     Stack(
                      //       children: [
                      //         InkWell(
                      //           onTap: () {
                      //             callNext(DriverPhoneOrder(), context);
                      //           },
                      //           child: Container(
                      //             padding: EdgeInsets.only(right: 5, top: 5),
                      //             child: Container(
                      //               height: 46,
                      //               width: 46,
                      //               padding: EdgeInsets.symmetric(
                      //                 horizontal: 8,
                      //               ),
                      //               decoration: BoxDecoration(
                      //                 borderRadius: BorderRadius.circular(12),
                      //                 color: blue008E,
                      //               ),
                      //               child: Row(
                      //                 mainAxisAlignment:
                      //                     MainAxisAlignment.center,
                      //                 children: [
                      //                   Icon(
                      //                     Icons.phone,
                      //                     color: whiteFFFF,
                      //                   ),
                      //                 ],
                      //               ),
                      //             ),
                      //           ),
                      //         ),
                      //         Positioned(
                      //           top: 2,
                      //           right: 3,
                      //           child: CircleAvatar(
                      //             radius: 10,
                      //             backgroundColor: Colors.red,
                      //             child: Text_Widget(
                      //               text: "3",
                      //               fontSize: 12,
                      //               fontweight: FontWeight.w400,
                      //               color: whiteFFFF,
                      //             ),
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //     sizedBoxHT5,
                      //     Text_Widget(
                      //         text: " Phone \nOrders",
                      //         fontSize: 11,
                      //         fontweight: FontWeight.w400,
                      //         color: black1111),
                      //   ],
                      // ),
                      // Column(
                      //   children: [
                      //     InkWell(
                      //       onTap: () {
                      //         callNext(SalesmanAssigned(), context);
                      //       },
                      //       child: Container(
                      //         padding: EdgeInsets.only(right: 5, top: 5),
                      //         child: Container(
                      //           height: 46,
                      //           width: 46,
                      //           padding: EdgeInsets.symmetric(
                      //               horizontal: 8, vertical: 0),
                      //           decoration: BoxDecoration(
                      //             borderRadius: BorderRadius.circular(12),
                      //             color: blue008E,
                      //           ),
                      //           child: Row(
                      //             mainAxisAlignment: MainAxisAlignment.center,
                      //             children: [
                      //               Image.asset(
                      //                 "assets/icons/user-switch.png",
                      //                 scale: 3.5,
                      //               ),
                      //             ],
                      //           ),
                      //         ),
                      //       ),
                      //     ),
                      //     sizedBoxHT5,
                      //     Text_Widget(
                      //         text: "Salesman\n Assigned",
                      //         fontSize: 11,
                      //         fontweight: FontWeight.w400,
                      //         color: black1111),
                      //   ],
                      // ),
                      sizedBoxWT10,
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            callNext(DriverInventory(), context);
                          },
                          child: Container(
                            height: 46,
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: blue008E,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.library_books,
                                  color: whiteFFFF,
                                ),
                                sizedBoxWT10,
                                Text_Widget(
                                    text: "Inventory",
                                    fontSize: 12,
                                    fontweight: FontWeight.w500,
                                    color: whiteFFFF),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                sizedBoxHT15,
                Bottlestatus_Widget(
                    showDamagedSection: true,
                    title: '5 Gallon Bottles - 50',
                    filledCount: '0',
                    emptyCount: '0',
                    damagedCount: '0'),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text_Widget(
                    text: 'Pet Bottles',
                    fontSize: font14,
                    fontweight: wt600,
                  ),
                ),
                ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 4,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 10),
                          margin: const EdgeInsets.symmetric(vertical: 5),
                          width: width / 1.1,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: whiteFFFF,
                          ),
                          child: Row(
                            children: [
                              Container(
                                  height: height / 19,
                                  width: width / 8,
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
                                  child: Image.asset(
                                    petbottlesImg[index],
                                    //scale: petbottlesScale[index],
                                  )),
                              Text_Widget(
                                text: petbottlesName[index],
                                fontSize: font14,
                              ),
                              const Spacer(),
                              Text_Widget(
                                text: '0',
                                fontSize: font16,
                                fontweight: wt600,
                              )
                            ],
                          ));
                    }),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text_Widget(
                    text: 'Accessories',
                    fontSize: font14,
                    fontweight: wt600,
                  ),
                ),
                ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: accessoriesName.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 10),
                          margin: const EdgeInsets.symmetric(vertical: 5),
                          width: width / 1.1,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: whiteFFFF,
                          ),
                          child: Row(
                            children: [
                              Container(
                                  height: height / 19,
                                  width: width / 8,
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
                                  child: Image.asset(accessoriesImg[index])),
                              Text_Widget(
                                text: accessoriesName[index],
                                fontSize: font14,
                              ),
                              const Spacer(),
                              Text_Widget(
                                text: '0',
                                fontSize: font16,
                                fontweight: wt600,
                              )
                            ],
                          ));
                    }),
              ],
            ),
          ),
        ));
  }
}
