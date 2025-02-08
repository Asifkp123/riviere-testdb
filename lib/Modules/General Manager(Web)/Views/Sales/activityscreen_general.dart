import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class ActivityscreenGeneral extends StatelessWidget {
  const ActivityscreenGeneral({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            children: [
              Container(
                height: 60,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                    color: Colors
                        .transparent, // Changed transparent to Colors.transparent
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: CupertinoColors.inactiveGray.withOpacity(0.34))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        back(context);
                      },
                      child: Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Color(
                                    0x14000000), // #00000014 in ARGB format
                                blurRadius: 16.0, // Similar to the blur effect
                                spreadRadius: 0.0, // No spread
                                offset:
                                    Offset(0, 0), // x and y offset (0px 0px)
                              ),
                            ],
                            shape: BoxShape.circle),
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          color: grey4F4F,
                          size: 16,
                        ),
                      ),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      flex: 3,
                      child: Text_Widget(
                        text: "Activity",
                        fontSize: 13,
                        fontweight: FontWeight.w600,
                        color: black1111,
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxHT10,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                width: width,
                height: height,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: CupertinoColors.inactiveGray.withOpacity(0.30),
                    width: 1,
                  ),
                ),
                child: SingleChildScrollView(
                  child:
                      Consumer<GeneralProvider>(builder: (context, val, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              width: 190,
                              decoration: BoxDecoration(
                                  color: Colors
                                      .white, // Background color of the container
                                  border:
                                      Border.all(color: greyEBEB, width: 1.0),
                                  borderRadius: BorderRadius.circular(12)),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: val.fromDateact != null
                                        ? DateFormat('dd-MM-yyyy')
                                            .format(val.fromDateact!)
                                        : 'From Date',
                                    fontSize: 14,
                                    fontweight: wt400,
                                    color: grey5454,
                                  ),
                                  InkWell(
                                    onTap: () {
                                      val.selectFromDateAct(context);
                                    },
                                    child: Icon(
                                      Icons.calendar_month,
                                      size: 20,
                                      color: black1111,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            sizedBoxWT8,
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              width: 190,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  border:
                                      Border.all(color: greyEBEB, width: 1.0),
                                  borderRadius: BorderRadius.circular(12)),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: val.toDateact != null
                                        ? DateFormat('dd-MM-yyyy')
                                            .format(val.toDateact!)
                                        : 'To Date',
                                    fontSize: 14,
                                    fontweight: wt400,
                                    color: grey5454,
                                  ),
                                  InkWell(
                                    onTap: () {
                                      val.selectToDateAct(context);
                                    },
                                    child: Icon(
                                      Icons.calendar_month,
                                      size: 20,
                                      color: black1111,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT15,
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: "Dissatisfied with delivery time",
                                fontSize: 14,
                                fontweight: FontWeight.w500,
                                color: black1111,
                              ),
                              sizedBoxHT5,
                              Text_Widget(
                                text: "01-07-2024  04:37 PM",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                              SizedBox(
                                height: 30,
                              ),
                              Text_Widget(
                                text:
                                    "Gated community / Building with no access",
                                fontSize: 14,
                                fontweight: FontWeight.w500,
                                color: black1111,
                              ),
                              sizedBoxHT5,
                              Text_Widget(
                                text: "01-07-2024  04:37 PM",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                              SizedBox(
                                height: 30,
                              ),
                              Text_Widget(
                                text: "Dissatisfied with delivery time",
                                fontSize: 14,
                                fontweight: FontWeight.w500,
                                color: black1111,
                              ),
                              sizedBoxHT5,
                              Text_Widget(
                                text: "01-07-2024  04:37 PM",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                              SizedBox(
                                height: 30,
                              ),
                              Text_Widget(
                                text:
                                    "Natural disaster or sever weather condition",
                                fontSize: 14,
                                fontweight: FontWeight.w500,
                                color: black1111,
                              ),
                              sizedBoxHT5,
                              Text_Widget(
                                text: "01-07-2024  04:37 PM",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                              SizedBox(
                                height: 30,
                              ),
                              Text_Widget(
                                text:
                                    "Gated community / Building with no access",
                                fontSize: 14,
                                fontweight: FontWeight.w500,
                                color: black1111,
                              ),
                              sizedBoxHT5,
                              Text_Widget(
                                text: "01-07-2024  04:37 PM",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
