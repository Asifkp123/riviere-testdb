import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class SplitAccount_showDialogue extends StatelessWidget {
  const SplitAccount_showDialogue({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteF7F7,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                sizedBoxWT220,
                Text_Widget(
                  text: "Split Account",
                  fontSize: font12,
                  fontweight: wt600,
                  color: black1111,
                ),
                sizedBoxWT150,
                Icon(
                  Icons.cancel,
                  color: whiteFFFF,
                  size: 25,
                )
              ],
            ),
            sizedBoxHT5,
            Column(
              children: [
                Row(
                  children: [
                    Text_Widget(
                      text: "Select Region",
                      fontSize: font10,
                      fontweight: wt400,
                      color: grey9B9B,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: width / 10,
                      height: height / 26,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        color: blue8ED0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            color: whiteFFFF,
                            size: 14,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Dubai",
                            fontSize: font10,
                            fontweight: wt400,
                            color: whiteFFFF,
                          )
                        ],
                      ),
                    ),
                    // sizedBoxWT5,
                    Container(
                      width: width / 10,
                      height: height / 26,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            color: grey5454,
                            size: 14,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Abu Dhabi",
                            fontSize: font10,
                            fontweight: wt400,
                            color: grey5454,
                          )
                        ],
                      ),
                    ),
                    Container(
                      width: width / 10,
                      height: height / 26,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            color: grey5454,
                            size: 14,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Al Ain",
                            fontSize: font10,
                            fontweight: wt400,
                            color: grey5454,
                          )
                        ],
                      ),
                    ),
                    Container(
                      width: width / 10,
                      height: height / 26,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            color: grey5454,
                            size: 14,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Sharjah",
                            fontSize: font10,
                            fontweight: wt400,
                            color: grey5454,
                          )
                        ],
                      ),
                    ),
                    Container(
                      width: width / 10,
                      height: height / 26,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            color: grey5454,
                            size: 14,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Ajman",
                            fontSize: font10,
                            fontweight: wt400,
                            color: grey5454,
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ],
            ),
            sizedBoxHT20,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text_Widget(
                          text: "Customer Name",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "Rahman Ali",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Mobile Number",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "+971-28765432",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "WhatsApp Number",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "+971-28765432",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Email",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "customer@gmail.com",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Location",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: "Dubai",
                            fontSize: font10,
                            fontweight: wt400,
                            color: blue8ED0,
                          ),
                          Image.asset("assets/mapButton.png"),
                        ],
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Street Name",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "Street Name",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Road Name",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "Road Name",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Landmark",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "Landmark",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                  ],
                ),
                sizedBoxWT25,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text_Widget(
                          text: "Building Name",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "Demo Building Name",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Route",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        sizedBoxWT20,
                        Text_Widget(
                          text: "Building Number",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        sizedBoxWT20,
                        Text_Widget(
                          text: "Floor",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: "Room Number",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 24,
                          width: width / 18,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "101 A",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 24,
                          width: width / 18,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "101 A",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 24,
                          width: width / 18,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "2",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 24,
                          width: width / 18,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "149",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        )
                      ],
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Currently Sahring With",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "Muhammed Faris KK",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Current Weekly Consumption",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "4",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Weekly Consumption",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        sizedBoxWT50,
                        Text_Widget(
                          text: "Bottle Prize",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 8.3,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "2",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 8.3,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "6.5 AED",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Number of Dispencer",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "District Name",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    sizedBoxHT25,
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.remove_circle,
                                color: red30000,
                                size: 15,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: "Do Not Disturb",
                                fontSize: font10,
                                fontweight: wt400,
                                color: black1111,
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.do_not_disturb_off_outlined,
                                color: blue3F9D,
                                size: 15,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Follow up Date",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: "05-07-2024",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          Icon(
                            Icons.calendar_month,
                            size: 15,
                            color: blue3F9D,
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Column(
              children: [
                sizedBoxHT10,
                Row(
                  children: [
                    Text_Widget(
                      text: "Remarks",
                      fontSize: font10,
                      fontweight: wt400,
                      color: grey9B9B,
                    ),
                  ],
                ),
                Container(
                  height: height / 23,
                  width: width / 1.92,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: "Preffered Delivery Time 8AM - 12PM",
                          fontSize: font10,
                          fontweight: wt400,
                          color: black1111,
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxHT25,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: height / 23,
                      width: width / 3.9,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: black0000.withAlpha(20),
                        ),
                      ),
                      child: Center(
                          child: Text_Widget(
                        text: "Cancel",
                        fontSize: font11,
                        fontweight: wt600,
                        color: blue3F9D,
                      )),
                    ),
                    Container(
                      height: height / 23,
                      width: width / 3.9,
                      decoration: BoxDecoration(
                        color: blue3F9D,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Center(
                          child: Text_Widget(
                        text: "Submit",
                        fontSize: font11,
                        fontweight: wt600,
                        color: whiteFFFF,
                      )),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
