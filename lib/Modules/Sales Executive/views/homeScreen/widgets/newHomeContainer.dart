import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class NewHomeContainer_Widget extends StatelessWidget {
  final VoidCallback? onPressed;
  NewHomeContainer_Widget(
      {super.key, this.onPressed, required this.customerType});
  final String customerType;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      margin: const EdgeInsets.only(left: 16, right: 16, top: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child:
          Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  //  constraints: BoxConstraints(maxWidth: width/1.8,),
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: customerType == 'Residence Customer'
                            ? ImageIcon(
                                AssetImage('assets/icons/person.png'),
                                color: blue3F9D,
                                size: 13,
                              )
                            : customerType == 'Corporate Customer'
                                ? ImageIcon(
                                    AssetImage('assets/icons/corporate.png'),
                                    color: blue3F9D,
                                    size: 13,
                                  )
                                : customerType == 'Shop'
                                    ? ImageIcon(
                                        AssetImage('assets/icons/shop.png'),
                                        color: blue3F9D,
                                        size: 13,
                                      )
                                    : ImageIcon(
                                        AssetImage('assets/icons/watchman.png'),
                                        color: blue3F9D,
                                        size: 13,
                                      ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                        child: Text_Widget(
                          text: customerType,
                          fontSize: font11,
                          color: blue3F9D,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  child: Row(
                    children: [
                      // Icon(
                      //   Icons.circle,
                      //   size: 14,
                      //   color: greenCF08,
                      // ),
                      Icon(
                        Icons.remove_circle,
                        size: 14,
                        color: red30000,
                      ),
                      // CircleAvatar(
                      //   backgroundColor: yellowD200,
                      //   radius: 6,
                      //   child: ImageIcon(
                      //       AssetImage('assets/icons/markVacation_Img.png'),
                      //       color: whiteFFFF,
                      //       size: 4),
                      // ),
                    ],
                  ),
                ),
              ],
            ),
            sizedBoxHT8,
            Row(
              children: [
                const Icon(
                  Icons.corporate_fare_outlined,
                  color: black0000,
                  size: 24,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Text_Widget(
                    text: 'Demo Building Name',
                    fontSize: font14,
                    fontweight: wt500,
                  ),
                )
              ],
            ),

            CustomerCardWidget(
                roomNumber: (100 + Random().nextInt(900)).toString())

            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceAround,
            //   children: [
            //     ClipPath(
            //       clipper: BottomCenterCurveClipper(),
            //       child: Container(
            //         height:height/30,
            //         width: width/6,
            //         decoration:const BoxDecoration(
            //           borderRadius: BorderRadius.only(
            //             bottomLeft: Radius.circular(15),
            //             bottomRight: Radius.circular(15),
            //           ),
            //           color: blue8ED0,),
            //         child:
            //         Row(
            //           mainAxisAlignment: MainAxisAlignment.center,
            //           children: [
            //             const ImageIcon(AssetImage('assets/icons/waterBottleIcon.png'),
            //               color:whiteFFFF ,
            //               size: 11,),
            //             Text_Widget(
            //               text: '5',
            //               fontSize: font14,
            //               color: whiteFFFF,
            //               fontweight: wt500,),
            //           ],
            //         ),),
            //     ),
            //     Container(
            //       margin: const EdgeInsets.symmetric(horizontal: 6),
            //       padding: const EdgeInsets.symmetric(vertical: 5,
            //           horizontal: 8),
            //       decoration: BoxDecoration(
            //         borderRadius: BorderRadius.circular(42),
            //         color: greyF4F5,
            //       ),
            //       child: Row(
            //         children: [
            //           const Icon(Icons.corporate_fare_outlined,
            //             color:black0000 ,
            //             size: 14,),
            //           const SizedBox(width: 2,),
            //           Text_Widget(text: '1025',
            //             fontSize: font14,
            //             fontweight: wt500,),
            //         ],
            //       ),
            //     ),
            //
            //     Container(
            //       padding: const EdgeInsets.symmetric(vertical: 5,
            //           horizontal: 8),
            //       decoration: BoxDecoration(
            //         borderRadius: BorderRadius.circular(42),
            //         color: greyF4F5,
            //       ),
            //       child: Row(
            //         children: [
            //           const ImageIcon(AssetImage('assets/icons/stackIcon.png'),
            //             color:black0000 ,
            //             size: 14,),
            //           const SizedBox(width: 2,),
            //           Text_Widget(text: '5',
            //             fontSize: font14,
            //             fontweight: wt500,),
            //         ],
            //       ),
            //     ),
            //     const Spacer(),
            //     Text_Widget(text: '6.5 AED',
            //       fontSize: font16,
            //       fontweight: wt600,
            //       color: blue3F9D,)
            //   ],
            // ),
          ],
        ),
      ]),
    );
  }
}
