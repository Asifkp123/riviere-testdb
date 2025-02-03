import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/updateDeliveryTimeButton.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';

import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/roomClipper.dart';

class Salesmanorderscard extends StatelessWidget {
  const Salesmanorderscard(
      {super.key, required this.customerType, required this.showRedGreenIcon});
  final String customerType;
  final bool showRedGreenIcon;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      height: height / 3.6,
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
                //  constraints: BoxConstraints(maxWidth: width/1.8,),
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: customerType == "Residence Customer"
                            ? Icon(
                                CupertinoIcons.person,
                                color: Colors
                                    .blue, // Replace with your blue3F9D color
                                size: 13,
                              )
                            : customerType == "Corparate Customer"
                                ? Image.asset(
                                    "assets/icons/corporate.png",
                                    scale: 2.5,
                                    color: blue3F9D,
                                  )
                                : customerType == "Shop"
                                    ? Image.asset(
                                        "assets/icons/shop.png",
                                        scale: 2.5,
                                        color: blue3F9D,
                                      )
                                    : Image.asset(
                                        "assets/icons/watchman.png",
                                        scale: 2.5,
                                        color: blue3F9D,
                                      )),
                    Padding(
                      padding:
                           EdgeInsets.only(top: 3, bottom: 3, left: 5),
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
               Row(
                 children: [
                   Icon(
                    Icons.remove_circle,
                    size: 15,
                    color: red30000,
                                     ),
                 ],
               ),
              // const SizedBox(width: 8),
              Visibility(
                visible: showRedGreenIcon,
                child: const Stack(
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
              ),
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
              Container()
            ],
          ),
          CustomerCardWidget()
        ],
      ),
    );
  }
}
