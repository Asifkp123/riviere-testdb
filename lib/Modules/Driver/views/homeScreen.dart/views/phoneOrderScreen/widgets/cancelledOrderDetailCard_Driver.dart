import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/widgets/rescheduleDeliveryButton_Driver.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/rescheduleDeliveryButton.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';

import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/roomClipper.dart';

class CancelledOrderDetailCard_Driver extends StatelessWidget {
  const CancelledOrderDetailCard_Driver({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text_Widget(
              text: "Cancelled Reason",
              fontSize: 9,
              fontweight: FontWeight.w400,
              color: grey5454,
            ),
          ),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text_Widget(
              text: "The product failed quality check before dispatch",
              fontSize: 9,
              fontweight: FontWeight.w400,
              color: redF0303,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: FittedBox(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    //  constraints: BoxConstraints(maxWidth: width/1.8,),
                    decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 3),
                          child: Icon(
                            CupertinoIcons.person,
                            color: blue3F9D,
                            size: 13,
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                          child: Text_Widget(
                            text: 'Residency Customer',
                            fontSize: font11,
                            color: blue3F9D,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              sizedBoxWT10,
              Expanded(
                  child: FittedBox(child: RescheduleDeliveryButton_Driver()))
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
          CustomerCardWidget(
            // customereName: 'Customer Name',
            showCustomerId: true,
          ),
        ],
      ),
    );
  }
}
