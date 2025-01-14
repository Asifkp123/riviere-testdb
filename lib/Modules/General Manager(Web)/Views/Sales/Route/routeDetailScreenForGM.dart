import 'package:riviere/Modules/General%20Manager(Web)/Controllers/salesControllerGM.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/showDialog/addSalesExecutiveDialogGM.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/edit_salesExecutive_for_route.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../../Widgets/containerWidgets/circular_indicator_widget.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../SalesManager/views/Routes/Addsalesman_FoRoute.dart';
import '../../../../SalesManager/views/SalesManScreen/Widgets/pendingdetailsCard_widget.dart';
import '../../../Controllers/dashboardScreenControllerForGM.dart';
import '../../../Widgets/pendingDetailsCardGM.dart';
import 'addDriverScreenGM.dart';
import 'addSalesExecutiveScreenGM.dart';
import 'addSalesmanScreenGM.dart';
import 'buildSettingsScreenGM.dart';

class RouteDetailScreenForGM extends StatelessWidget {
  RouteDetailScreenForGM({super.key});
  GeneralController mainPro = GeneralController();

  List<String> routeNumbers = ["111", "123", "345", "349"];

  List<String> productType = [
    'Building',
    'Customers',
    'Bottles',
    'Phone Orders',
    'PetBottles'
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForGM>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Container(
      margin: EdgeInsets.only(right: width / 90),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: whiteEBEB,
            spreadRadius: 7,
            blurRadius: 10,
            offset: Offset(0, 1),
          )
        ],
      ),
      child: Scaffold(
        backgroundColor: whiteFFFF,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16),
            child: Column(
              children: [
                /// for route navigation
                sizedBoxHT16,
                Container(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 13),
                    child: Container(
                      height: 72,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: CupertinoColors.inactiveGray
                                  .withOpacity(0.34))),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {
                              provider.backToPreviousScreen();
                            },
                            child: Container(
                              height: 30,
                              width: 30,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(
                                      color: CupertinoColors.inactiveGray
                                          .withOpacity(0.34)),
                                  shape: BoxShape.circle),
                              child: Icon(
                                Icons.arrow_back_ios_new,
                                color: grey4F4F,
                                size: 16,
                              ),
                            ),
                          ),
                          sizedBoxWT15,
                          Text_Widget(
                            text: "Route",
                            fontSize: 18,
                            fontweight: FontWeight.w500,
                            color: black1111,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Container(
                  margin: EdgeInsets.symmetric(horizontal: 13, vertical: 10),
                  decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: whiteEBEB)),
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.only(
                                      left: 10, right: 10, bottom: 10),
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

                              ///for fromdate
                              Padding(
                                padding: const EdgeInsets.only(left: 30),
                                child: SizedBox(
                                  child: Column(
                                    children: [
                                      InkWell(
                                        onTap: () =>
                                            mainPro.selectFromDate(context),
                                        child: AnimatedContainer(
                                          duration:
                                              const Duration(milliseconds: 300),
                                          width: width / 10,
                                          padding: EdgeInsets.all(width / 180),
                                          decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      width / 160),
                                              border:
                                                  Border.all(color: whiteEBEB)),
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
                                                child:
                                                    mainPro.selectedFromDateMA !=
                                                            null
                                                        ? Text(
                                                            DateFormat(
                                                                    'dd/MM/yyyy')
                                                                .format(mainPro
                                                                    .selectedFromDateMA!),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: GoogleFonts
                                                                .poppins(
                                                              fontSize:
                                                                  width / 137,
                                                            ),
                                                          )
                                                        : Text("From Date",
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: grey5454,
                                                              fontWeight: wt400,
                                                              fontSize:
                                                                  width / 137,
                                                            )),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        height: height / 60,
                                      ),
                                      InkWell(
                                        onTap: () =>
                                            mainPro.selectToDate(context),
                                        child: AnimatedContainer(
                                          duration:
                                              const Duration(milliseconds: 300),
                                          width: width / 10,
                                          padding: EdgeInsets.all(width / 180),
                                          decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      width / 160),
                                              border:
                                                  Border.all(color: whiteEBEB)),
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
                                                child: mainPro
                                                            .selectedToDateMA !=
                                                        null
                                                    ? Text(
                                                        DateFormat('dd/MM/yyyy')
                                                            .format(mainPro
                                                                .selectedToDateMA!),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style:
                                                            GoogleFonts.poppins(
                                                          fontSize: width / 137,
                                                        ),
                                                      )
                                                    : Text("To Date",
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: grey5454,
                                                          fontWeight:
                                                              FontWeight.w400,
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

                          ///for  percentage
                          Consumer<MainProvider>(
                              builder: (context, mainPro, child) {
                            return Padding(
                              padding: EdgeInsets.symmetric(horizontal: 13),
                              child: Row(
                                // mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 24),
                                    width: 484,
                                    height: 389,
                                    decoration: BoxDecoration(
                                      color: blue3F9D,
                                      image: const DecorationImage(
                                        image: AssetImage(
                                            "assets/images/sales_percentage_bg.png"),
                                        fit: BoxFit.cover,
                                      ),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            RichText(
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: "Today's \n",
                                                    style: GoogleFonts.inter(
                                                      color: whiteFFFF,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 17,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: "Deliveries",
                                                    style: GoogleFonts.inter(
                                                      color: whiteFFFF,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      fontSize: 17,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            RichText(
                                              textAlign: TextAlign.end,
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: "16/11/2024\n",
                                                    style: GoogleFonts.inter(
                                                      color: whiteFFFF,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 17,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: "Tuesday",
                                                    style: GoogleFonts.inter(
                                                      color: whiteFFFF,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      fontSize: 17,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),

                                        sizedBoxHT15,
                                        SizedBox(
                                          height: 150,
                                          child: Stack(
                                            alignment: Alignment.center,
                                            children: [
                                              CustomPaint(
                                                size: const Size(290, 290),
                                                painter: GaugePainter(
                                                    mainPro.currentPercent),
                                              ),
                                              Positioned(
                                                bottom: 4,
                                                child: Text(
                                                  "${mainPro.currentPercent.toStringAsFixed(0)}%",
                                                  style: GoogleFonts.inter(
                                                    color: Colors.white,
                                                    fontSize: 42,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                        const SizedBox(height: 5),
                                        SizedBox(
                                          width: 340,
                                          child: const Divider(
                                            color: whiteF7F7,
                                            height: 1,
                                          ),
                                        ),
                                        const SizedBox(height: 35),

                                        // Stats Row
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                              // Total Column
                                              Expanded(
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    const SizedBox(width: 8),
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        Text(
                                                          "Total",
                                                          style:
                                                              GoogleFonts.inter(
                                                            color: greyDEDEDE,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 14,
                                                          ),
                                                        ),
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Image.asset(
                                                              "assets/images/user-group.png",
                                                              scale: 3.5,
                                                            ),
                                                            Text(
                                                              "430",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                color:
                                                                    whiteFFFF,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700,
                                                                fontSize: 25,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Image.asset(
                                                              "assets/images/water-gallon.png",
                                                              scale: 3.5,
                                                            ),
                                                            Text(
                                                              " 2250",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                color:
                                                                    whiteFFFF,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontSize: 18,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              // Completed Column
                                              Expanded(
                                                child: Column(
                                                  children: [
                                                    Text(
                                                      "Completed",
                                                      style: GoogleFonts.inter(
                                                        color: greyDEDEDE,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                    Text(
                                                      "130",
                                                      style: GoogleFonts.inter(
                                                        color: whiteFFFF,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        fontSize: 25,
                                                      ),
                                                    ),
                                                    Text(
                                                      "200",
                                                      style: GoogleFonts.inter(
                                                        color: whiteFFFF,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 18,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              // Pending Column
                                              Expanded(
                                                child: Column(
                                                  children: [
                                                    Text(
                                                      "Pending",
                                                      style: GoogleFonts.inter(
                                                        color: greyDEDEDE,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                    Text(
                                                      "300",
                                                      style: GoogleFonts.inter(
                                                        color: whiteFFFF,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        fontSize: 25,
                                                      ),
                                                    ),
                                                    Text(
                                                      "2050",
                                                      style: GoogleFonts.inter(
                                                        color: whiteFFFF,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 18,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 20,
                                  ),
                                  Expanded(
                                    child: Container(
                                      width: 400,
                                      // color: Colors.red,
                                      color: Colors.transparent,
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text("Today's Overview",
                                              style: GoogleFonts.inter(
                                                color: black1111,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 16,
                                              )),
                                          SizedBox(
                                            height: 12,
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      height: 12,
                                                      width: 12,
                                                      decoration: BoxDecoration(
                                                          shape:
                                                              BoxShape.circle,
                                                          color: blueDBF3,
                                                          border: Border.all(
                                                              color: black0000
                                                                  .withOpacity(
                                                                      0.04),
                                                              width: 1)),
                                                    ),
                                                    const SizedBox(
                                                      width: 3,
                                                    ),
                                                    Text("Total",
                                                        style:
                                                            GoogleFonts.inter(
                                                          color: grey5454,
                                                          fontWeight:
                                                              FontWeight.w500,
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
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      height: 12,
                                                      width: 12,
                                                      decoration:
                                                          const BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: green34C7,
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                      width: 3,
                                                    ),
                                                    Text("Delivered",
                                                        style:
                                                            GoogleFonts.inter(
                                                          color: grey5454,
                                                          fontWeight:
                                                              FontWeight.w500,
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
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      height: 12,
                                                      width: 12,
                                                      decoration:
                                                          const BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: blue32AD,
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                      width: 3,
                                                    ),
                                                    Text("Pending",
                                                        style:
                                                            GoogleFonts.inter(
                                                          color: grey5454,
                                                          fontWeight:
                                                              FontWeight.w500,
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
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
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
                                                        style:
                                                            GoogleFonts.inter(
                                                          color: grey5454,
                                                          fontWeight:
                                                              FontWeight.w500,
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
                                              return SizedBox(
                                                child: ListView.separated(
                                                  separatorBuilder:
                                                      (BuildContext context,
                                                          int index) {
                                                    return const SizedBox(
                                                      height: 10,
                                                    );
                                                  },
                                                  itemCount: provider
                                                      .progressBars.length,
                                                  shrinkWrap: true,
                                                  physics:
                                                      const NeverScrollableScrollPhysics(),
                                                  padding: EdgeInsets
                                                      .zero, // Add this to remove default padding
                                                  itemBuilder:
                                                      (context, index) {
                                                    final progressBarItem =
                                                        provider.progressBars[
                                                            index];
                                                    return Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          width: width,
                                                          height: 60,
                                                          // padding:
                                                          //     const EdgeInsets
                                                          //         .symmetric(
                                                          //         horizontal: 8,
                                                          //         vertical: 10),
                                                          decoration:
                                                              BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              6),
                                                                  // color: Colors.yellow,
                                                                  color: Colors
                                                                      .transparent),
                                                          child: Row(
                                                            children: [
                                                              SizedBox(
                                                                width: 80,
                                                                child: Column(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                  // mainAxisSize: MainAxisSize.min,
                                                                  children: [
                                                                    index == 0
                                                                        ? Image
                                                                            .asset(
                                                                            "assets/images/buildings.png",
                                                                            scale:
                                                                                4.5,
                                                                          )
                                                                        : index ==
                                                                                1
                                                                            ? Image.asset(
                                                                                "assets/images/user-group.png",
                                                                                color: blue2C3F,
                                                                                scale: 4.5,
                                                                              )
                                                                            : index == 2
                                                                                ? Image.asset(
                                                                                    "assets/images/waterbottle.png",
                                                                                    scale: 4.5,
                                                                                  )
                                                                                : index == 3
                                                                                    ? Image.asset(
                                                                                        "assets/images/orderbox.png",
                                                                                        scale: 4.5,
                                                                                      )
                                                                                    : Image.asset(
                                                                                        "assets/images/petBottle.png",
                                                                                        scale: 4.5,
                                                                                      ),
                                                                    Flexible(
                                                                      child:
                                                                          Text(
                                                                        productType[
                                                                            index],
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          color:
                                                                              grey5454,
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                          fontSize:
                                                                              10,
                                                                        ),
                                                                        overflow:
                                                                            TextOverflow.visible,
                                                                        maxLines:
                                                                            1,
                                                                      ),
                                                                    )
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
                                                                      width:
                                                                          width /
                                                                              1.5,
                                                                      height:
                                                                          26,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        borderRadius:
                                                                            BorderRadius.circular(4),
                                                                        color: Colors
                                                                            .grey[300],
                                                                      ),
                                                                    ),
                                                                    Row(
                                                                      children: [
                                                                        Expanded(
                                                                          flex: progressBarItem
                                                                              .percentage1
                                                                              .toInt(),
                                                                          child:
                                                                              Container(
                                                                            height:
                                                                                26,
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              color: green34C7,
                                                                              borderRadius: BorderRadius.horizontal(
                                                                                left: const Radius.circular(4),
                                                                                right: Radius.circular(
                                                                                  progressBarItem.percentage2 == 0 && progressBarItem.percentage3 == 0 ? 4 : 0,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            child:
                                                                                Align(
                                                                              alignment: Alignment.centerLeft,
                                                                              child: progressBarItem.percentage1 != 0
                                                                                  ? Padding(
                                                                                      padding: const EdgeInsets.only(left: 3),
                                                                                      child: Text("${progressBarItem.percentage1.toStringAsFixed(0)}",
                                                                                          style: GoogleFonts.inter(
                                                                                            color: whiteFFFF,
                                                                                            fontWeight: FontWeight.w600,
                                                                                            fontSize: 14,
                                                                                          )),
                                                                                    )
                                                                                  : const SizedBox(),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        // Second Section
                                                                        Expanded(
                                                                          flex: progressBarItem
                                                                              .percentage2
                                                                              .toInt(),
                                                                          child:
                                                                              Container(
                                                                            height:
                                                                                26,
                                                                            color:
                                                                                Colors.red.shade400,
                                                                            child:
                                                                                Align(
                                                                              alignment: Alignment.centerLeft,
                                                                              child: progressBarItem.percentage2 != 0
                                                                                  ? Padding(
                                                                                      padding: const EdgeInsets.only(left: 3),
                                                                                      child: Text("${progressBarItem.percentage2.toStringAsFixed(0)}",
                                                                                          style: GoogleFonts.inter(
                                                                                            color: whiteFFFF,
                                                                                            fontWeight: FontWeight.w600,
                                                                                            fontSize: 14,
                                                                                          )),
                                                                                    )
                                                                                  : const SizedBox(),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        // Third Section
                                                                        Expanded(
                                                                          flex: progressBarItem
                                                                              .percentage3
                                                                              .toInt(),
                                                                          child:
                                                                              Container(
                                                                            height:
                                                                                26,
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              color: blue32AD,
                                                                              borderRadius: BorderRadius.horizontal(
                                                                                right: const Radius.circular(4),
                                                                                left: Radius.circular(
                                                                                  progressBarItem.percentage1 == 0 && progressBarItem.percentage2 == 0 ? 4 : 0,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            child:
                                                                                Align(
                                                                              alignment: Alignment.centerLeft,
                                                                              child: progressBarItem.percentage3 != 0
                                                                                  ? Padding(
                                                                                      padding: const EdgeInsets.only(left: 3),
                                                                                      child: Text("${progressBarItem.percentage3.toStringAsFixed(0)}",
                                                                                          style: GoogleFonts.inter(
                                                                                            color: whiteFFFF,
                                                                                            fontWeight: FontWeight.w600,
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
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical:
                                                                        2),
                                                                decoration: BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .circular(
                                                                                5),
                                                                    color:
                                                                        blueDBF3),
                                                                child: Text(
                                                                    "180",
                                                                    style: GoogleFonts
                                                                        .inter(
                                                                      color:
                                                                          black1111,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      fontSize:
                                                                          14,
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
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            );
                          }),
                          sizedBoxHT10,

                          ///for row
                          Row(
                            children: [
                              Expanded(
                                child: InkWell(
                                  onTap: () {},
                                  child: Container(
                                    width: width / 2.25,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 12),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        border: Border.all(color: whiteEEEE),
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/icons/2Persons.png",
                                          scale: 2,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text_Widget(
                                              text: '10',
                                              fontSize: 16,
                                              fontweight: wt600,
                                            ),
                                            Text_Widget(
                                              text: 'Tasks',
                                              fontSize: 10,
                                              fontweight: wt500,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 100,
                              ),
                              Expanded(
                                child: InkWell(
                                  onTap: () {},
                                  child: Container(
                                    width: width / 2.25,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 13),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        border: Border.all(color: whiteEEEE),
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/icons/1Person.png",
                                          scale: 2,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text_Widget(
                                              text: '40',
                                              fontSize: 16,
                                              fontweight: wt600,
                                            ),
                                            Text_Widget(
                                              text: 'Enquiries',
                                              fontSize: 10,
                                              fontweight: wt500,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 100,
                              ),
                              Expanded(
                                child: InkWell(
                                  onTap: () {
                                    provider.showServiceAgreementScreen();
                                  },
                                  child: Container(
                                    width: width / 2.25,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 13),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        border: Border.all(color: whiteEEEE),
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/icons/documentSign.png",
                                          color: blue3F9D,
                                          scale: 1.5,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text_Widget(
                                              text: '50',
                                              fontSize: 16,
                                              fontweight: wt600,
                                            ),
                                            Text_Widget(
                                              text: 'Service Agreements',
                                              fontSize: 10,
                                              fontweight: wt500,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 100,
                              ),
                              Expanded(
                                child: InkWell(
                                  onTap: () {
                                    provider.showMissingAdjustmentScreen();
                                  },
                                  child: Container(
                                    width: width / 2.25,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 13),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        border: Border.all(color: whiteEEEE),
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/icons/tickedList.png",
                                          scale: 2,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text_Widget(
                                              text: '0',
                                              fontSize: 16,
                                              fontweight: wt600,
                                            ),
                                            Text_Widget(
                                              text: 'Missing Adjustment',
                                              fontSize: 10,
                                              fontweight: wt500,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 100,
                              ),
                              Expanded(
                                child: InkWell(
                                  onTap: () {
                                    provider.showProductSalesReportScreen();
                                  },
                                  child: Container(
                                    width: width / 2.25,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 13),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        border: Border.all(color: whiteEEEE),
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/icons/lists.png",
                                          scale: 2,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text_Widget(
                                              text: '500 AED',
                                              fontSize: 16,
                                              fontweight: wt600,
                                            ),
                                            Text_Widget(
                                              text: 'Product Sales Report ',
                                              fontSize: 10,
                                              fontweight: wt500,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          /// add sales executive
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Sales Executives',
                                  fontSize: 16,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                ),

                                /// add salesexecutives
                                InkWell(
                                  onTap: () {
                                    provider
                                        .showAddSalesExecutiveDetailScreen();
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: width / 106,
                                        vertical: height / 400),
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(width / 64),
                                        border: Border.all(color: blue3F9D)),
                                    child: Row(
                                      children: [
                                        Icon(
                                          CupertinoIcons.add_circled,
                                          color: blue3F9D,
                                          size: width / 128,
                                        ),
                                        SizedBox(
                                          width: width / 384,
                                        ),
                                        Text_Widget(
                                          text: 'Add',
                                          fontSize: width / 137,
                                          color: blue3F9D,
                                        )
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT10,
                          GridView.builder(
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 20,
                                    mainAxisSpacing: 16,
                                    mainAxisExtent: 190),
                            shrinkWrap: true,
                            itemCount: 2,
                            itemBuilder: (context, index) {
                              return Container(
                                padding: const EdgeInsets.all(8),
                                margin: EdgeInsets.only(bottom: 10),
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(color: whiteEEEE),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            height: 90,
                                            width: 90,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(17),
                                              image: DecorationImage(
                                                image: AssetImage(
                                                    "assets/images/Ahsan.png"),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 100,
                                          ),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text_Widget(
                                                  text: "Ahsan Abdullah",
                                                  fontSize: 14,
                                                  fontweight: FontWeight.w500,
                                                  color: black1111,
                                                ),
                                                SizedBox(width: width / 192),
                                                Row(
                                                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          RichText(
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text:
                                                                      "EMP ID ",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    fontSize:
                                                                        10,
                                                                    color:
                                                                        grey5454,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: "1030",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    fontSize:
                                                                        12,
                                                                    color:
                                                                        blue008E,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          SizedBox(
                                                              width:
                                                                  width / 192),
                                                          const Text_Widget(
                                                            text: "055 7483347",
                                                            fontSize: 10,
                                                            fontweight:
                                                                FontWeight.w400,
                                                            color: grey5454,
                                                          ),
                                                          SizedBox(
                                                              width:
                                                                  width / 192),
                                                          const Text_Widget(
                                                            text:
                                                                "EID 784 9876 12345671",
                                                            fontSize: 10,
                                                            fontweight:
                                                                FontWeight.w400,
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
                                              onTap: () {},
                                              child: Container(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: width / 106,
                                                    vertical: height / 400),
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            width / 64),
                                                    color: blueF3FF),
                                                child: Row(
                                                  children: [
                                                    Icon(
                                                      Icons
                                                          .change_circle_outlined,
                                                      color: blue3F9D,
                                                      size: width / 128,
                                                    ),
                                                    SizedBox(
                                                      width: width / 384,
                                                    ),
                                                    Text_Widget(
                                                      text: 'Change',
                                                      fontSize: width / 137,
                                                      color: blue3F9D,
                                                    )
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
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                routeNumbers.length > 1
                                                    ? Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                top: 1,
                                                                left: 6,
                                                                right: 6,
                                                                bottom: 1),
                                                        decoration:
                                                            const BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            topRight:
                                                                Radius.circular(
                                                                    26),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    26),
                                                          ),
                                                          color: blueDBF3,
                                                        ),
                                                        child: Row(
                                                          children: [
                                                            const Text_Widget(
                                                              text:
                                                                  "In charge Route",
                                                              fontSize: 10,
                                                              fontweight:
                                                                  FontWeight
                                                                      .w400,
                                                              color: blue2C3F,
                                                            ),
                                                            sizedBoxWT5,
                                                            SingleChildScrollView(
                                                              scrollDirection:
                                                                  Axis.horizontal,
                                                              child: Row(
                                                                children: [
                                                                  ...routeNumbers
                                                                      .map(
                                                                          (route) {
                                                                    return Padding(
                                                                      padding: const EdgeInsets
                                                                          .only(
                                                                          left:
                                                                              5),
                                                                      child:
                                                                          Container(
                                                                        padding: const EdgeInsets
                                                                            .symmetric(
                                                                            horizontal:
                                                                                10,
                                                                            vertical:
                                                                                4),
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          color:
                                                                              whiteFFFF,
                                                                          borderRadius:
                                                                              BorderRadius.circular(18),
                                                                        ),
                                                                        child:
                                                                            Center(
                                                                          child:
                                                                              Text_Widget(
                                                                            text:
                                                                                route,
                                                                            fontSize:
                                                                                12,
                                                                            fontweight:
                                                                                FontWeight.w400,
                                                                            color:
                                                                                Colors.black,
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
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                top: 1,
                                                                left: 6,
                                                                right: 6,
                                                                bottom: 1),
                                                        decoration:
                                                            const BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            topRight:
                                                                Radius.circular(
                                                                    26),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    26),
                                                          ),
                                                          color: blueDBF3,
                                                        ),
                                                        child: Row(
                                                          children: [
                                                            const Text_Widget(
                                                              text:
                                                                  "In charge Route",
                                                              fontSize: 10,
                                                              fontweight:
                                                                  FontWeight
                                                                      .w400,
                                                              color: blue2C3F,
                                                            ),
                                                            sizedBoxWT5,
                                                            Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          10,
                                                                      vertical:
                                                                          4),
                                                              decoration:
                                                                  BoxDecoration(
                                                                color:
                                                                    whiteFFFF,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            18),
                                                              ),
                                                              child: Center(
                                                                child:
                                                                    Text_Widget(
                                                                  text:
                                                                      routeNumbers[
                                                                          0],
                                                                  fontSize: 12,
                                                                  fontweight:
                                                                      FontWeight
                                                                          .w400,
                                                                  color: Colors
                                                                      .black,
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
                                              SizedBox(width: width / 192),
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
                              );
                            },
                          ),

                          /// add sales man
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Sales Man',
                                  fontSize: 16,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                ),

                                /// add salesexecutives
                                InkWell(
                                  onTap: () {
                                    provider.showAddSalesManDetailScreen();
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: width / 106,
                                        vertical: height / 400),
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(width / 64),
                                        border: Border.all(color: blue3F9D)),
                                    child: Row(
                                      children: [
                                        Icon(
                                          CupertinoIcons.add_circled,
                                          color: blue3F9D,
                                          size: width / 128,
                                        ),
                                        SizedBox(
                                          width: width / 384,
                                        ),
                                        Text_Widget(
                                          text: 'Add',
                                          fontSize: width / 137,
                                          color: blue3F9D,
                                        )
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT10,
                          GridView.builder(
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 20,
                                    mainAxisSpacing: 16,
                                    mainAxisExtent: 190),
                            shrinkWrap: true,
                            itemCount: 2,
                            itemBuilder: (context, index) {
                              return Container(
                                padding: const EdgeInsets.all(8),
                                margin: EdgeInsets.only(bottom: 10),
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(color: whiteEEEE),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            height: 90,
                                            width: 90,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(17),
                                              image: DecorationImage(
                                                image: AssetImage(
                                                    "assets/images/Ahsan.png"),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 100,
                                          ),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text_Widget(
                                                  text: "Ahsan Abdullah",
                                                  fontSize: 14,
                                                  fontweight: FontWeight.w500,
                                                  color: black1111,
                                                ),
                                                SizedBox(width: width / 192),
                                                Row(
                                                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          RichText(
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text:
                                                                      "EMP ID ",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    fontSize:
                                                                        10,
                                                                    color:
                                                                        grey5454,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: "1030",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    fontSize:
                                                                        12,
                                                                    color:
                                                                        blue008E,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          SizedBox(
                                                              width:
                                                                  width / 192),
                                                          const Text_Widget(
                                                            text: "055 7483347",
                                                            fontSize: 10,
                                                            fontweight:
                                                                FontWeight.w400,
                                                            color: grey5454,
                                                          ),
                                                          SizedBox(
                                                              width:
                                                                  width / 192),
                                                          const Text_Widget(
                                                            text:
                                                                "EID 784 9876 12345671",
                                                            fontSize: 10,
                                                            fontweight:
                                                                FontWeight.w400,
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
                                                // callNext(EditSalesExecutiveForRoute(), context);
                                              },
                                              child: Container(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: width / 106,
                                                    vertical: height / 400),
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            width / 64),
                                                    color: blueF3FF),
                                                child: Row(
                                                  children: [
                                                    Icon(
                                                      Icons
                                                          .change_circle_outlined,
                                                      color: blue3F9D,
                                                      size: width / 128,
                                                    ),
                                                    SizedBox(
                                                      width: width / 384,
                                                    ),
                                                    Text_Widget(
                                                      text: 'Change',
                                                      fontSize: width / 137,
                                                      color: blue3F9D,
                                                    )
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
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                routeNumbers.length > 1
                                                    ? Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                top: 1,
                                                                left: 6,
                                                                right: 6,
                                                                bottom: 1),
                                                        decoration:
                                                            const BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            topRight:
                                                                Radius.circular(
                                                                    26),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    26),
                                                          ),
                                                          color: blueDBF3,
                                                        ),
                                                        child: Row(
                                                          children: [
                                                            const Text_Widget(
                                                              text:
                                                                  "In charge Route",
                                                              fontSize: 10,
                                                              fontweight:
                                                                  FontWeight
                                                                      .w400,
                                                              color: blue2C3F,
                                                            ),
                                                            sizedBoxWT5,
                                                            SingleChildScrollView(
                                                              scrollDirection:
                                                                  Axis.horizontal,
                                                              child: Row(
                                                                children: [
                                                                  ...routeNumbers
                                                                      .map(
                                                                          (route) {
                                                                    return Padding(
                                                                      padding: const EdgeInsets
                                                                          .only(
                                                                          left:
                                                                              5),
                                                                      child:
                                                                          Container(
                                                                        padding: const EdgeInsets
                                                                            .symmetric(
                                                                            horizontal:
                                                                                10,
                                                                            vertical:
                                                                                4),
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          color:
                                                                              whiteFFFF,
                                                                          borderRadius:
                                                                              BorderRadius.circular(18),
                                                                        ),
                                                                        child:
                                                                            Center(
                                                                          child:
                                                                              Text_Widget(
                                                                            text:
                                                                                route,
                                                                            fontSize:
                                                                                12,
                                                                            fontweight:
                                                                                FontWeight.w400,
                                                                            color:
                                                                                Colors.black,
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
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                top: 1,
                                                                left: 6,
                                                                right: 6,
                                                                bottom: 1),
                                                        decoration:
                                                            const BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            topRight:
                                                                Radius.circular(
                                                                    26),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    26),
                                                          ),
                                                          color: blueDBF3,
                                                        ),
                                                        child: Row(
                                                          children: [
                                                            const Text_Widget(
                                                              text:
                                                                  "In charge Route",
                                                              fontSize: 10,
                                                              fontweight:
                                                                  FontWeight
                                                                      .w400,
                                                              color: blue2C3F,
                                                            ),
                                                            sizedBoxWT5,
                                                            Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          10,
                                                                      vertical:
                                                                          4),
                                                              decoration:
                                                                  BoxDecoration(
                                                                color:
                                                                    whiteFFFF,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            18),
                                                              ),
                                                              child: Center(
                                                                child:
                                                                    Text_Widget(
                                                                  text:
                                                                      routeNumbers[
                                                                          0],
                                                                  fontSize: 12,
                                                                  fontweight:
                                                                      FontWeight
                                                                          .w400,
                                                                  color: Colors
                                                                      .black,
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
                                              SizedBox(width: width / 192),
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
                              );
                            },
                          ),

                          /// add driver
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'Driver',
                                fontSize: 16,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              InkWell(
                                onTap: () {
                                  provider.showAddDriverDetailScreen();
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: width / 106,
                                      vertical: height / 400),
                                  decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(width / 64),
                                      border: Border.all(color: blue3F9D)),
                                  child: Row(
                                    children: [
                                      Icon(
                                        CupertinoIcons.add_circled,
                                        color: blue3F9D,
                                        size: width / 128,
                                      ),
                                      SizedBox(
                                        width: width / 384,
                                      ),
                                      Text_Widget(
                                        text: 'Add',
                                        fontSize: width / 137,
                                        color: blue3F9D,
                                      )
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                          sizedBoxHT10,
                          GridView.builder(
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 20,
                                    mainAxisSpacing: 16,
                                    mainAxisExtent: 190),
                            shrinkWrap: true,
                            itemCount: 2,
                            itemBuilder: (context, index) {
                              return Container(
                                padding: const EdgeInsets.all(8),
                                margin: EdgeInsets.only(bottom: 10),
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(color: whiteEEEE),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            height: 90,
                                            width: 90,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(17),
                                              image: DecorationImage(
                                                image: AssetImage(
                                                    "assets/images/Ahsan.png"),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 100,
                                          ),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text_Widget(
                                                  text: "Ahsan Abdullah",
                                                  fontSize: 14,
                                                  fontweight: FontWeight.w500,
                                                  color: black1111,
                                                ),
                                                SizedBox(width: width / 192),
                                                Row(
                                                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          RichText(
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text:
                                                                      "EMP ID ",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    fontSize:
                                                                        10,
                                                                    color:
                                                                        grey5454,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: "1030",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    fontSize:
                                                                        12,
                                                                    color:
                                                                        blue008E,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          SizedBox(
                                                              width:
                                                                  width / 192),
                                                          const Text_Widget(
                                                            text: "055 7483347",
                                                            fontSize: 10,
                                                            fontweight:
                                                                FontWeight.w400,
                                                            color: grey5454,
                                                          ),
                                                          SizedBox(
                                                              width:
                                                                  width / 192),
                                                          const Text_Widget(
                                                            text:
                                                                "EID 784 9876 12345671",
                                                            fontSize: 10,
                                                            fontweight:
                                                                FontWeight.w400,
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
                                                // callNext(EditSalesExecutiveForRoute(),  context);
                                              },
                                              child: Container(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: width / 106,
                                                    vertical: height / 400),
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            width / 64),
                                                    color: blueF3FF),
                                                child: Row(
                                                  children: [
                                                    Icon(
                                                      Icons
                                                          .change_circle_outlined,
                                                      color: blue3F9D,
                                                      size: width / 128,
                                                    ),
                                                    SizedBox(
                                                      width: width / 384,
                                                    ),
                                                    Text_Widget(
                                                      text: 'Change',
                                                      fontSize: width / 137,
                                                      color: blue3F9D,
                                                    )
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
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                routeNumbers.length > 1
                                                    ? Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                top: 1,
                                                                left: 6,
                                                                right: 6,
                                                                bottom: 1),
                                                        decoration:
                                                            const BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            topRight:
                                                                Radius.circular(
                                                                    26),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    26),
                                                          ),
                                                          color: blueDBF3,
                                                        ),
                                                        child: Row(
                                                          children: [
                                                            const Text_Widget(
                                                              text:
                                                                  "In charge Route",
                                                              fontSize: 10,
                                                              fontweight:
                                                                  FontWeight
                                                                      .w400,
                                                              color: blue2C3F,
                                                            ),
                                                            sizedBoxWT5,
                                                            SingleChildScrollView(
                                                              scrollDirection:
                                                                  Axis.horizontal,
                                                              child: Row(
                                                                children: [
                                                                  ...routeNumbers
                                                                      .map(
                                                                          (route) {
                                                                    return Padding(
                                                                      padding: const EdgeInsets
                                                                          .only(
                                                                          left:
                                                                              5),
                                                                      child:
                                                                          Container(
                                                                        padding: const EdgeInsets
                                                                            .symmetric(
                                                                            horizontal:
                                                                                10,
                                                                            vertical:
                                                                                4),
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          color:
                                                                              whiteFFFF,
                                                                          borderRadius:
                                                                              BorderRadius.circular(18),
                                                                        ),
                                                                        child:
                                                                            Center(
                                                                          child:
                                                                              Text_Widget(
                                                                            text:
                                                                                route,
                                                                            fontSize:
                                                                                12,
                                                                            fontweight:
                                                                                FontWeight.w400,
                                                                            color:
                                                                                Colors.black,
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
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                top: 1,
                                                                left: 6,
                                                                right: 6,
                                                                bottom: 1),
                                                        decoration:
                                                            const BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            topRight:
                                                                Radius.circular(
                                                                    26),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    26),
                                                          ),
                                                          color: blueDBF3,
                                                        ),
                                                        child: Row(
                                                          children: [
                                                            const Text_Widget(
                                                              text:
                                                                  "In charge Route",
                                                              fontSize: 10,
                                                              fontweight:
                                                                  FontWeight
                                                                      .w400,
                                                              color: blue2C3F,
                                                            ),
                                                            sizedBoxWT5,
                                                            Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          10,
                                                                      vertical:
                                                                          4),
                                                              decoration:
                                                                  BoxDecoration(
                                                                color:
                                                                    whiteFFFF,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            18),
                                                              ),
                                                              child: Center(
                                                                child:
                                                                    Text_Widget(
                                                                  text:
                                                                      routeNumbers[
                                                                          0],
                                                                  fontSize: 12,
                                                                  fontweight:
                                                                      FontWeight
                                                                          .w400,
                                                                  color: Colors
                                                                      .black,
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
                                              SizedBox(width: width / 192),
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
                              );
                            },
                          ),
                          SizedBox(height: height / 50),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                  child: Text_Widget(
                                text: 'Buildings',
                                fontSize: 16,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              )),
                              sizedBoxWT8,
                              InkWell(
                                onTap: () {
                                  provider.showBuildSettingsDetailsScreen();
                                },
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 23),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: width / 106,
                                        vertical: height / 400),
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(width / 64),
                                        border: Border.all(color: blue3F9D)),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.settings_outlined,
                                          color: blue3F9D,
                                          size: width / 128,
                                        ),
                                        SizedBox(
                                          width: width / 384,
                                        ),
                                        Text_Widget(
                                          text: 'Building Settings',
                                          fontSize: width / 137,
                                          color: blue3F9D,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                          sizedBoxHT18,
                          _buildBuildingContainers(context),
                          sizedBoxHT18,
                        ],
                      ),
                    ),
                  ),
                ),

                //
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
          child: PendingDetailsCardGM(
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
