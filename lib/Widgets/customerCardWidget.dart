import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/roomClipper.dart';

class CustomerCardWidget extends StatelessWidget {
  const CustomerCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              ClipPath(
                clipper: RoomClipper(),
                child: Container(
                  height: height / 13,
                  width: width / 6,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(15),
                      topRight: Radius.circular(15),
                    ),
                    color: blue8ED0,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text_Widget(
                        text: 'Room',
                        fontSize: font14,
                        color: whiteFFFF,
                      ),
                      Text_Widget(
                        text: '306',
                        fontSize: 20,
                        fontweight: wt700,
                        color: whiteFFFF,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              ClipPath(
                clipper: BottomCenterCurveClipper(),
                child: Container(
                  height: height / 30,
                  width: width / 6,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(15),
                      bottomRight: Radius.circular(15),
                    ),
                    color: blue8ED0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/icons/water_bottle.png",
                        scale: 3.7,
                      ),
                      sizedBoxWT5,
                      Text_Widget(
                        text: ' 5',
                        fontSize: font14,
                        color: whiteFFFF,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            width: 14,
          ),
          Expanded(
            child: Column(
              children: [
                Container(
                  // width: width / 1.44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: const Color.fromARGB(125, 244, 244, 245),
                  ),
                  padding:
                      const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                          text: 'Muhammed Muflih Ibn Saidalavi',
                          color: black0000,
                          fontweight: wt500,
                          fontSize: font13),
                      sizedBoxHT5,
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: '055 7483347 ',
                                fontSize: font13,
                                color: grey5A5A,
                              ),
                              Text_Widget(
                                text: 'J14602',
                                fontSize: font13,
                                color: grey5A5A,
                              ),
                            ],
                          ),
                          // Expanded(
                          //   child: Row(
                          //     mainAxisAlignment: MainAxisAlignment.end,
                          //     children: [
                          //       InkWell(
                          //         onTap: () {
                          //           print('map Button clicked');
                          //         },
                          //         child: Image.asset(
                          //           'assets/mapButton.png',
                          //           scale: 2.9,
                          //         ),
                          //       ),
                          //       sizedBoxWT10,
                          //       InkWell(
                          //         onTap: () {
                          //           print('whatapp Button clicked');
                          //         },
                          //         child: Image.asset(
                          //           'assets/whatsAppButton.png',
                          //           scale: 2.9,
                          //         ),
                          //       ),
                          //       sizedBoxWT10,
                          //       InkWell(
                          //         onTap: () {
                          //           print('call Button clicked');
                          //         },
                          //         child: Image.asset(
                          //           'assets/callButton.png',
                          //           scale: 2.9,
                          //         ),
                          //       ),
                          //     ],
                          //   ),
                          // ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 13,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 5, horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(42),
                            color: const Color.fromARGB(125, 244, 244, 245),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.corporate_fare_outlined,
                                color: black0000,
                                size: 14,
                              ),
                              const SizedBox(
                                width: 2,
                              ),
                              Text_Widget(
                                text: '1025',
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 5, horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(42),
                            color: const Color.fromARGB(125, 244, 244, 245),
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                "assets/icons/stacks.png",
                                scale: 4,
                              ),
                              const SizedBox(
                                width: 2,
                              ),
                              Text_Widget(
                                text: '5',
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Text_Widget(
                      text: '6.5 AED',
                      fontSize: font16,
                      fontweight: wt600,
                      color: blue3F9D,
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
