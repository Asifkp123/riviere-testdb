import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/updateDeliveryTimeButton.dart';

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                width: 10,
              ),
              Expanded(
                child: Container(
                  height: 57,
                  // width: width / 1.44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(42),
                    color: greyF4F5,
                  ),
                  padding:
                      const EdgeInsets.symmetric(vertical: 7, horizontal: 19),
                  child: Row(
                    children: [
                      SizedBox(
                        // width: width * .38,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                                text: 'Muhammed Faris kk', fontSize: font10),
                            Text_Widget(
                              text: '055 7483347 ',
                              fontSize: font10,
                              color: grey5A5A,
                            ),
                            Text_Widget(
                              text: 'J14602',
                              fontSize: font10,
                              color: grey5A5A,
                            ),
                          ],
                        ),
                      ),
                      Spacer(),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                'assets/mapButton.png',
                              ),
                              sizedBoxWT5,
                              Image.asset(
                                'assets/whatsAppButton.png',
                                scale: 2,
                              ),
                              sizedBoxWT5,
                              Image.asset(
                                'assets/callButton.png',
                                scale: 2,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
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
                      const ImageIcon(
                        AssetImage('assets/icons/waterBottleIcon.png'),
                        color: whiteFFFF,
                        size: 11,
                      ),
                      Text_Widget(
                        text: '5',
                        fontSize: font14,
                        color: whiteFFFF,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(42),
                  color: greyF4F5,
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
              Container(
                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(42),
                  color: greyF4F5,
                ),
                child: Row(
                  children: [
                    const ImageIcon(
                      AssetImage('assets/icons/stackIcon.png'),
                      color: black0000,
                      size: 14,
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
              const Spacer(),
              Text_Widget(
                text: '6.5 AED',
                fontSize: font16,
                fontweight: wt600,
                color: blue3F9D,
              )
            ],
          ),
        ],
      ),
    );
  }
}
