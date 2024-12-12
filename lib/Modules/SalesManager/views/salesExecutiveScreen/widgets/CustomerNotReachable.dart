import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CustomerNotReachable extends StatelessWidget {
  const CustomerNotReachable({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              padding: const EdgeInsets.only(left: 12, top: 4),
              height: height / 17.5,
              width: width / 2.2,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: whiteFFFF,
              ),
              // child: CalendarTextfield_Widget(
              //   label: '22-08-2024',
              //   iconColor: black0000,
              // ),
              child: Row(
                children: [
                  Icon(
                    Icons.calendar_month_outlined,
                    color: grey5454,
                  ),
                  sizedBoxWT10,
                  Text_Widget(
                    text: "22-08-2024",
                    fontSize: font14,
                    color: grey5454,
                    fontweight: wt400,
                  )
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.only(left: 12, top: 4),
              height: height / 17.5,
              width: width / 2.2,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: whiteFFFF,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.calendar_month_outlined,
                    color: grey5454,
                  ),
                  sizedBoxWT10,
                  Text_Widget(
                    text: "22-08-2024",
                    fontSize: font14,
                    color: grey5454,
                    fontweight: wt400,
                  )
                ],
              ),
            ),
          ],
        ),
        sizedBoxHT10,
        ListView.builder(
          shrinkWrap: true,
          itemCount: 3,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () {},
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                      sizedBoxHT8,
                      Container(
                        width: width / 3,
                        height: height / 38,
                        decoration: BoxDecoration(
                          color: redD8D8,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Center(
                          child: Text_Widget(
                            text: "Call Is Not Answered",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black0000,
                          ),
                        ),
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
                                      borderRadius: BorderRadius.circular(15)),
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
                                  child: Row(
                                    // crossAxisAlignment:
                                    // CrossAxisAlignment.start,
                                    children: [
                                      Image.asset(
                                        "assets/icons/person2_Icon.png",
                                        scale: 2.8,
                                      ),
                                      sizedBoxWT10,
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                              text: 'customer Name',
                                              color: black0000,
                                              fontweight: wt500,
                                              fontSize: font14),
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
                                      sizedBoxWT20,
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              print('map Button clicked');
                                            },
                                            child: Image.asset(
                                              'assets/mapButton.png',
                                              scale: 4,
                                            ),
                                          ),
                                          sizedBoxWT5,
                                          InkWell(
                                            onTap: () {
                                              print('whatapp Button clicked');
                                            },
                                            child: Image.asset(
                                              'assets/whatsAppButton.png',
                                              scale: 4,
                                            ),
                                          ),
                                          sizedBoxWT5,
                                          InkWell(
                                            onTap: () {
                                              print('call Button clicked');
                                            },
                                            child: Image.asset(
                                              'assets/callButton.png',
                                              scale: 4,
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
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5, horizontal: 6),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(42),
                                            color: whiteFFFF,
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
                                          width: 5,
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5, horizontal: 8),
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
                                      Icons.arrow_forward_ios_rounded,
                                      color: blue2C3F,
                                      size: 15,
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
              ),
            );
          },
        )
      ],
    );
  }
}
