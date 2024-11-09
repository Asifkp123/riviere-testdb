import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/updateDeliveryTimeButton.dart';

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
                        child: customerType == "Normal Customer"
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
