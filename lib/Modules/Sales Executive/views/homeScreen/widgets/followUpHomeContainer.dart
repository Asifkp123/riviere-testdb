import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'dart:math';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/buttonWidgets/containerButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../roomClipper.dart';

class FollowUpHomeContainer_Widget extends StatelessWidget {
  final VoidCallback? onPressed;
  final String customerType;

  const FollowUpHomeContainer_Widget(
      {super.key, this.onPressed, required this.customerType});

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
                // SizedBox(
                //   height: 24,
                //   width: 43,
                //   child: ContainerButton_Widget(
                //     label: 'Edit',
                //     backgroundColor: blue3F9D,
                //     fontSize: font10,

                //     onPressed: onPressed ?? () {},
                //     // width: width/5.5,
                //   ),
                // )
                // height: height/100,)
              ],
            ),
            sizedBoxHT8,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: greyF3F3,
                  ),
                  child: Row(
                    children: [
                      Text_Widget(text: 'Enquiry: ', fontSize: font10),
                      Text_Widget(text: "05-07-2024", fontSize: font10)
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: greyF3F3,
                  ),
                  child: Row(
                    children: [
                      Text_Widget(text: 'Follow Up: ', fontSize: font10),
                      Text_Widget(text: "05-07-2024", fontSize: font10)
                    ],
                  ),
                )
              ],
            ),
            sizedBoxHT8,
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
            sizedBoxHT15,
            CustomerCardWidget(
                roomNumber: (100 + Random().nextInt(900)).toString())
          ],
        ),
      ]),
    );
  }
}
