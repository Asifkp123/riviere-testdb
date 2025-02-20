import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';

import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/roomClipper.dart';

class CompletedOrderDetailCard_Driver extends StatelessWidget {
  const CompletedOrderDetailCard_Driver(
      {super.key, required this.DeliveredTime});
  final String DeliveredTime;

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: FittedBox(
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
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 7),
                  height: 30,
                  decoration: BoxDecoration(
                      color: blueF3FF, borderRadius: BorderRadius.circular(13)),
                  child: FittedBox(
                    child: Row(
                      children: [
                        Image.asset(
                          "assets/icons/updatedeliveryIcon.png",
                          scale: 4,
                        ),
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
                  ),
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
