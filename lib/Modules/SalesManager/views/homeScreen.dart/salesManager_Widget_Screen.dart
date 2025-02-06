import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/salesManager_Alert_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/widgets/approvedFOCRequestsScreen.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/Route_Controllers.dart';

Widget MissingViewScreen(BuildContext context) {
  final provider = Provider.of<SalesManagerHomeScreenController>(
    context,
  );
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  List<String> routeHeads = [
    "Route 105",
    "Route 106",
    "Route 107",
    "Route 108",
    "Route 109",
  ];
  return Expanded(
    child: Column(
      children: [
        DatePickerButtons(),
        sizedBoxHT15,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: width / 2.25,
              padding: EdgeInsets.symmetric(horizontal: 9, vertical: 15),
              decoration: BoxDecoration(
                  color: blueDAEE, borderRadius: BorderRadius.circular(10)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/playlist.png",
                    scale: 4,
                    color: blue008E,
                  ),
                  SizedBox(
                    width: 6,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("20",
                          style: GoogleFonts.inter(
                            color: black1111,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          )),
                      Text("Total Missing Requests",
                          style: GoogleFonts.inter(
                            color: grey5454,
                            fontWeight: FontWeight.w500,
                            fontSize: 9,
                          )),
                    ],
                  )
                ],
              ),
            ),
            Container(
              width: width / 2.25,
              padding: EdgeInsets.symmetric(horizontal: 9, vertical: 15),
              decoration: BoxDecoration(
                  color: blueDAEE, borderRadius: BorderRadius.circular(10)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/playlist_add_check.png",
                    scale: 4,
                    color: blue008E,
                  ),
                  SizedBox(
                    width: 6,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("6",
                          style: GoogleFonts.inter(
                            color: black1111,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          )),
                      Text("Company Adjusted",
                          style: GoogleFonts.inter(
                            color: grey5454,
                            fontWeight: FontWeight.w500,
                            fontSize: 9,
                          )),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
        SizedBox(
          height: 24,
        ),
        Expanded(
          child: Consumer<MainProvider>(builder: (context, mainPro, child) {
            return ListView.separated(
                separatorBuilder: (BuildContext context, int index) {
                  return SizedBox(
                    height: 16,
                  );
                },
                itemCount: routeHeads.length,
                itemBuilder: (BuildContext context, int index) {
                  var item = routeHeads[index];
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: whiteFFFF,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Image.asset(
                                    "assets/images/routeimg.png",
                                    scale: 3.3,
                                    color: black0000,
                                  ),
                                  SizedBox(
                                    width: 4,
                                  ),
                                  Text(
                                    "$item",
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  )
                                ],
                              ),
                            ),
                            index == 0
                                ? SizedBox(
                                    child: RichText(
                                        text: TextSpan(children: [
                                    TextSpan(
                                        text: "60 AED",
                                        style: GoogleFonts.poppins(
                                          color: redFF3B30,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 13,
                                        )),
                                    TextSpan(
                                        text: " - ",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 13,
                                        )),
                                    TextSpan(
                                        text: "40 AED",
                                        style: GoogleFonts.poppins(
                                          color: green34C7,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 13,
                                        )),
                                    TextSpan(
                                        text: " = ",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 13,
                                        )),
                                    TextSpan(
                                        text: "20 AED",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 13,
                                        )),
                                  ])))
                                : Text(
                                    "40 AED",
                                    style: GoogleFonts.poppins(
                                      color: redFF3B30,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    ),
                                  )
                          ],
                        ),
                        SizedBox(
                          height: 8,
                        ),
                        Text("23/08/2025",
                            style: GoogleFonts.poppins(
                              color: grey5454,
                              fontWeight: FontWeight.w400,
                              fontSize: 13,
                            )),
                        SizedBox(
                          height: 8,
                        ),
                        Divider(
                          height: 0.04,
                          color: grey9B9B.withOpacity(0.4),
                        ),
                        SizedBox(
                          height: 8,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Filled Five Gallon Bottle",
                                style: GoogleFonts.poppins(
                                  color: black1111,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 13,
                                )),
                            SizedBox(
                              width: width / 3.8,
                              child: Consumer<RouteProvider>(
                                builder: (context1,value1,child) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          value1.decrementMissing(index);
                                        },
                                        child: CircleAvatar(
                                          radius: 14,
                                          backgroundColor: blueF3FF,
                                          child: Icon(
                                            CupertinoIcons.minus,
                                            color: blue2C3F,
                                            size: 17,
                                          ),
                                        ),
                                      ),
                                      Text_Widget(
                                        text: value1.valuesMissingCount[index].toString(),
                                        fontSize: 17,
                                        fontweight: wt500,
                                      ),
                                      InkWell(
                                        onTap: () {
                                          value1.incrementMissing(index);
                                          print("bottleCount");
                                          print(mainPro.bottleCount);
                                        },
                                        child: CircleAvatar(
                                          radius: 14,
                                          backgroundColor: blueF3FF,
                                          child: Icon(
                                            CupertinoIcons.plus,
                                            color: blue2C3F,
                                            size: 17,
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                }
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        provider.isSubmitButtonClickedList[index]
                            ? Container(
                                width: width,
                                padding: EdgeInsets.symmetric(vertical: 8),
                                decoration: BoxDecoration(
                                    color: blue008E.withOpacity(0.10),
                                    borderRadius: BorderRadius.circular(28)),
                                child: Center(
                                  child: Text(
                                    "Request Approved",
                                    style: GoogleFonts.poppins(
                                      color: blue2C3F,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              )
                            : InkWell(
                                onTap: () {
                                  provider.submitButtonClickk(index);
                                },
                                child: Container(
                                  width: width,
                                  padding: EdgeInsets.symmetric(vertical: 8),
                                  decoration: BoxDecoration(
                                      color: blue008E,
                                      borderRadius: BorderRadius.circular(28)),
                                  child: Center(
                                    child: Text(
                                      "Send Approval Request",
                                      style: GoogleFonts.poppins(
                                        color: whiteFFFF,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),
                              )
                      ],
                    ),
                  );
                });
          }),
        ),
      ],
    ),
  );
}

