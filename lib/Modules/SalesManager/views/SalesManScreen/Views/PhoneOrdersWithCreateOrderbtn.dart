import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class PhoneOrdersWithCreateOrderbtn extends StatelessWidget {
  const PhoneOrdersWithCreateOrderbtn({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
          title: 'Phone Orders',
          onBackPressed: () {
            Navigator.pop(context);
          },
          height: height / 12.7),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Column(
                  children: [
                    sizedBoxHT10,
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                "assets/images/corporate_fare.png",
                                scale: 4,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: "Demo Building Name",
                                fontSize: 14,
                                fontweight: FontWeight.w500,
                                color: black1111,
                              ),
                            ],
                          ),
                          sizedBoxHT5,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 10),
                                decoration: BoxDecoration(
                                    color: whiteF9F9,
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(15),
                                      bottomRight: Radius.circular(15),
                                    )),
                                child: Column(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 8),
                                      decoration: BoxDecoration(
                                          color: blue008E,
                                          borderRadius:
                                              BorderRadius.circular(15)),
                                      child: Column(
                                        children: [
                                          Text_Widget(
                                            text: "Room",
                                            fontSize: 14,
                                            fontweight: FontWeight.w500,
                                            color: blueDBF3,
                                          ),
                                          Text_Widget(
                                            text: "306",
                                            fontSize: 20,
                                            fontweight: FontWeight.w700,
                                            color: whiteFFFF,
                                          ),
                                        ],
                                      ),
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/petBottles/bttle.png",
                                          scale: 4,
                                        ),
                                        Text_Widget(
                                          text: "15",
                                          fontSize: 16,
                                          fontweight: FontWeight.w600,
                                          color: blue2C3F,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              sizedBoxWT5,
                              Expanded(
                                child: Column(
                                  children: [
                                    Container(
                                      // width: width / 1.44,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: const Color.fromARGB(
                                            125, 244, 244, 245),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 7, horizontal: 13),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                              text:
                                                  'Muhammed Muflih Ibn Saidalavi',
                                              color: black0000,
                                              fontweight: wt500,
                                              fontSize: font13),
                                          sizedBoxHT5,
                                          Row(
                                            children: [
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text_Widget(
                                                    text: '055 7483347 ',
                                                    fontSize: font13,
                                                    color: grey5A5A,
                                                  ),
                                                  Text_Widget(
                                                    text: 'J14602',
                                                    fontSize: font13,
                                                    color: grey5A5A,
                                                  ),
                                                ],
                                              ),
                                              Expanded(
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  children: [
                                                    InkWell(
                                                      onTap: () {
                                                        print(
                                                            'map Button clicked');
                                                      },
                                                      child: Image.asset(
                                                        'assets/mapButton.png',
                                                        scale: 2.9,
                                                      ),
                                                    ),
                                                    sizedBoxWT10,
                                                    InkWell(
                                                      onTap: () {
                                                        print(
                                                            'whatapp Button clicked');
                                                      },
                                                      child: Image.asset(
                                                        'assets/whatsAppButton.png',
                                                        scale: 2.9,
                                                      ),
                                                    ),
                                                    sizedBoxWT10,
                                                    InkWell(
                                                      onTap: () {
                                                        print(
                                                            'call Button clicked');
                                                      },
                                                      child: Image.asset(
                                                        'assets/callButton.png',
                                                        scale: 2.9,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 13,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 5,
                                                      horizontal: 6),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(42),
                                                color: whiteFFFF,
                                              ),
                                              child: Row(
                                                children: [
                                                  const Icon(
                                                    Icons
                                                        .corporate_fare_outlined,
                                                    color: black0000,
                                                    size: 14,
                                                  ),
                                                  const SizedBox(
                                                    width: 2,
                                                  ),
                                                  Text_Widget(
                                                    text: '01',
                                                    fontSize: font14,
                                                    fontweight: wt500,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                              width: 5,
                                            ),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 5,
                                                      horizontal: 8),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(42),
                                                color: whiteFFFF,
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
                                            sizedBoxWT8,
                                            Image.asset(
                                              "assets/images/img1111.png",
                                              scale: 3,
                                            )
                                          ],
                                        ),
                                        Icon(
                                          Icons.arrow_forward_ios_sharp,
                                          color: blue3F9D,
                                          size: 20,
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                    sizedBoxHT10,
                    Consumer<MainProvider>(builder: (context, value, child) {
                      return GestureDetector(
                        onTap: () {
                          value.pickDate(context, true);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(14)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: value.fromDateCustomer != null
                                    ? "${value.fromDateCustomer!.day}/${value.fromDateCustomer!.month}/${value.fromDateCustomer!.year}"
                                    : 'Selected Date',
                                fontSize: 14,
                                fontweight: wt400,
                                color: grey5454,
                              ),
                              const Icon(
                                Icons.calendar_month_outlined,
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    sizedBoxHT10,
                    Consumer<MainProvider>(builder: (context, value, child) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 11, vertical: 24),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Five Gallon Bottle',
                                  fontSize: font16,
                                  fontweight: wt500,
                                  color: blue3F9D,
                                ),
                                Text_Widget(
                                  text: '6.5 AED / Bottle',
                                  fontSize: font16,
                                  fontweight: FontWeight.w500,
                                  color: blue3F9D,
                                ),
                              ],
                            ),
                            sizedBoxHT20,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Icon(
                                        CupertinoIcons.tag,
                                        size: 24,
                                        color: black0000,
                                      ),
                                      sizedBoxWT20,
                                      Text_Widget(
                                        text: 'Sales',
                                        fontSize: font16,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: 107,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          value.decrement();
                                        },
                                        child: const CircleAvatar(
                                          radius: 15,
                                          backgroundColor: blueF3FF,
                                          child: Icon(
                                            CupertinoIcons.minus,
                                            color: blue3F9D,
                                            size: 18,
                                          ),
                                        ),
                                      ),
                                      Text_Widget(
                                        text: value.counter.toString(),
                                        fontSize: font22,
                                        fontweight: wt500,
                                      ),
                                      InkWell(
                                        onTap: () {
                                          value.increment();
                                        },
                                        child: const CircleAvatar(
                                          radius: 15,
                                          backgroundColor: blueF3FF,
                                          child: Icon(
                                            CupertinoIcons.plus,
                                            color: blue3F9D,
                                            size: 18,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.only(bottom: 40),
              decoration: const BoxDecoration(color: whiteF4F4),
              child: Row(
                children: [
                  SecondaryButton_Widget(text: 'Cancel', onPressed: () {}),
                  sizedBoxWT10,
                  Expanded(
                    child: PrimaryButton_Widget(
                      text: "Create Order",
                      onPressed: () {
                        showConfirmationDialog(context);
                        //Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  void showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                " assets/images/Comfirm_Successfull-ezgif.com-gif-to-webp-converter.webp",
                scale: 7,
              ),
              const Text(
                'Confirmation',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              Text_Widget(
                text: 'Please Confirm Your Phone Order',
                fontSize: 11,
                fontweight: FontWeight.w400,
                color: grey5454,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 7),
              PrimaryButton_Widget(
                text: "Confirm",
                onPressed: () {
                  // callNext(className, context)
                },
              ),
            ],
          ),
          backgroundColor: whiteFFFF,
        );
      },
    );
  }
}
