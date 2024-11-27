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

class NotificationPendingOrderDetailCard extends StatelessWidget {
  const NotificationPendingOrderDetailCard({
    super.key,
    required this.pendingReason,
  });
  final String pendingReason;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(children: [
            CircleAvatar(
              backgroundColor: pendingReason == "Customer deactivated"
                  ? Color.fromARGB(30, 204, 33, 33)
                  : const Color.fromARGB(20, 0, 199, 225),
              radius: 11,
              child: Center(
                  child: Image.asset(
                      scale: 3.5,
                      pendingReason == "Customer deactivated"
                          ? "assets/icons/deactivateCustomer_Icon.png"
                          : "assets/icons/shiftCustomer_Icon.png")),
            ),
            SizedBox(
              width: 10,
            ),
            pendingReason == "Customer deactivated"
                ? Text_Widget(
                    text: "Customer deactivated.",
                    fontSize: 13,
                    fontweight: FontWeight.w500,
                    color: red30000,
                  )
                : Text_Widget(
                    text: "Shift Customer.",
                    fontSize: 13,
                    fontweight: FontWeight.w500,
                    color: black0000,
                  )
          ]),
          Row(
            children: [
              SizedBox(
                width: 32,
              ),
              pendingReason == "Customer Deactivated"
                  ? Text_Widget(
                      text:
                          "Customer has been deactivated. Please take \nthe necessary action.",
                      fontSize: 10,
                      fontweight: FontWeight.w400,
                    )
                  : Text_Widget(
                      text:
                          "Customer has been shifted. Please take \nthe necessary action.",
                      fontSize: 10,
                      fontweight: FontWeight.w400,
                    ),
            ],
          ),
          sizedBoxHT10,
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

              // Container(
              //   height: 30,
              //   width: 170,
              //   decoration: BoxDecoration(
              //       color: blueF3FF, borderRadius: BorderRadius.circular(13)),
              //   child: Row(
              //     children: [
              //       sizedBoxWT10,
              //       Image.asset("assets/icons/updateTimeIcon.png"),
              //       sizedBoxWT5,
              //       Container(
              //         height: 21,
              //         width: 130,
              //         decoration: BoxDecoration(
              //             color: blue3F9D,
              //             borderRadius: BorderRadius.circular(13)),
              //         child: Center(
              //           child: Text_Widget(
              //             text: "Update Delivery Time",
              //             fontSize: 10,
              //             fontweight: FontWeight.w400,
              //             color: whiteFFFF,
              //           ),
              //         ),
              //       )
              //     ],
              //   ),
              // ) // height: height/100,)
            ],
          ),
          SizedBox(
            height: 8,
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
          SizedBox(
            height: 14,
          ),
          CustomerCardWidget()
        ],
      ),
    );
  }
}
