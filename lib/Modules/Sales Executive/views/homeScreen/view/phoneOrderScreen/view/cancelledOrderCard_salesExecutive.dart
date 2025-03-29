import 'dart:math';

import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/customerDetails_Screen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/rescheduleDeliveryButton.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CancelledOrderCard_salesExecutive extends StatelessWidget {
  final String customerType;
  CancelledOrderCard_salesExecutive({
    super.key,
    required this.customerType,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text_Widget(
            text: "Cancelled Reason",
            fontSize: 9,
            fontweight: FontWeight.w400,
            color: grey5454,
          ),
          const SizedBox(height: 10),
          const Text_Widget(
            text: "The product failed quality check before dispatch",
            fontSize: 9,
            fontweight: FontWeight.w400,
            color: redF0303,
          ),
          const SizedBox(height: 10),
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
               RescheduleDeliveryButton(phoneOrderId: '',)
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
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
              const Stack(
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
          const SizedBox(height: 10),
          CustomerCardWidget(
              // roomNumber: (100 + Random().nextInt(900)).toString()
            )
        ],
      ),
    );
  }
}