Widget ExcessViewScreen(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  List<String> routeHeads = [
    "Route 105",
    "Route 106",
    "Route 107",
  ];
  return Expanded(
    child: Consumer<MainProvider>(builder: (context, mainPro, child) {
      return Column(
        children: [
          DatePickerButtons(),
          sizedBoxHT5,
          Expanded(
            child: ListView.separated(
                separatorBuilder: (BuildContext context, int index) {
                  return SizedBox(
                    height: 16,
                  );
                },
                itemCount: routeHeads.length,
                itemBuilder: (BuildContext context, int index) {
                  var item = routeHeads[index];
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: whiteFFFF,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Image.asset(
                              "assets/images/routeimg.png",
                              scale: 3.3,
                              color: black0000,
                            ),
                            SizedBox(
                              width: 4,
                            ),
                            Text(
                              "$item",
                              style: GoogleFonts.poppins(
                                color: black1111,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 8,
                        ),
                        Text("23/08/2025",
                            style: GoogleFonts.poppins(
                              color: grey5454,
                              fontWeight: FontWeight.w400,
                              fontSize: 13,
                            )),
                        SizedBox(
                          height: 8,
                        ),
                        Divider(
                          height: 0.04,
                          color: grey9B9B.withOpacity(0.4),
                        ),
                        SizedBox(
                          height: 8,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Filled Five Gallon Bottle",
                                style: GoogleFonts.poppins(
                                  color: black1111,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 13,
                                )),
                            Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: Text("2",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                  )),
                            )
                          ],
                        ),
                      ],
                    ),
                  );
                }),
          ),
        ],
      );
    }),
  );
}
