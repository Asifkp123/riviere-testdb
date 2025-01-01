import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/containerWidgets/circular_indicator_widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/views/Routes/homeScreen/edit_salesExecutive_for_route.dart';
import '../../../SalesManager/views/SalesManScreen/Widgets/pendingdetailsCard_widget.dart';
import '../../../SalesManager/views/homeScreen.dart/route_Screen.dart';
import '../../controllers/admin_controllers.dart';

class RouteDetailScreenForAdmin extends StatelessWidget {
  RouteDetailScreenForAdmin({super.key});
  AdminController mainPro = AdminController();

  List<String> routeNumbers=["111","123","345","349"];

  List<String> productType = [
    'Building',
    'Customers',
    'Bottles',
    'Phone Orders',
    'PetBottles'
  ];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Container(
      margin: EdgeInsets.only(right: width/90),
      decoration: BoxDecoration(
        boxShadow: [BoxShadow(
          color: whiteEBEB,
          spreadRadius: 7,
          blurRadius: 10,
          offset: Offset(0, 1),)],
      ),
      child: Scaffold(
        backgroundColor: whiteFFFF,
        body:
        SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal:8.0,vertical: 16),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(onPressed: (){},
                      icon:Icon(CupertinoIcons.back), color: black0000,iconSize: width/60,),
                      Text_Widget(text: 'Route', fontSize: width/87,fontweight: wt500,),
               Spacer(),
               Container(
              decoration: BoxDecoration(
                borderRadius:   BorderRadius.circular(width /64),
                boxShadow: [BoxShadow(
                  color: whiteEBEB,
                  spreadRadius:-5,
                  blurRadius:1,
                  offset: Offset(1, -6),)],
              ),
              child: SearchBar_Widget(
                length: width /12,
                borderRadius: width /64,
                borderColor: grey9B9B,
                label: 'Search ',
                iconSize: width / 80,
                iconColor: grey8181,
                fontSize: width / 137,),
            ),
            SizedBox(width: width/120,)
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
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
                        child: const HorizontalCalendar(),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left:30),
                      child: SizedBox(
                        child: Column(

                          children: [
                            InkWell(
                              onTap: () => mainPro.selectFromDate(context),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                width: width / 10,
                                padding: EdgeInsets.all(width / 180),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(width / 160),
                                    border: Border.all(color: whiteEBEB)),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.calendar_month_outlined,
                                      color: black0000,
                                      size: width / 112,
                                    ),
                                    sizedBoxWT8,
                                    Flexible(
                                      child: mainPro.selectedFromDateMA != null
                                          ? Text(
                                        DateFormat('dd/MM/yyyy')
                                            .format(mainPro.selectedFromDateMA!),
                                        overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.poppins(
                                          fontSize: width / 137,
                                        ),
                                      )
                                          : Text("From Date",
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.poppins(
                                            color: grey5454,
                                            fontWeight: wt400,
                                            fontSize: width / 137,
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(height: height/60,),
                            InkWell(
                              onTap: () => mainPro.selectToDate(context),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                width: width / 10,
                                padding: EdgeInsets.all(width / 180),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(width / 160),
                                    border: Border.all(color: whiteEBEB)),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.calendar_month_outlined,
                                      color: black0000,
                                      size: width / 112,
                                    ),
                                    sizedBoxWT8,
                                    Flexible(
                                      child: mainPro.selectedToDateMA != null
                                          ? Text(
                                        DateFormat('dd/MM/yyyy')
                                            .format(mainPro.selectedToDateMA!),
                                        overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.poppins(
                                          fontSize: width / 137,
                                        ),
                                      )
                                          : Text("To Date",
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.poppins(
                                            color: grey5454,
                                            fontWeight: FontWeight.w400,
                                            fontSize: width / 137,
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],

                ),
                SizedBox(
                  height: height/2.2,
                  child: Row(
                    children: [
                      Expanded(
                        child: Consumer<MainProvider>(builder: (context, mainPro, _) {
                          return Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: blue3F9D,
                              image: const DecorationImage(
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
                                    callNext(const SalesManagerRouteScreen(), context);
                                  },
                                  child: SizedBox(
                                    // height: height / 8,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          //width: width / 4.7,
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
                                          //width: width / 4.7,
                                          child: RichText(
                                              text: TextSpan(children: [
                                                TextSpan(
                                                    text: "Region \n",
                                                    style: GoogleFonts.inter(
                                                      color: whiteFFFF,
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 14,
                                                    )),
                                                TextSpan(
                                                    text: "Dubai",
                                                    style: GoogleFonts.inter(
                                                      color: whiteFFFF,
                                                      fontWeight: FontWeight.w700,
                                                      fontSize: 14,
                                                    )),
                                              ])),
                                        ),
                                        SizedBox(
                                          //width: width / 4.7,
                                          child: RichText(
                                              text: TextSpan(children: [
                                                TextSpan(
                                                    text: "Region \n",
                                                    style: GoogleFonts.inter(
                                                      color: whiteFFFF,
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 14,
                                                    )),
                                                TextSpan(
                                                    text: "Dubai",
                                                    style: GoogleFonts.inter(
                                                      color: whiteFFFF,
                                                      fontWeight: FontWeight.w700,
                                                      fontSize: 14,
                                                    )),
                                              ])),
                                        ),
                                        SizedBox(
                                          //width: width / 4.7,
                                          child: RichText(
                                              text: TextSpan(children: [
                                                TextSpan(
                                                    text: "Route \n",
                                                    style: GoogleFonts.inter(
                                                      color: whiteFFFF,
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 14,
                                                    )),
                                                TextSpan(
                                                    text: "106",
                                                    style: GoogleFonts.inter(
                                                      color: whiteFFFF,
                                                      fontWeight: FontWeight.w700,
                                                      fontSize: 14,
                                                    )),
                                              ])),
                                        ),
                                        SizedBox(
                                         // width: width / 4.7,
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
                                ),
                                SizedBox(height: height/14,),

                                SizedBox(
                                  // width: width / 2.6,
                                  height: 100,
                                  child: Stack(
                                    alignment: Alignment.bottomCenter,
                                    children: [
                                      CustomPaint(
                                        size: const Size(240, 150),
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
                                ),// Gauge
                                const SizedBox(height: 5),
                                SizedBox(
                                 // width: width / 2.1,
                                  child: const Divider(
                                    color: whiteF7F7,
                                    height: 1,
                                    endIndent:100,
                                    indent:100,
                                  ),
                                ),
                                const SizedBox(height: 20),

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                   //   width: width / 4.4,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Column(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              const SizedBox(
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
                                          SizedBox(width: width/60,),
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
                                    SizedBox(width: width/40,),
                                    SizedBox(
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
                                    SizedBox(width: width/40,),
                                    SizedBox(
                                     // width: width / 4.5,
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
                                    const SizedBox(
                                      width: 10,
                                    )
                                  ],
                                ),

                                SizedBox(height: 20),

                                // Statistics
                              ],
                            ),
                          );
                        }),
                      ),

                      SizedBox(width: width/80,),



                      Expanded(child: Column(
                        children: [
                          const SizedBox(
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
                                    const SizedBox(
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
                              const SizedBox(
                                width: 10,
                              ),
                              SizedBox(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 12,
                                      width: 12,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: green34C7,
                                      ),
                                    ),
                                    const SizedBox(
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
                              const SizedBox(
                                width: 10,
                              ),
                              SizedBox(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 12,
                                      width: 12,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: blue32AD,
                                      ),
                                    ),
                                    const SizedBox(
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
                              const SizedBox(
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
                                        color: Colors.red[400],
                                      ),
                                    ),
                                    const SizedBox(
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

                          const SizedBox(
                            height: 12,
                          ),

                          Consumer<MainProvider>(
                            builder: (context, provider, _) {
                              return SizedBox(
                                child: ListView.separated(
                                  separatorBuilder: (BuildContext context, int index) {
                                    return const SizedBox(
                                      height: 10,
                                    );
                                  },
                                  itemCount: provider.progressBars.length,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    final progressBarItem = provider.progressBars[index];
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // Progress Bar for each item
                                        Container(
                                          width: width,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 10),
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(6),
                                              color: whiteFFFF),
                                          child: Row(
                                            children: [
                                              SizedBox(
                                                width: 53,
                                                child: Column(
                                                  children: [
                                                    index == 0
                                                        ? Image.asset(
                                                      "assets/images/buildings.png",
                                                      scale: 4,
                                                    )
                                                        : index == 1
                                                        ? Image.asset(
                                                      "assets/images/user-group.png",
                                                      color: blue2C3F,
                                                      scale: 3.8,
                                                    )
                                                        : index == 2
                                                        ? Image.asset(
                                                      "assets/images/waterbottle.png",
                                                      scale: 4,
                                                    )
                                                        : index == 3
                                                        ? Image.asset(
                                                      "assets/images/orderbox.png",
                                                      scale: 4,
                                                    )
                                                        : Image.asset(
                                                      "assets/images/petBottle.png",
                                                      scale: 4,
                                                    ),
                                                    Text(productType[index],
                                                        style: GoogleFonts.inter(
                                                          color: grey5454,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 9.5,
                                                        ))
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(
                                                width: 5,
                                              ),
                                              Expanded(
                                                flex: 78,
                                                child: Stack(
                                                  children: [
                                                    Container(
                                                      width: width / 1.5,
                                                      height: 22,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                        BorderRadius.circular(4),
                                                        color: Colors.grey[300],
                                                      ),
                                                    ),
                                                    Row(
                                                      children: [
                                                        // First Section
                                                        Expanded(
                                                          flex: progressBarItem.percentage1
                                                              .toInt(),
                                                          child: Container(
                                                            height: 22,
                                                            decoration: BoxDecoration(
                                                              color: green34C7,
                                                              borderRadius:
                                                              BorderRadius.horizontal(
                                                                left: const Radius.circular(
                                                                    4),
                                                                right: Radius.circular(
                                                                  progressBarItem.percentage2 ==
                                                                      0 &&
                                                                      progressBarItem
                                                                          .percentage3 ==
                                                                          0
                                                                      ? 4
                                                                      : 0,
                                                                ),
                                                              ),
                                                            ),
                                                            child: Align(
                                                              alignment:
                                                              Alignment.centerLeft,
                                                              child: progressBarItem
                                                                  .percentage1 !=
                                                                  0
                                                                  ? Padding(
                                                                padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    left: 3),
                                                                child: Text(
                                                                    "${progressBarItem.percentage1.toStringAsFixed(0)}",
                                                                    style: GoogleFonts
                                                                        .inter(
                                                                      color:
                                                                      whiteFFFF,
                                                                      fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                      fontSize: 14,
                                                                    )),
                                                              )
                                                                  : const SizedBox(),
                                                            ),
                                                          ),
                                                        ),
                                                        // Second Section
                                                        Expanded(
                                                          flex: progressBarItem.percentage2
                                                              .toInt(),
                                                          child: Container(
                                                            height: 22,
                                                            color: Colors.red.shade400,
                                                            child: Align(
                                                              alignment:
                                                              Alignment.centerLeft,
                                                              child: progressBarItem
                                                                  .percentage2 !=
                                                                  0
                                                                  ? Padding(
                                                                padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    left: 3),
                                                                child: Text(
                                                                    "${progressBarItem.percentage2.toStringAsFixed(0)}",
                                                                    style: GoogleFonts
                                                                        .inter(
                                                                      color:
                                                                      whiteFFFF,
                                                                      fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                      fontSize: 14,
                                                                    )),
                                                              )
                                                                  : const SizedBox(),
                                                            ),
                                                          ),
                                                        ),
                                                        // Third Section
                                                        Expanded(
                                                          flex: progressBarItem.percentage3
                                                              .toInt(),
                                                          child: Container(
                                                            height: 22,
                                                            decoration: BoxDecoration(
                                                              color: blue32AD,
                                                              borderRadius:
                                                              BorderRadius.horizontal(
                                                                right:
                                                                const Radius.circular(
                                                                    4),
                                                                left: Radius.circular(
                                                                  progressBarItem.percentage1 ==
                                                                      0 &&
                                                                      progressBarItem
                                                                          .percentage2 ==
                                                                          0
                                                                      ? 4
                                                                      : 0,
                                                                ),
                                                              ),
                                                            ),
                                                            child: Align(
                                                              alignment:
                                                              Alignment.centerLeft,
                                                              child: progressBarItem
                                                                  .percentage3 !=
                                                                  0
                                                                  ? Padding(
                                                                padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    left: 3),
                                                                child: Text(
                                                                    "${progressBarItem.percentage3.toStringAsFixed(0)}",
                                                                    style: GoogleFonts
                                                                        .inter(
                                                                      color:
                                                                      whiteFFFF,
                                                                      fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                      fontSize: 14,
                                                                    )),
                                                              )
                                                                  : const SizedBox(),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(
                                                width: 5,
                                              ),
                                              Container(
                                                // height: 10,
                                                padding: const EdgeInsets.symmetric(
                                                    horizontal: 8, vertical: 5),
                                                decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(5),
                                                    color: blueDBF3),
                                                child: Text("180",
                                                    style: GoogleFonts.inter(
                                                      color: black1111,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 12,
                                                    )),
                                              )
                                            ],
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              );
                            },
                          ),

                          const SizedBox(
                            height: 16,
                          ),

                        ],
                      ))
                    ],
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                        },
                        child: Container(
                          width: width / 2.25,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 12),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              border:Border.all(color: whiteEEEE),
                              borderRadius: BorderRadius.circular(10)),

                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/icons/2Persons.png",
                                scale: 2,
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(text: '18', fontSize: 16,fontweight: wt600,),
                                  Text_Widget(text: 'Tasks', fontSize: 10,fontweight: wt500,),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: width/100,),

                    Expanded(
                      child: InkWell(
                        onTap: () {
                        },
                        child: Container(
                          width: width / 2.25,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 13),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              border:Border.all(color: whiteEEEE),

                              borderRadius: BorderRadius.circular(10)),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/icons/1Person.png",
                                scale: 2,
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(text: '280', fontSize: 16,fontweight: wt600,),
                                  Text_Widget(text: 'Enquiries', fontSize: 10,fontweight: wt500,),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: width/100,),

                    Expanded(
                      child: InkWell(
                        onTap: () {
                        },
                        child: Container(
                          width: width / 2.25,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 13),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              border:Border.all(color: whiteEEEE),

                              borderRadius: BorderRadius.circular(10)),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/icons/documentSign.png",
                                color: blue3F9D,
                                scale:1.5,
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(text: '402', fontSize: 16,fontweight: wt600,),
                                  Text_Widget(text: 'Service Agreements', fontSize: 10,fontweight: wt500,),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: width/100,),

                    Expanded(
                      child: InkWell(
                        onTap: () {
                        },
                        child: Container(
                          width: width / 2.25,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 13),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              border:Border.all(color: whiteEEEE),

                              borderRadius: BorderRadius.circular(10)),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/icons/tickedList.png",
                                scale: 2,
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(text: '78', fontSize: 16,fontweight: wt600,),
                                  Text_Widget(text: 'Missing Adjustment', fontSize: 10,fontweight: wt500,),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: width/100,),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                        },
                        child: Container(
                          width: width / 2.25,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 13),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              border:Border.all(color: whiteEEEE),

                              borderRadius: BorderRadius.circular(10)),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/icons/lists.png",
                                scale: 2,
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(text: '1,200 AED', fontSize: 16,fontweight: wt600,),
                                  Text_Widget(text: 'Product Sales Report ', fontSize: 10,fontweight: wt500,),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                  ],
                ),


                Padding(
                  padding: const EdgeInsets.symmetric(vertical:15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(text: 'Sales Exicutive', fontSize: width/120),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: width/106,vertical: height/400),
                        decoration: BoxDecoration(
                          borderRadius:  BorderRadius.circular(width/64),
                          border: Border.all(color: blue3F9D)
                        ),
                        child: Row(
                           children: [
                             Icon(CupertinoIcons.add_circled,color: blue3F9D,size: width/128,),
                             SizedBox(width: width/384,),
                             Text_Widget(text: 'Add', fontSize: width/137,color: blue3F9D,)
                           ],
                        ),
                      )
                    ],
                  ),
                ),

                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        margin: EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                          border:Border.all(color: whiteEEEE),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 80,
                                   width: width / 12,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(17),
                                      image: DecorationImage(
                                        image: AssetImage("assets/images/Ahsan.png"),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: width/100,),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: "Ahsan Abdullah",
                                          fontSize: 14,
                                          fontweight: FontWeight.w500,
                                          color: black1111,
                                        ),
                                        SizedBox(width:width/192),
                                        Row(
                                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: "EMP ID ",
                                                          style: GoogleFonts.poppins(
                                                            fontSize: 10,
                                                            color: grey5454,
                                                            fontWeight: FontWeight.w400,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: "1030",
                                                          style: GoogleFonts.poppins(
                                                            fontSize: 12,
                                                            color: blue008E,
                                                            fontWeight: FontWeight.w600,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                          SizedBox(width:width/192),
                                                  const Text_Widget(
                                                    text: "055 7483347",
                                                    fontSize: 10,
                                                    fontweight: FontWeight.w400,
                                                    color: grey5454,
                                                  ),
                          SizedBox(width:width/192),
                                                  const Text_Widget(
                                                    text: "EID 784 9876 12345671",
                                                    fontSize: 10,
                                                    fontweight: FontWeight.w400,
                                                    color: grey5454,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            sizedBoxHT20,

                                          ],
                                        ),

                                      ],
                                    ),
                                  ),
                                  InkWell(
                                      onTap: () {
                                        callNext(EditSalesExecutiveForRoute(), context);
                                      },
                                      child:Container(
                                        padding: EdgeInsets.symmetric(horizontal: width/106,vertical: height/400),
                                        decoration: BoxDecoration(
                                            borderRadius:  BorderRadius.circular(width/64),
                                            color: blueF3FF
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(Icons.change_circle_outlined,color: blue3F9D,size: width/128,),
                                            SizedBox(width: width/384,),
                                            Text_Widget(text: 'Change', fontSize: width/137,color: blue3F9D,)
                                          ],
                                        ),
                                      )),

                                ],
                              ),

                              sizedBoxHT10,
                              Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        routeNumbers.length > 1
                                            ? Container(
                                          padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(26),
                                              bottomRight: Radius.circular(26),
                                            ),
                                            color: blueDBF3,
                                          ),
                                          child: Row(
                                            children: [
                                              const Text_Widget(
                                                text: "In charge Route",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: blue2C3F,
                                              ),
                                              sizedBoxWT5,

                                              SingleChildScrollView(
                                                scrollDirection: Axis.horizontal,
                                                child: Row(
                                                  children: [
                                                    ...routeNumbers.map((route) {
                                                      return Padding(
                                                        padding: const EdgeInsets.only(left: 5),
                                                        child: Container(
                                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                          decoration: BoxDecoration(
                                                            color: whiteFFFF,
                                                            borderRadius: BorderRadius.circular(18),
                                                          ),
                                                          child: Center(
                                                            child: Text_Widget(
                                                              text: route,
                                                              fontSize: 12,
                                                              fontweight: FontWeight.w400,
                                                              color: Colors.black,
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    }),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                            : Container(
                                          padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(26),
                                              bottomRight: Radius.circular(26),
                                            ),
                                            color: blueDBF3,
                                          ),
                                          child: Row(
                                            children: [
                                              const Text_Widget(
                                                text: "In charge Route",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: blue2C3F,
                                              ),
                                              sizedBoxWT5,
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius: BorderRadius.circular(18),
                                                ),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: routeNumbers[0],
                                                    fontSize: 12,
                                                    fontweight: FontWeight.w400,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxWT5,
                                      ],

                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Image.asset(
                                        'assets/whatsAppButton.png',
                                        scale: 2.8,
                                      ),
                                      SizedBox(width:width/192),
                                      Image.asset(
                                        'assets/callButton.png',
                                        scale: 2.8,
                                      ),
                                    ],
                                  ),
                                ],
                              )

                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: width/64,),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        margin: EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                          border:Border.all(color: whiteEEEE),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 80,
                                    width: width / 12,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(17),
                                      image: DecorationImage(
                                        image: AssetImage("assets/images/Ahsan.png"),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: width/100,),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: "Ahsan Abdullah",
                                          fontSize: 14,
                                          fontweight: FontWeight.w500,
                                          color: black1111,
                                        ),
                                        SizedBox(width:width/192),
                                        Row(
                                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: "EMP ID ",
                                                          style: GoogleFonts.poppins(
                                                            fontSize: 10,
                                                            color: grey5454,
                                                            fontWeight: FontWeight.w400,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: "1030",
                                                          style: GoogleFonts.poppins(
                                                            fontSize: 12,
                                                            color: blue008E,
                                                            fontWeight: FontWeight.w600,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(width:width/192),
                                                  const Text_Widget(
                                                    text: "055 7483347",
                                                    fontSize: 10,
                                                    fontweight: FontWeight.w400,
                                                    color: grey5454,
                                                  ),
                                                  SizedBox(width:width/192),
                                                  const Text_Widget(
                                                    text: "EID 784 9876 12345671",
                                                    fontSize: 10,
                                                    fontweight: FontWeight.w400,
                                                    color: grey5454,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            sizedBoxHT20,

                                          ],
                                        ),

                                      ],
                                    ),
                                  ),
                                  InkWell(
                                      onTap: () {
                                        callNext(EditSalesExecutiveForRoute(), context);
                                      },
                                      child:Container(
                                        padding: EdgeInsets.symmetric(horizontal: width/106,vertical: height/400),
                                        decoration: BoxDecoration(
                                            borderRadius:  BorderRadius.circular(width/64),
                                            color: blueF3FF
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(Icons.change_circle_outlined,color: blue3F9D,size: width/128,),
                                            SizedBox(width: width/384,),
                                            Text_Widget(text: 'Change', fontSize: width/137,color: blue3F9D,)
                                          ],
                                        ),
                                      )),

                                ],
                              ),

                              sizedBoxHT10,
                              Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        routeNumbers.length > 1
                                            ? Container(
                                          padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(26),
                                              bottomRight: Radius.circular(26),
                                            ),
                                            color: blueDBF3,
                                          ),
                                          child: Row(
                                            children: [
                                              const Text_Widget(
                                                text: "In charge Route",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: blue2C3F,
                                              ),
                                              sizedBoxWT5,

                                              SingleChildScrollView(
                                                scrollDirection: Axis.horizontal,
                                                child: Row(
                                                  children: [
                                                    ...routeNumbers.map((route) {
                                                      return Padding(
                                                        padding: const EdgeInsets.only(left: 5),
                                                        child: Container(
                                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                          decoration: BoxDecoration(
                                                            color: whiteFFFF,
                                                            borderRadius: BorderRadius.circular(18),
                                                          ),
                                                          child: Center(
                                                            child: Text_Widget(
                                                              text: route,
                                                              fontSize: 12,
                                                              fontweight: FontWeight.w400,
                                                              color: Colors.black,
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    }),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                            : Container(
                                          padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(26),
                                              bottomRight: Radius.circular(26),
                                            ),
                                            color: blueDBF3,
                                          ),
                                          child: Row(
                                            children: [
                                              const Text_Widget(
                                                text: "In charge Route",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: blue2C3F,
                                              ),
                                              sizedBoxWT5,
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius: BorderRadius.circular(18),
                                                ),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: routeNumbers[0],
                                                    fontSize: 12,
                                                    fontweight: FontWeight.w400,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxWT5,
                                      ],

                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Image.asset(
                                        'assets/whatsAppButton.png',
                                        scale: 2.8,
                                      ),
                                      SizedBox(width:width/192),
                                      Image.asset(
                                        'assets/callButton.png',
                                        scale: 2.8,
                                      ),
                                    ],
                                  ),
                                ],
                              )

                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(text: 'Salesmen', fontSize: width/120),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: width/106,vertical: height/400),
                      decoration: BoxDecoration(
                          borderRadius:  BorderRadius.circular(width/64),
                          border: Border.all(color: blue3F9D)
                      ),
                      child: Row(
                        children: [
                          Icon(CupertinoIcons.add_circled,color: blue3F9D,size: width/128,),
                          SizedBox(width: width/384,),
                          Text_Widget(text: 'Add', fontSize: width/137,color: blue3F9D,)
                        ],
                      ),
                    )
                  ],
                ),

                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        margin: EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                          border:Border.all(color: whiteEEEE),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 80,
                                    width: width / 12,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(17),
                                      image: DecorationImage(
                                        image: AssetImage("assets/images/Ahsan.png"),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: width/100,),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: "Ahsan Abdullah",
                                          fontSize: 14,
                                          fontweight: FontWeight.w500,
                                          color: black1111,
                                        ),
                                        SizedBox(width:width/192),
                                        Row(
                                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: "EMP ID ",
                                                          style: GoogleFonts.poppins(
                                                            fontSize: 10,
                                                            color: grey5454,
                                                            fontWeight: FontWeight.w400,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: "1030",
                                                          style: GoogleFonts.poppins(
                                                            fontSize: 12,
                                                            color: blue008E,
                                                            fontWeight: FontWeight.w600,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(width:width/192),
                                                  const Text_Widget(
                                                    text: "055 7483347",
                                                    fontSize: 10,
                                                    fontweight: FontWeight.w400,
                                                    color: grey5454,
                                                  ),
                                                  SizedBox(width:width/192),
                                                  const Text_Widget(
                                                    text: "EID 784 9876 12345671",
                                                    fontSize: 10,
                                                    fontweight: FontWeight.w400,
                                                    color: grey5454,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            sizedBoxHT20,

                                          ],
                                        ),

                                      ],
                                    ),
                                  ),
                                  InkWell(
                                      onTap: () {
                                        callNext(EditSalesExecutiveForRoute(), context);
                                      },
                                      child:Container(
                                        padding: EdgeInsets.symmetric(horizontal: width/106,vertical: height/400),
                                        decoration: BoxDecoration(
                                            borderRadius:  BorderRadius.circular(width/64),
                                            color: blueF3FF
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(Icons.change_circle_outlined,color: blue3F9D,size: width/128,),
                                            SizedBox(width: width/384,),
                                            Text_Widget(text: 'Change', fontSize: width/137,color: blue3F9D,)
                                          ],
                                        ),
                                      )),

                                ],
                              ),

                              sizedBoxHT10,
                              Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        routeNumbers.length > 1
                                            ? Container(
                                          padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(26),
                                              bottomRight: Radius.circular(26),
                                            ),
                                            color: blueDBF3,
                                          ),
                                          child: Row(
                                            children: [
                                              const Text_Widget(
                                                text: "In charge Route",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: blue2C3F,
                                              ),
                                              sizedBoxWT5,

                                              SingleChildScrollView(
                                                scrollDirection: Axis.horizontal,
                                                child: Row(
                                                  children: [
                                                    ...routeNumbers.map((route) {
                                                      return Padding(
                                                        padding: const EdgeInsets.only(left: 5),
                                                        child: Container(
                                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                          decoration: BoxDecoration(
                                                            color: whiteFFFF,
                                                            borderRadius: BorderRadius.circular(18),
                                                          ),
                                                          child: Center(
                                                            child: Text_Widget(
                                                              text: route,
                                                              fontSize: 12,
                                                              fontweight: FontWeight.w400,
                                                              color: Colors.black,
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    }),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                            : Container(
                                          padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(26),
                                              bottomRight: Radius.circular(26),
                                            ),
                                            color: blueDBF3,
                                          ),
                                          child: Row(
                                            children: [
                                              const Text_Widget(
                                                text: "In charge Route",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: blue2C3F,
                                              ),
                                              sizedBoxWT5,
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius: BorderRadius.circular(18),
                                                ),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: routeNumbers[0],
                                                    fontSize: 12,
                                                    fontweight: FontWeight.w400,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxWT5,
                                      ],

                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Image.asset(
                                        'assets/whatsAppButton.png',
                                        scale: 2.8,
                                      ),
                                      SizedBox(width:width/192),
                                      Image.asset(
                                        'assets/callButton.png',
                                        scale: 2.8,
                                      ),
                                    ],
                                  ),
                                ],
                              )

                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: width/64,),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        margin: EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                          border:Border.all(color: whiteEEEE),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 80,
                                    width: width / 12,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(17),
                                      image: DecorationImage(
                                        image: AssetImage("assets/images/Ahsan.png"),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: width/100,),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: "Ahsan Abdullah",
                                          fontSize: 14,
                                          fontweight: FontWeight.w500,
                                          color: black1111,
                                        ),
                                        SizedBox(width:width/192),
                                        Row(
                                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: "EMP ID ",
                                                          style: GoogleFonts.poppins(
                                                            fontSize: 10,
                                                            color: grey5454,
                                                            fontWeight: FontWeight.w400,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: "1030",
                                                          style: GoogleFonts.poppins(
                                                            fontSize: 12,
                                                            color: blue008E,
                                                            fontWeight: FontWeight.w600,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(width:width/192),
                                                  const Text_Widget(
                                                    text: "055 7483347",
                                                    fontSize: 10,
                                                    fontweight: FontWeight.w400,
                                                    color: grey5454,
                                                  ),
                                                  SizedBox(width:width/192),
                                                  const Text_Widget(
                                                    text: "EID 784 9876 12345671",
                                                    fontSize: 10,
                                                    fontweight: FontWeight.w400,
                                                    color: grey5454,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            sizedBoxHT20,

                                          ],
                                        ),

                                      ],
                                    ),
                                  ),
                                  InkWell(
                                      onTap: () {
                                        callNext(EditSalesExecutiveForRoute(), context);
                                      },
                                      child:Container(
                                        padding: EdgeInsets.symmetric(horizontal: width/106,vertical: height/400),
                                        decoration: BoxDecoration(
                                            borderRadius:  BorderRadius.circular(width/64),
                                            color: blueF3FF
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(Icons.change_circle_outlined,color: blue3F9D,size: width/128,),
                                            SizedBox(width: width/384,),
                                            Text_Widget(text: 'Change', fontSize: width/137,color: blue3F9D,)
                                          ],
                                        ),
                                      )),

                                ],
                              ),

                              sizedBoxHT10,
                              Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        routeNumbers.length > 1
                                            ? Container(
                                          padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(26),
                                              bottomRight: Radius.circular(26),
                                            ),
                                            color: blueDBF3,
                                          ),
                                          child: Row(
                                            children: [
                                              const Text_Widget(
                                                text: "In charge Route",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: blue2C3F,
                                              ),
                                              sizedBoxWT5,

                                              SingleChildScrollView(
                                                scrollDirection: Axis.horizontal,
                                                child: Row(
                                                  children: [
                                                    ...routeNumbers.map((route) {
                                                      return Padding(
                                                        padding: const EdgeInsets.only(left: 5),
                                                        child: Container(
                                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                          decoration: BoxDecoration(
                                                            color: whiteFFFF,
                                                            borderRadius: BorderRadius.circular(18),
                                                          ),
                                                          child: Center(
                                                            child: Text_Widget(
                                                              text: route,
                                                              fontSize: 12,
                                                              fontweight: FontWeight.w400,
                                                              color: Colors.black,
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    }),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                            : Container(
                                          padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(26),
                                              bottomRight: Radius.circular(26),
                                            ),
                                            color: blueDBF3,
                                          ),
                                          child: Row(
                                            children: [
                                              const Text_Widget(
                                                text: "In charge Route",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: blue2C3F,
                                              ),
                                              sizedBoxWT5,
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius: BorderRadius.circular(18),
                                                ),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: routeNumbers[0],
                                                    fontSize: 12,
                                                    fontweight: FontWeight.w400,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxWT5,
                                      ],

                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Image.asset(
                                        'assets/whatsAppButton.png',
                                        scale: 2.8,
                                      ),
                                      SizedBox(width:width/192),
                                      Image.asset(
                                        'assets/callButton.png',
                                        scale: 2.8,
                                      ),
                                    ],
                                  ),
                                ],
                              )

                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(text: 'Driver', fontSize: width/120),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: width/106,vertical: height/400),
                      decoration: BoxDecoration(
                          borderRadius:  BorderRadius.circular(width/64),
                          border: Border.all(color: blue3F9D)
                      ),
                      child: Row(
                        children: [
                          Icon(CupertinoIcons.add_circled,color: blue3F9D,size: width/128,),
                          SizedBox(width: width/384,),
                          Text_Widget(text: 'Add', fontSize: width/137,color: blue3F9D,)
                        ],
                      ),
                    )
                  ],
                ),

                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        margin: EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                          border:Border.all(color: whiteEEEE),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 80,
                                    width: width / 12,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(17),
                                      image: DecorationImage(
                                        image: AssetImage("assets/images/Ahsan.png"),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: width/100,),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: "Ahsan Abdullah",
                                          fontSize: 14,
                                          fontweight: FontWeight.w500,
                                          color: black1111,
                                        ),
                                        SizedBox(width:width/192),
                                        Row(
                                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: "EMP ID ",
                                                          style: GoogleFonts.poppins(
                                                            fontSize: 10,
                                                            color: grey5454,
                                                            fontWeight: FontWeight.w400,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: "1030",
                                                          style: GoogleFonts.poppins(
                                                            fontSize: 12,
                                                            color: blue008E,
                                                            fontWeight: FontWeight.w600,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(width:width/192),
                                                  const Text_Widget(
                                                    text: "055 7483347",
                                                    fontSize: 10,
                                                    fontweight: FontWeight.w400,
                                                    color: grey5454,
                                                  ),
                                                  SizedBox(width:width/192),
                                                  const Text_Widget(
                                                    text: "EID 784 9876 12345671",
                                                    fontSize: 10,
                                                    fontweight: FontWeight.w400,
                                                    color: grey5454,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            sizedBoxHT20,

                                          ],
                                        ),

                                      ],
                                    ),
                                  ),
                                  InkWell(
                                      onTap: () {
                                        callNext(EditSalesExecutiveForRoute(), context);
                                      },
                                      child:Container(
                                        padding: EdgeInsets.symmetric(horizontal: width/106,vertical: height/400),
                                        decoration: BoxDecoration(
                                            borderRadius:  BorderRadius.circular(width/64),
                                            color: blueF3FF
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(Icons.change_circle_outlined,color: blue3F9D,size: width/128,),
                                            SizedBox(width: width/384,),
                                            Text_Widget(text: 'Change', fontSize: width/137,color: blue3F9D,)
                                          ],
                                        ),
                                      )),

                                ],
                              ),

                              sizedBoxHT10,
                              Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        routeNumbers.length > 1
                                            ? Container(
                                          padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(26),
                                              bottomRight: Radius.circular(26),
                                            ),
                                            color: blueDBF3,
                                          ),
                                          child: Row(
                                            children: [
                                              const Text_Widget(
                                                text: "In charge Route",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: blue2C3F,
                                              ),
                                              sizedBoxWT5,

                                              SingleChildScrollView(
                                                scrollDirection: Axis.horizontal,
                                                child: Row(
                                                  children: [
                                                    ...routeNumbers.map((route) {
                                                      return Padding(
                                                        padding: const EdgeInsets.only(left: 5),
                                                        child: Container(
                                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                          decoration: BoxDecoration(
                                                            color: whiteFFFF,
                                                            borderRadius: BorderRadius.circular(18),
                                                          ),
                                                          child: Center(
                                                            child: Text_Widget(
                                                              text: route,
                                                              fontSize: 12,
                                                              fontweight: FontWeight.w400,
                                                              color: Colors.black,
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    }),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                            : Container(
                                          padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(26),
                                              bottomRight: Radius.circular(26),
                                            ),
                                            color: blueDBF3,
                                          ),
                                          child: Row(
                                            children: [
                                              const Text_Widget(
                                                text: "In charge Route",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: blue2C3F,
                                              ),
                                              sizedBoxWT5,
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius: BorderRadius.circular(18),
                                                ),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: routeNumbers[0],
                                                    fontSize: 12,
                                                    fontweight: FontWeight.w400,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxWT5,
                                      ],

                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Image.asset(
                                        'assets/whatsAppButton.png',
                                        scale: 2.8,
                                      ),
                                      SizedBox(width:width/192),
                                      Image.asset(
                                        'assets/callButton.png',
                                        scale: 2.8,
                                      ),
                                    ],
                                  ),
                                ],
                              )

                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: width/64,),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        margin: EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                          border:Border.all(color: whiteEEEE),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 80,
                                    width: width / 12,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(17),
                                      image: DecorationImage(
                                        image: AssetImage("assets/images/Ahsan.png"),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: width/100,),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: "Ahsan Abdullah",
                                          fontSize: 14,
                                          fontweight: FontWeight.w500,
                                          color: black1111,
                                        ),
                                        SizedBox(width:width/192),
                                        Row(
                                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: "EMP ID ",
                                                          style: GoogleFonts.poppins(
                                                            fontSize: 10,
                                                            color: grey5454,
                                                            fontWeight: FontWeight.w400,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: "1030",
                                                          style: GoogleFonts.poppins(
                                                            fontSize: 12,
                                                            color: blue008E,
                                                            fontWeight: FontWeight.w600,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(width:width/192),
                                                  const Text_Widget(
                                                    text: "055 7483347",
                                                    fontSize: 10,
                                                    fontweight: FontWeight.w400,
                                                    color: grey5454,
                                                  ),
                                                  SizedBox(width:width/192),
                                                  const Text_Widget(
                                                    text: "EID 784 9876 12345671",
                                                    fontSize: 10,
                                                    fontweight: FontWeight.w400,
                                                    color: grey5454,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            sizedBoxHT20,

                                          ],
                                        ),

                                      ],
                                    ),
                                  ),
                                  InkWell(
                                      onTap: () {
                                        callNext(EditSalesExecutiveForRoute(), context);
                                      },
                                      child:Container(
                                        padding: EdgeInsets.symmetric(horizontal: width/106,vertical: height/400),
                                        decoration: BoxDecoration(
                                            borderRadius:  BorderRadius.circular(width/64),
                                            color: blueF3FF
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(Icons.change_circle_outlined,color: blue3F9D,size: width/128,),
                                            SizedBox(width: width/384,),
                                            Text_Widget(text: 'Change', fontSize: width/137,color: blue3F9D,)
                                          ],
                                        ),
                                      )),

                                ],
                              ),

                              sizedBoxHT10,
                              Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        routeNumbers.length > 1
                                            ? Container(
                                          padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(26),
                                              bottomRight: Radius.circular(26),
                                            ),
                                            color: blueDBF3,
                                          ),
                                          child: Row(
                                            children: [
                                              const Text_Widget(
                                                text: "In charge Route",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: blue2C3F,
                                              ),
                                              sizedBoxWT5,

                                              SingleChildScrollView(
                                                scrollDirection: Axis.horizontal,
                                                child: Row(
                                                  children: [
                                                    ...routeNumbers.map((route) {
                                                      return Padding(
                                                        padding: const EdgeInsets.only(left: 5),
                                                        child: Container(
                                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                          decoration: BoxDecoration(
                                                            color: whiteFFFF,
                                                            borderRadius: BorderRadius.circular(18),
                                                          ),
                                                          child: Center(
                                                            child: Text_Widget(
                                                              text: route,
                                                              fontSize: 12,
                                                              fontweight: FontWeight.w400,
                                                              color: Colors.black,
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    }),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                            : Container(
                                          padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(26),
                                              bottomRight: Radius.circular(26),
                                            ),
                                            color: blueDBF3,
                                          ),
                                          child: Row(
                                            children: [
                                              const Text_Widget(
                                                text: "In charge Route",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: blue2C3F,
                                              ),
                                              sizedBoxWT5,
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius: BorderRadius.circular(18),
                                                ),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: routeNumbers[0],
                                                    fontSize: 12,
                                                    fontweight: FontWeight.w400,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxWT5,
                                      ],

                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Image.asset(
                                        'assets/whatsAppButton.png',
                                        scale: 2.8,
                                      ),
                                      SizedBox(width:width/192),
                                      Image.asset(
                                        'assets/callButton.png',
                                        scale: 2.8,
                                      ),
                                    ],
                                  ),
                                ],
                              )

                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(child: Text_Widget(text: 'building', fontSize: width/120)),
                    Expanded(child:Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: width/106,vertical: height/400),
                          decoration: BoxDecoration(
                              borderRadius:  BorderRadius.circular(width/64),
                              border: Border.all(color: blue3F9D)
                          ),
                          child: Row(
                            children: [
                              Icon(CupertinoIcons.add_circled,color: blue3F9D,size: width/128,),
                              SizedBox(width: width/384,),
                              Text_Widget(text: 'Add Building', fontSize: width/137,color: blue3F9D,)
                            ],
                          ),
                        ),
                        SizedBox(width:width/80),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: width/106,vertical: height/400),
                          decoration: BoxDecoration(
                              borderRadius:  BorderRadius.circular(width/64),
                              border: Border.all(color: blue3F9D)
                          ),
                          child: Row(
                            children: [
                              Icon(CupertinoIcons.add_circled,color: blue3F9D,size: width/128,),
                              SizedBox(width: width/384,),
                              Text_Widget(text: 'Add', fontSize: width/137,color: blue3F9D,)
                            ],
                          ),
                        )
                      ],
                    ),)
                  ],
                ),
                SizedBox(height:height/50),

                _buildBuildingContainers(context),

                ListView.builder(
                    shrinkWrap: true,
                    itemCount: 2,
                    itemBuilder: (context, i) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Container(
                          child:
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.all(width / 160),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(width / 106.66),
                                      border: Border.all(color: whiteEBEB)),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width:200,
                                        padding: EdgeInsets.symmetric(horizontal: width/240,vertical: height/236),
                                        decoration: BoxDecoration(
                                            color: blueF3FF,
                                            borderRadius: BorderRadius.circular(width / 106.66),
                                            border: Border.all(color: whiteEBEB)),

                                        child:Row(
                                          children: [
                                            Icon(CupertinoIcons.person,color: blue3F9D,size: width/192),
                                            SizedBox(width: width/192,),
                                            Text_Widget(text: 'Residence Costumer', fontSize: width/192,color: blue3F9D)
                                          ],
                                        ) ,

                                      ),
                                      SizedBox(height: height/94,),
                                      Row(
                                        children: [
                                          Image(image: AssetImage(
                                              'assets/icons/person2_Icon.png'),
                                            width: width / 106.66,),
                                          SizedBox(width: width / 192,),
                                          Text_Widget(text: 'Muhammed Irfan',
                                            fontSize: width / 137.14,
                                            fontweight: wt500,)
                                        ],
                                      ),
                                      SizedBox(height: height / 75,),
                                      Row(
                                        children: [
                                          Icon(CupertinoIcons.building_2_fill,
                                            color: black0000, size: width / 106.66,),
                                          SizedBox(width: width / 192,),
                                          Text_Widget(text: 'Shadiya Buliding - 101 A',
                                            fontSize: width / 137.14,
                                            fontweight: wt500,),
                                        ],
                                      ),
                                      SizedBox(height: height / 75,),

                                      Row(
                                        children: [
                                          Icon(Icons.phone_outlined, color: black0000,
                                            size: width / 106.66,),
                                          SizedBox(width: width / 192,),
                                          Text_Widget(text: '055 748 3347',
                                            fontSize: width / 137.14,
                                            fontweight: wt500,),
                                        ],
                                      ),
                                      SizedBox(height: height / 75,),

                                      Row(
                                        children: [
                                          SizedBox(
                                            child: Row(
                                              children: [
                                                // Image(image: AssetImage(
                                                //     'assets/icons/idIcon.png'),
                                                //   width: width / 200,),
                                                SizedBox(width: width / 192,),
                                                Text_Widget(text: 'ID987654',
                                                  fontSize: width / 137.14,
                                                  fontweight: wt500,)
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: width / 80,),
                                          SizedBox(
                                            child: Row(
                                              children: [
                                                // Image(image: AssetImage(
                                                //     'assets/icons/img.png'),
                                                //   width: width / 200,),
                                                SizedBox(width: width / 192,),
                                                Text_Widget(text: '6.5 AED',
                                                  fontSize: width / 137.14,
                                                  fontweight: wt500,),
                                              ],
                                            ),
                                          ),

                                          SizedBox(
                                            child:
                                            Row(
                                              children: [

                                                // Row(
                                                //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                //   children: [
                                                //     Image.asset(
                                                //       'assets/mapButton.png',
                                                //       scale: 2.8,
                                                //     ),
                                                //     sizedBoxWT5,
                                                //     Image.asset(
                                                //       'assets/whatsAppButton.png',
                                                //       scale: 2.8,
                                                //     ),
                                                //     sizedBoxWT5,
                                                //     Image.asset(
                                                //       'assets/callButton.png',
                                                //       scale: 2.8,
                                                //     ),
                                                //   ],
                                                // ),
                                              ],
                                            ),
                                          )

                                        ],
                                      ),

                                      SizedBox(height: height / 75,),
                                      Row(
                                        children: [
                                          SizedBox(
                                            child: Row(
                                              children: [
                                                Image(image: AssetImage(
                                                    'assets/icons/bottleOutlined.png'),
                                                  width: width / 200,),
                                                SizedBox(width: width / 192,),
                                                Text_Widget(text: '2',
                                                  fontSize: width / 137.14,
                                                  fontweight: wt500,)
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: width / 80,),
                                          SizedBox(
                                            child: Row(
                                              children: [
                                                Icon(CupertinoIcons.square_stack_3d_up,
                                                  color: black0000,
                                                  size: width / 106.66,),
                                                SizedBox(width: width / 192,),
                                                Text_Widget(text: '5',
                                                  fontSize: width / 137.14,
                                                  fontweight: wt500,)
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: width / 80,),

                                          SizedBox(
                                            child: Row(
                                              children: [
                                                Icon(
                                                  Icons.bed_outlined, color: black0000,
                                                  size: width / 106.66,),
                                                SizedBox(width: width / 192,),
                                                Text_Widget(text: '306',
                                                  fontSize: width / 137.14,
                                                  fontweight: wt500,)
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: width / 80,),

                                          SizedBox(
                                            child: Row(
                                              children: [
                                                Image(image: AssetImage(
                                                    'assets/icons/location.png'),
                                                  width: width / 106.66,),
                                                SizedBox(width: width / 192,),
                                                Text_Widget(text: 'Ajman',
                                                  fontSize: width / 137.14,
                                                  fontweight: wt500,)
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: width / 80,),

                                          SizedBox(
                                            child: Row(
                                              children: [
                                                Image(image: AssetImage(
                                                    'assets/icons/route-03New.png'),
                                                  color: black0000,
                                                  width: width / 106.66,),
                                                SizedBox(width: width / 192,),
                                                Text_Widget(text: '2',
                                                  fontSize: width / 137.14,
                                                  fontweight: wt500,)
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: width / 80,),
                                          Spacer(),
                                          Text_Widget(text: '05-07-2024',
                                            fontSize: width / 137.14,
                                            fontweight: wt500,)

                                        ],
                                      ),
                                    ],
                                  ),

                                ),
                              ),
                              SizedBox(width: width / 48,),
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.all(width / 160),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(width / 106.66),
                                      border: Border.all(color: whiteEBEB)),
                                  child: Column(
                                     crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width:200,
                                        padding: EdgeInsets.symmetric(horizontal: width/240,vertical: height/236),
                                        decoration: BoxDecoration(
                                            color: blueF3FF,
                                            borderRadius: BorderRadius.circular(width / 106.66),
                                            border: Border.all(color: whiteEBEB)),

                                        child:Row(
                                          children: [
                                            Icon(CupertinoIcons.person,color: blue3F9D,size: width/192),
                                            SizedBox(width: width/192,),
                                            Text_Widget(text: 'Residence Costumer', fontSize: width/192,color: blue3F9D)
                                          ],
                                        ) ,

                                      ),
                                      SizedBox(height: height/94,),
                                      Row(
                                        children: [
                                          Image(image: AssetImage(
                                              'assets/icons/person2_Icon.png'),
                                            width: width / 106.66,),
                                          SizedBox(width: width / 192,),
                                          Text_Widget(text: 'Muhammed Irfan',
                                            fontSize: width / 137.14,
                                            fontweight: wt500,)
                                        ],
                                      ),
                                      SizedBox(height: height / 75,),
                                      Row(
                                        children: [
                                          Icon(CupertinoIcons.building_2_fill,
                                            color: black0000, size: width / 106.66,),
                                          SizedBox(width: width / 192,),
                                          Text_Widget(text: 'Shadiya Buliding - 101 A',
                                            fontSize: width / 137.14,
                                            fontweight: wt500,),
                                        ],
                                      ),
                                      SizedBox(height: height / 75,),

                                      Row(
                                        children: [
                                          Icon(Icons.phone_outlined, color: black0000,
                                            size: width / 106.66,),
                                          SizedBox(width: width / 192,),
                                          Text_Widget(text: '055 748 3347',
                                            fontSize: width / 137.14,
                                            fontweight: wt500,),
                                        ],
                                      ),
                                      SizedBox(height: height / 75,),

                                      Row(
                                        children: [
                                          SizedBox(
                                            child: Row(
                                              children: [
                                                // Image(image: AssetImage(
                                                //     'assets/icons/idIcon.png'),
                                                //   width: width / 200,),
                                                SizedBox(width: width / 192,),
                                                Text_Widget(text: 'ID987654',
                                                  fontSize: width / 137.14,
                                                  fontweight: wt500,)
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: width / 80,),
                                          SizedBox(
                                            child: Row(
                                              children: [
                                                // Image(image: AssetImage(
                                                //     'assets/icons/img.png'),
                                                //   width: width / 200,),
                                                SizedBox(width: width / 192,),
                                                Text_Widget(text: '6.5 AED',
                                                  fontSize: width / 137.14,
                                                  fontweight: wt500,),
                                              ],
                                            ),
                                          ),

                                          SizedBox(
                                            child:
                                            Row(
                                              children: [

                                                // Row(
                                                //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                //   children: [
                                                //     Image.asset(
                                                //       'assets/mapButton.png',
                                                //       scale: 2.8,
                                                //     ),
                                                //     sizedBoxWT5,
                                                //     Image.asset(
                                                //       'assets/whatsAppButton.png',
                                                //       scale: 2.8,
                                                //     ),
                                                //     sizedBoxWT5,
                                                //     Image.asset(
                                                //       'assets/callButton.png',
                                                //       scale: 2.8,
                                                //     ),
                                                //   ],
                                                // ),
                                              ],
                                            ),
                                          )

                                        ],
                                      ),

                                      SizedBox(height: height / 75,),
                                      Row(
                                        children: [
                                          SizedBox(
                                            child: Row(
                                              children: [
                                                Image(image: AssetImage(
                                                    'assets/icons/bottleOutlined.png'),
                                                  width: width / 200,),
                                                SizedBox(width: width / 192,),
                                                Text_Widget(text: '2',
                                                  fontSize: width / 137.14,
                                                  fontweight: wt500,)
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: width / 80,),
                                          SizedBox(
                                            child: Row(
                                              children: [
                                                Icon(CupertinoIcons.square_stack_3d_up,
                                                  color: black0000,
                                                  size: width / 106.66,),
                                                SizedBox(width: width / 192,),
                                                Text_Widget(text: '5',
                                                  fontSize: width / 137.14,
                                                  fontweight: wt500,)
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: width / 80,),

                                          SizedBox(
                                            child: Row(
                                              children: [
                                                Icon(
                                                  Icons.bed_outlined, color: black0000,
                                                  size: width / 106.66,),
                                                SizedBox(width: width / 192,),
                                                Text_Widget(text: '306',
                                                  fontSize: width / 137.14,
                                                  fontweight: wt500,)
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: width / 80,),

                                          SizedBox(
                                            child: Row(
                                              children: [
                                                Image(image: AssetImage(
                                                    'assets/icons/location.png'),
                                                  width: width / 106.66,),
                                                SizedBox(width: width / 192,),
                                                Text_Widget(text: 'Ajman',
                                                  fontSize: width / 137.14,
                                                  fontweight: wt500,)
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: width / 80,),

                                          SizedBox(
                                            child: Row(
                                              children: [
                                                Image(image: AssetImage(
                                                    'assets/icons/route-03New.png'),
                                                  color: black0000,
                                                  width: width / 106.66,),
                                                SizedBox(width: width / 192,),
                                                Text_Widget(text: '2',
                                                  fontSize: width / 137.14,
                                                  fontweight: wt500,)
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: width / 80,),
                                          Spacer(),
                                          Text_Widget(text: '05-07-2024',
                                            fontSize: width / 137.14,
                                            fontweight: wt500,)

                                        ],
                                      ),
                                    ],
                                  ),

                                ),
                              )
                            ],
                          ),),
                      );
                    }
                ),



              ],
            ),
          ),
        ),



      ),
    );

  }

  Widget _buildBuildingContainers(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: PendingDetailsCardWidget(
            showFloorToggleButton: true,
            showDeliveryButton: true,
            bottleCount: '100',
            locationName: '109 A - SHADIYA STC BUILDING',
            shareToDriveButtonName: 'Change Day or Route',
          ),
        ),
        Expanded(
          child: PendingDetailsCardWidget(
            showFloorToggleButton: true,
            showDeliveryButton: true,
            bottleCount: '100',
            locationName: '109 A - SHADIYA STC BUILDING',
            shareToDriveButtonName: 'Change Day or Route',
          ),
        ),
      ],
    );
  }
}
