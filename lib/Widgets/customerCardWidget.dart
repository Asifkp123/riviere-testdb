import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CustomerCardWidget extends StatelessWidget {
  const CustomerCardWidget({
    super.key,
    this.roomType,
    this.roomNumber,
    this.customereName,
    this.showContactButtons,
    this.showCustomerId = true,
  });
  final String? roomType;
  final String? roomNumber;
  final String? customereName;
  final bool? showContactButtons;
  final bool showCustomerId;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SalesmenHomescreenController>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<DriverProvider>(
      builder: (context,value,child) {
        return Padding(
          padding: const EdgeInsets.only(top: 10.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        height: height / 13,
                        width: width / 5.5,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10),
                            topRight: Radius.circular(10),
                          ),
                          color: blue8ED0,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text_Widget(
                              text: roomType ?? 'Room',
                              fontSize: font14,
                              color: whiteFFFF,
                              fontweight: wt500,
                            ),
                            Text_Widget(
                              text: roomNumber ?? '306',
                              fontSize: 20,
                              fontweight: wt700,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: -2,
                        left: 20,
                        right: 20,
                        child: ClipRRect(
                          borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(2),
                              bottomRight: Radius.circular(2)),
                          child: Container(
                            height: 4,
                            width: 15,
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Stack(
                    children: [
                      Container(
                        height: height / 30,
                        width: width / 5.5,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(10),
                            bottomRight: Radius.circular(10),
                          ),
                          color: blue8ED0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              "assets/icons/water_bottle.png",
                              scale: 3.5,
                            ),
                            sizedBoxWT5,
                            Text_Widget(
                              text: ' 5',
                              fontSize: font16,
                              color: whiteFFFF,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        bottom: -2,
                        left: 15,
                        right: 15,
                        child: ClipRRect(
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(2),
                              topRight: Radius.circular(2)),
                          child: Container(
                            height: 4,
                            width: 20,
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                            ),
                          ),
                        ),
                      )
                    ],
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
                              text: customereName ?? 'Customer Name',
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
                                  showCustomerId == true
                                      ? Text_Widget(
                                          text: 'J14602',
                                          fontSize: font13,
                                          color: grey5A5A,
                                        )
                                      : SizedBox(),
                                ],
                              ),
                              showContactButtons == true
                                  ? Expanded(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          InkWell(
                                            onTap: () {
                                            value.launchGoogleMaps();
                                            },
                                            child: Image.asset(
                                              'assets/mapButton.png',
                                              scale: 2.7,
                                            ),
                                          ),
                                          //sizedBoxWT5,
                                          InkWell(
                                            onTap: () {
                                              value.launchWhatsApp();
                                            },
                                            child: Image.asset(
                                              'assets/whatsAppButton.png',
                                              scale: 2.8,
                                            ),
                                          ),
                                          //sizedBoxWT5,
                                          InkWell(
                                            onTap: () {
                                              value.launchPhoneDialer();
                                            },
                                            child: Image.asset(
                                              'assets/callButton.png',
                                              scale: 2.6,
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  : SizedBox()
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
    );
  }
}
