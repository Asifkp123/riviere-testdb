import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/productWiseSalesReport_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/route_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/serviceAgreement_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/myColors.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/containerWidgets/circular_indicator_widget.dart';
import 'assignedToMe_Screen.dart';
import 'missing_excess_Adjustment_Screen.dart';

class SalesManagerHomeScreen extends StatelessWidget {
  const SalesManagerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: grey.withOpacity(0.1),
                      spreadRadius: 0,
                      blurRadius: 2,
                      offset: const Offset(0, 0),
                    ),
                  ],
                ),
                child: HorizontalCalendar(),
              ),
              SizedBox(
                height: 16,
              ),

              // Consumer<MainProvider>(
              //   builder: (context, provider, child) {
              //     return CircularPercentIndicator(
              //       radius: 100,
              //       lineWidth: 30,
              //       animation: true,
              //       arcType: ArcType.HALF,
              //       percent: provider.currentPercent, // Bind percentage here
              //       arcBackgroundColor: Colors.grey.withOpacity(0.3),
              //       startAngle: 270,
              //       circularStrokeCap: CircularStrokeCap.square,
              //       progressColor: Theme.of(context).primaryColor,
              //     );
              //   },
              // ),

              Consumer<MainProvider>(builder: (context, mainPro, _) {
                return Container(
                  width: width,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: blue3F9D,
                    image: DecorationImage(
                        image:
                            AssetImage("assets/images/sales_percentage_bg.png"),
                        fit: BoxFit.cover),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Header
                      InkWell(
                        onTap: () {
                          callNext(SalesManagerRouteScreen(), context);
                        },
                        child: SizedBox(
                          // height: height / 8,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: width / 4.7,
                                child: RichText(
                                    text: TextSpan(children: [
                                  TextSpan(
                                      text: "Today's \n",
                                      style: GoogleFonts.inter(
                                        color: whiteFFFF,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                      )),
                                  TextSpan(
                                      text: "Deliveries",
                                      style: GoogleFonts.inter(
                                        color: whiteFFFF,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14,
                                      )),
                                ])),
                              ),
                              SizedBox(
                                width: width / 2.6,
                                height: 100,
                                child: Stack(
                                  alignment: Alignment.bottomCenter,
                                  children: [
                                    CustomPaint(
                                      size: const Size(250, 150),
                                      painter: GaugePainter(mainPro
                                          .currentPercent), // 18% progress
                                    ),
                                    Text(
                                      "${mainPro.currentPercent.toStringAsFixed(0)}%", // Dynamic percentage text
                                      style: GoogleFonts.inter(
                                        color: Colors.white,
                                        fontSize: 25,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: width / 4.7,
                                child: RichText(
                                    text: TextSpan(children: [
                                  TextSpan(
                                      text: "16/11/2024\n",
                                      style: GoogleFonts.inter(
                                        color: whiteFFFF,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                      )),
                                  TextSpan(
                                      text: "Tuesday",
                                      style: GoogleFonts.inter(
                                        color: whiteFFFF,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14,
                                      )),
                                ])),
                              ),
                            ],
                          ),
                        ),
                      ), // Gauge
                      SizedBox(height: 5),
                      SizedBox(
                        width: width / 2.1,
                        child: Divider(
                          color: whiteF7F7,
                          height: 1,
                        ),
                      ),
                      SizedBox(height: 16),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: width / 4.4,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    SizedBox(
                                      height: 19,
                                    ),
                                    Image.asset(
                                      "assets/images/user-group.png",
                                      scale: 3.8,
                                    ),
                                    Image.asset(
                                      "assets/images/water-gallon.png",
                                      scale: 3.7,
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Text("Total",
                                        style: GoogleFonts.inter(
                                          color: greyDEDEDE,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 11,
                                        )),
                                    Text("430",
                                        style: GoogleFonts.inter(
                                          color: whiteFFFF,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 20,
                                        )),
                                    Text("2250",
                                        style: GoogleFonts.inter(
                                          color: whiteFFFF,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 15,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: width / 4,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Completed",
                                    style: GoogleFonts.inter(
                                      color: greyDEDEDE,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 11,
                                    )),
                                Text("130",
                                    style: GoogleFonts.inter(
                                      color: whiteFFFF,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 20,
                                    )),
                                Text("200",
                                    style: GoogleFonts.inter(
                                      color: whiteFFFF,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15,
                                    )),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: width / 4.5,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Pending",
                                    style: GoogleFonts.inter(
                                      color: greyDEDEDE,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 11,
                                    )),
                                Text("300",
                                    style: GoogleFonts.inter(
                                      color: whiteFFFF,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 20,
                                    )),
                                Text("2050",
                                    style: GoogleFonts.inter(
                                      color: whiteFFFF,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15,
                                    )),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          )
                        ],
                      ),

                      // Statistics
                    ],
                  ),
                );
              }),

              SizedBox(height: 16),

              Align(
                alignment: Alignment.centerLeft,
                child: Text("Today's Overview",
                    style: GoogleFonts.inter(
                      color: black1111,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    )),
              ),

              SizedBox(
                height: 16,
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 12,
                          width: 12,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: blueDBF3,
                              border: Border.all(
                                  color: black0000.withOpacity(0.04),
                                  width: 1)),
                        ),
                        SizedBox(
                          width: 3,
                        ),
                        Text("Total",
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ))
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 12,
                          width: 12,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: green34C7,
                          ),
                        ),
                        SizedBox(
                          width: 3,
                        ),
                        Text("Delivered",
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ))
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 12,
                          width: 12,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: blue32AD,
                          ),
                        ),
                        SizedBox(
                          width: 3,
                        ),
                        Text("Pending",
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ))
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 12,
                          width: 12,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: redFF3B30,
                          ),
                        ),
                        SizedBox(
                          width: 3,
                        ),
                        Text("Cancelled",
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ))
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(
                height: 12,
              ),

        Consumer<MainProvider>(
          builder: (context, provider, _) {
            return ListView.separated(
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(height: 10);
              },
              itemCount: provider.progressBars.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final progressBarItem = provider.progressBars[index];
                final iconDetails = [
                  ("assets/images/buildings.png", "Buildings", 4.0, null),
                  ("assets/images/user-group.png", "Customers", 3.8, blue2C3F),
                  ("assets/images/waterbottle.png", "Bottles", 4.0, null),
                  ("assets/images/orderbox.png", "Phone Orders", 4.0, null),
                  ("assets/images/petbottlesm.png", "Pet Bottles", 4.0, null)
                ];

                // Destructure iconDetails tuple
                final (iconPath, label, scale, color) = iconDetails[index];

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        children: [
                          Column(
                            children: [
                              Image.asset(
                                iconPath,
                                scale: scale,
                                color: color ?? blue3F9D,
                              ),
                              Text(
                                label,
                                style: GoogleFonts.inter(
                                  color: grey5454,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 9.5,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Stack(
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 22,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                    color: Colors.grey[300],
                                  ),
                                ),
                                Row(
                                  children: [
                                    _buildProgressSection(
                                      flex: progressBarItem.percentage1.toInt(),
                                      color: green34C7,
                                      borderRadius: BorderRadius.horizontal(
                                        left: Radius.circular(4),
                                        right: Radius.circular(
                                          progressBarItem.percentage2 == 0 &&
                                              progressBarItem.percentage3 == 0
                                              ? 4
                                              : 0,
                                        ),
                                      ),
                                      percentage: progressBarItem.percentage1,
                                    ),
                                    _buildProgressSection(
                                      flex: progressBarItem.percentage2.toInt(),
                                      color: redFF3B30,
                                      borderRadius: BorderRadius.zero,
                                      percentage: progressBarItem.percentage2,
                                    ),
                                    _buildProgressSection(
                                      flex: progressBarItem.percentage3.toInt(),
                                      color: blue32AD,
                                      borderRadius: BorderRadius.horizontal(
                                        right: Radius.circular(4),
                                        left: Radius.circular(
                                          progressBarItem.percentage1 == 0 &&
                                              progressBarItem.percentage2 == 0
                                              ? 4
                                              : 0,
                                        ),
                                      ),
                                      percentage: progressBarItem.percentage3,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: blueDBF3,
                            ),
                            child: Text(
                              "180",
                              style: GoogleFonts.inter(
                                color: black1111,
                                fontWeight: FontWeight.w500,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),

              SizedBox(
                height: 16,
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      callNext(AssignedToMeScreen(), context);
                    },
                    child: Container(
                      width: width / 2.25,
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 16),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(10)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/notePad.png",
                                scale: 3.6,
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Text("16",
                                  style: GoogleFonts.inter(
                                    color: black1111,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  )),
                            ],
                          ),
                          Text("Assigned to me",
                              style: GoogleFonts.inter(
                                color: grey5454,
                                fontWeight: FontWeight.w500,
                                fontSize: 10,
                              )),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      callNext(ServiceAgreementScreen(), context);
                    },
                    child: Container(
                      width: width / 2.25,
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 16),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(10)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/agreement.png",
                                scale: 3.6,
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Text("102",
                                  style: GoogleFonts.inter(
                                    color: black1111,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  )),
                            ],
                          ),
                          Text("Service Agreements",
                              style: GoogleFonts.inter(
                                color: grey5454,
                                fontWeight: FontWeight.w500,
                                fontSize: 9,
                              )),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(
                height: 16,
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      callNext(MissingExcessAdjustmentScreen(), context);
                    },
                    child: Container(
                      width: width / 2.25,
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 16),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(10)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/playlist_add_check.png",
                                scale: 3.6,
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Text("32",
                                  style: GoogleFonts.inter(
                                    color: black1111,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  )),
                            ],
                          ),
                          Text("Missing / Excess",
                              style: GoogleFonts.inter(
                                color: grey5454,
                                fontWeight: FontWeight.w500,
                                fontSize: 9,
                              )),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      callNext(ProductWiseSalesReportScreen(), context);
                    },
                    child: Container(
                      width: width / 2.25,
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 16),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(10)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/sales_Report.png",
                                scale: 3.8,
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Text("800 AED",
                                  style: GoogleFonts.inter(
                                    color: black1111,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  )),
                            ],
                          ),
                          Text("Product Wise Sales Report",
                              style: GoogleFonts.inter(
                                color: grey5454,
                                fontWeight: FontWeight.w500,
                                fontSize: 9,
                              )),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildProgressSection({
    required int flex,
    required Color color,
    required BorderRadius borderRadius,
    required double percentage,
  }) {
    return Expanded(
      flex: flex,
      child: Container(
        height: 22,
        decoration: BoxDecoration(
          color: color,
          borderRadius: borderRadius,
        ),
        child: percentage != 0
            ? Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 3),
            child: Text(
              "${percentage.toStringAsFixed(0)}",
              style: GoogleFonts.inter(
                color: whiteFFFF,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        )
            : SizedBox(),
      ),
    );
  }
}
