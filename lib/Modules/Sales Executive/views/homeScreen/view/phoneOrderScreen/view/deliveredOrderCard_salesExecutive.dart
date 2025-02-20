import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';

import '../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../Constants/fontSize.dart';
import '../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../Constants/myColors.dart';
import '../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../../roomClipper.dart';

class DeliveredOrderCard_salesExecutive extends StatelessWidget {
  final String customerType;
  final String DeliveredTime;

  const DeliveredOrderCard_salesExecutive(
      {super.key, required this.customerType, required this.DeliveredTime});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      width: width / 1.08,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                decoration: BoxDecoration(
                    color: blueF3FF, borderRadius: BorderRadius.circular(13)),
                child: Row(
                  children: [
                    Image.asset("assets/icons/updateTimeIcon.png"),
                    sizedBoxWT5,
                    Center(
                      child: Text_Widget(
                        text: "Delivered Time $DeliveredTime",
                        fontSize: 10,
                        fontweight: FontWeight.w400,
                      ),
                    )
                  ],
                ),
              ) // height: height/100,)
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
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
              Stack(
                children: [
                  SizedBox(
                    width: 30,
                    child: Icon(
                      Icons.circle,
                      size: 14,
                      color: greenCF08,
                    ),
                  ),
                  Positioned(
                    right: 0,
                    child: Icon(
                      Icons.remove_circle,
                      size: 14,
                      color: red30000,
                    ),
                  ),
                ],
              ),
            ],
          ),
          CustomerCardWidget(
              // roomNumber: (100 + Random().nextInt(900)).toString()
          )
        ],
      ),
    );
  }
}
