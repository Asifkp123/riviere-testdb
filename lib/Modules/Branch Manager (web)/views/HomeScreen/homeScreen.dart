import 'package:ant_design_flutter/ant_design_flutter.dart' as ant;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/appbarWidget/appbarWithblue.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/calendarWidgets/horizontalCalender_Widget.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/containerWidgets/circular_indicator_widget.dart';
import '../../Customer Care Manager(web)/views/PhoneOrdersforCustomerCareManager.dart';
import '../../Customer Care Manager(web)/views/widgets/categoryContainer.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/containerWidgets/circular_indicator_widget.dart';
import '../../../Customer Care Manager(web)/views/PhoneOrdersforCustomerCareManager.dart';
import '../../../Customer Care Manager(web)/views/widgets/categoryContainer.dart';
import '../Missing Adjustment/Missing Excess Tab.dart';
import 'Product_wise_sales_Report.dart';

class homeScreen extends StatelessWidget {
  List<String> images = ["assets/images/notePad.png"];
  List<String> productType = [
    'Building',
    'Customers',
    'Bottles',
    'Phone Orders',
    'PetBottles'
  ];

  homeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<MainProvider>(builder: (context, mainPro, child) {
      return Consumer<BranchController>(builder: (context, branchValue, child) {
        return Scaffold(
          body: ant.Padding(
            padding: EdgeInsets.all(4),
            child: ant.Row(
              children: [
                Expanded(
                  child: Container(
                    width: width,
                    height: height,
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                            color:
                                CupertinoColors.inactiveGray.withOpacity(0.30),
                            width: 1)),
                    child: SingleChildScrollView(
                      child: ant.Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  flex: 4,
                                  child: Container(
                                      height: 110,
                                      child: Expanded(
                                          child: HorizontalCalendar())),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Column(
                                    children: [
                                      InkWell(
                                        onTap: () => branchValue
                                            .fromeDatepickerForBranchHome(
                                                context),
                                        child: Container(
                                          width: 150,
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 13, horizontal: 16),
                                          decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              border: Border.all(
                                                  color: CupertinoColors
                                                      .inactiveGray
                                                      .withOpacity(0.34),
                                                  width: 1)),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              branchValue.selectedFromDateBranchHome !=
                                                      null
                                                  ? Text(DateFormat(
                                                          'dd/MM/yyyy')
                                                      .format(branchValue
                                                          .selectedFromDateBranchHome!))
                                                  : Text("From Date",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: grey5454,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        fontSize: 14,
                                                      )),
                                              const Icon(
                                                Icons.calendar_month,
                                                color: grey5454,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      sizedBoxHT15,
                                      InkWell(
                                        onTap: () => branchValue
                                            .ToDatepickerForBranchHome(context),
                                        child: Container(
                                          width: 150,
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 13, horizontal: 16),
                                          decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              border: Border.all(
                                                  color: CupertinoColors
                                                      .inactiveGray
                                                      .withOpacity(0.34),
                                                  width: 1)),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              branchValue.selectedToDateBranchHome !=
                                                      null
                                                  ? Text(DateFormat(
                                                          'dd/MM/yyyy')
                                                      .format(branchValue
                                                          .selectedToDateBranchHome!))
                                                  : Text("To Date",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: grey5454,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        fontSize: 14,
                                                      )),
                                              const Icon(
                                                Icons.calendar_month,
                                                color: grey5454,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT35,
                            ant.Padding(
                              padding: EdgeInsets.symmetric(horizontal: 13),
                              child: ant.Row(
                                // mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 320,
                                    height: 280,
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        // Header
                                        InkWell(
                                          onTap: () {
                                            // callNext(const SalesManagerRouteScreen(), context);
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 16),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                // Left side - Today's Deliveries
                                                Expanded(
                                                  flex: 2,
                                                  child: RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: "Today's \n",
                                                          style:
                                                              GoogleFonts.inter(
                                                            color: whiteFFFF,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: "Deliveries",
                                                          style:
                                                              GoogleFonts.inter(
                                                            color: whiteFFFF,
                                                            fontWeight:
                                                                FontWeight.w700,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),

                                                Expanded(
                                                  flex: 3,
                                                  child: SizedBox(
                                                    height: 150,
                                                    child: Stack(
                                                      alignment:
                                                          Alignment.center,
                                                      children: [
                                                        CustomPaint(
                                                          size: const Size(
                                                              400, 400),
                                                          painter: GaugePainter(
                                                              mainPro
                                                                  .currentPercent),
                                                        ),
                                                        Positioned(
                                                          bottom: 4,
                                                          child: Text(
                                                            "${mainPro.currentPercent.toStringAsFixed(0)}%",
                                                            style: GoogleFonts
                                                                .inter(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 22,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),

                                                // Right side - Date
                                                Expanded(
                                                  flex: 2,
                                                  child: RichText(
                                                    textAlign: TextAlign.end,
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: "16/11/2024\n",
                                                          style:
                                                              GoogleFonts.inter(
                                                            color: whiteFFFF,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: "Tuesday",
                                                          style:
                                                              GoogleFonts.inter(
                                                            color: whiteFFFF,
                                                            fontWeight:
                                                                FontWeight.w700,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),

                                        const SizedBox(height: 5),
                                        SizedBox(
                                          width: 200,
                                          child: const Divider(
                                            color: whiteF7F7,
                                            height: 1,
                                          ),
                                        ),
                                        const SizedBox(height: 10),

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
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Column(
                                                      children: [
                                                        const SizedBox(
                                                            height: 10),
                                                        Image.asset(
                                                          "assets/images/user-group.png",
                                                          scale: 4,
                                                        ),
                                                        Image.asset(
                                                          "assets/images/water-gallon.png",
                                                          scale: 4,
                                                        ),
                                                      ],
                                                    ),
                                                    const SizedBox(width: 8),
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          "Total",
                                                          style:
                                                              GoogleFonts.inter(
                                                            color: greyDEDEDE,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 10,
                                                          ),
                                                        ),
                                                        Text(
                                                          "430",
                                                          style:
                                                              GoogleFonts.inter(
                                                            color: whiteFFFF,
                                                            fontWeight:
                                                                FontWeight.w700,
                                                            fontSize: 16,
                                                          ),
                                                        ),
                                                        Text(
                                                          "2250",
                                                          style:
                                                              GoogleFonts.inter(
                                                            color: whiteFFFF,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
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
                                                        fontSize: 10,
                                                      ),
                                                    ),
                                                    Text(
                                                      "130",
                                                      style: GoogleFonts.inter(
                                                        color: whiteFFFF,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        fontSize: 16,
                                                      ),
                                                    ),
                                                    Text(
                                                      "200",
                                                      style: GoogleFonts.inter(
                                                        color: whiteFFFF,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 12,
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
                                                        fontSize: 10,
                                                      ),
                                                    ),
                                                    Text(
                                                      "300",
                                                      style: GoogleFonts.inter(
                                                        color: whiteFFFF,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        fontSize: 16,
                                                      ),
                                                    ),
                                                    Text(
                                                      "2050",
                                                      style: GoogleFonts.inter(
                                                        color: whiteFFFF,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 12,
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
                                  ant.Container(
                                    width: 400,
                                    // color: Colors.red,
                                    color: Colors.transparent,
                                    child: ant.Column(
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
                                              fontSize: 14,
                                            )),
                                        sizedBoxHT10,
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
                                                        shape: BoxShape.circle,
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
                                                      style: GoogleFonts.inter(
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
                                                      style: GoogleFonts.inter(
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
                                                      style: GoogleFonts.inter(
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
                                                      style: GoogleFonts.inter(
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
                                        Consumer<MainProvider>(
                                          builder: (context, provider, _) {
                                            return SizedBox(
                                              child: ListView.separated(
                                                separatorBuilder:
                                                    (BuildContext context,
                                                        int index) {
                                                  return const SizedBox(
                                                    height: 6,
                                                  );
                                                },
                                                itemCount: provider
                                                    .progressBars.length,
                                                shrinkWrap: true,
                                                physics:
                                                    const NeverScrollableScrollPhysics(),
                                                padding: EdgeInsets
                                                    .zero, // Add this to remove default padding
                                                itemBuilder: (context, index) {
                                                  final progressBarItem =
                                                      provider
                                                          .progressBars[index];
                                                  return Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Container(
                                                        width: width,
                                                        height: 40,
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 8,
                                                                vertical: 10),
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
                                                              width: 53,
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
                                                                              6,
                                                                        )
                                                                      : index ==
                                                                              1
                                                                          ? Image
                                                                              .asset(
                                                                              "assets/images/user-group.png",
                                                                              color: blue2C3F,
                                                                              scale: 5,
                                                                            )
                                                                          : index == 2
                                                                              ? Image.asset(
                                                                                  "assets/images/waterbottle.png",
                                                                                  scale: 5,
                                                                                )
                                                                              : index == 3
                                                                                  ? Image.asset(
                                                                                      "assets/images/orderbox.png",
                                                                                      scale: 5,
                                                                                    )
                                                                                  : Image.asset(
                                                                                      "assets/images/petBottle.png",
                                                                                      scale: 5,
                                                                                    ),
                                                                  Flexible(
                                                                    child: Text(
                                                                      productType[
                                                                          index],
                                                                      style: GoogleFonts
                                                                          .inter(
                                                                        color:
                                                                            grey5454,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontSize:
                                                                            7.50,
                                                                      ),
                                                                      overflow:
                                                                          TextOverflow
                                                                              .visible,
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
                                                                    height: 22,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              4),
                                                                      color: Colors
                                                                              .grey[
                                                                          300],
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
                                                                              22,
                                                                          decoration:
                                                                              BoxDecoration(
                                                                            color:
                                                                                green34C7,
                                                                            borderRadius:
                                                                                BorderRadius.horizontal(
                                                                              left: const Radius.circular(4),
                                                                              right: Radius.circular(
                                                                                progressBarItem.percentage2 == 0 && progressBarItem.percentage3 == 0 ? 4 : 0,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          child:
                                                                              Align(
                                                                            alignment:
                                                                                Alignment.centerLeft,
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
                                                                              22,
                                                                          color: Colors
                                                                              .red
                                                                              .shade400,
                                                                          child:
                                                                              Align(
                                                                            alignment:
                                                                                Alignment.centerLeft,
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
                                                                              22,
                                                                          decoration:
                                                                              BoxDecoration(
                                                                            color:
                                                                                blue32AD,
                                                                            borderRadius:
                                                                                BorderRadius.horizontal(
                                                                              right: const Radius.circular(4),
                                                                              left: Radius.circular(
                                                                                progressBarItem.percentage1 == 0 && progressBarItem.percentage2 == 0 ? 4 : 0,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          child:
                                                                              Align(
                                                                            alignment:
                                                                                Alignment.centerLeft,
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
                                                              padding:
                                                                  const EdgeInsets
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
                                                              child: Text("180",
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    color:
                                                                        black1111,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontSize:
                                                                        12,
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
                                  )
                                ],
                              ),
                            ),
                            sizedBoxHT18,
                            ant.Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Expanded(
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        // callNext(const AssignedToMeScreen(), context);
                                      },
                                      child: Container(
                                        width: 150,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 12),
                                        decoration: BoxDecoration(
                                            color: Colors.transparent,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                                color: CupertinoColors
                                                    .inactiveGray
                                                    .withOpacity(0.34),
                                                width: 1)),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/icons/activeCustomers.png",
                                              scale: 4.6,
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "118",
                                                  style: GoogleFonts.inter(
                                                    color: black1111,
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 16,
                                                  ),
                                                ),
                                                Text("New Customer",
                                                    style: GoogleFonts.inter(
                                                      color: grey5454,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 10,
                                                    )),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        // callNext(const AssignedToMeScreen(), context);
                                      },
                                      child: Container(
                                        width: 150,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 12),
                                        decoration: BoxDecoration(
                                            color: Colors.transparent,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                                color: CupertinoColors
                                                    .inactiveGray
                                                    .withOpacity(0.34),
                                                width: 1)),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/icons/person3.png",
                                              scale: 4.6,
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text("280",
                                                    style: GoogleFonts.inter(
                                                      color: black1111,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16,
                                                    )),
                                                Text("Enquiries",
                                                    style: GoogleFonts.inter(
                                                      color: grey5454,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 10,
                                                    )),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        // callNext(const AssignedToMeScreen(), context);
                                      },
                                      child: Container(
                                        width: 150,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 12),
                                        decoration: BoxDecoration(
                                            color: Colors.transparent,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                                color: CupertinoColors
                                                    .inactiveGray
                                                    .withOpacity(0.34),
                                                width: 1)),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/images/notePad.png",
                                              scale: 4.6,
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text("402",
                                                    style: GoogleFonts.inter(
                                                      color: black1111,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16,
                                                    )),
                                                Text("Service Agreement",
                                                    style: GoogleFonts.inter(
                                                      color: grey5454,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 10,
                                                    )),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        // callNext(const AssignedToMeScreen(), context);
                                      },
                                      child: Container(
                                        width: 150,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 12),
                                        decoration: BoxDecoration(
                                            color: Colors.transparent,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                                color: CupertinoColors
                                                    .inactiveGray
                                                    .withOpacity(0.34),
                                                width: 1)),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/images/playlist_add_check.png",
                                              scale: 4.6,
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text("78",
                                                    style: GoogleFonts.inter(
                                                      color: black1111,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16,
                                                    )),
                                                Text("Missing Adjustment",
                                                    style: GoogleFonts.inter(
                                                      color: grey5454,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 10,
                                                    )),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        // callNext(const AssignedToMeScreen(), context);
                                      },
                                      child: Container(
                                        width: 155,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 12),
                                        decoration: BoxDecoration(
                                            color: Colors.transparent,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                                color: CupertinoColors
                                                    .inactiveGray
                                                    .withOpacity(0.34),
                                                width: 1)),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/icons/Product Sale.png",
                                              scale: 5.6,
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text("1,200 AED",
                                                    style: GoogleFonts.inter(
                                                      color: black1111,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16,
                                                    )),
                                                Text("Product Sales Report ",
                                                    style: GoogleFonts.inter(
                                                      color: grey5454,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 10,
                                                    )),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            sizedBoxHT16,
                            ant.Padding(
                              padding: EdgeInsets.symmetric(horizontal: 15),
                              child: Text(
                                "Accounts",
                                style: TextStyle(
                                    fontSize: font12, color: Colors.black),
                              ),
                            ),
                            sizedBoxHT10,
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 15),
                              child: ant.Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      width: width,
                                      height: 80,
                                      decoration: BoxDecoration(
                                          color: Colors.transparent,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          border: Border.all(
                                              color: CupertinoColors
                                                  .inactiveGray
                                                  .withOpacity(0.34),
                                              width: 1)),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "13.360 AED",
                                            style: GoogleFonts.inter(
                                              color: blue2C3F,
                                              fontSize: font24,
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),
                                          Text("Total Sales Amount",
                                              style: GoogleFonts.inter(
                                                color: grey5454,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 10,
                                              )),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      width: width,
                                      height: 80,
                                      decoration: BoxDecoration(
                                          color: Colors.transparent,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          border: Border.all(
                                              color: CupertinoColors
                                                  .inactiveGray
                                                  .withOpacity(0.34),
                                              width: 1)),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "10.460 AED",
                                            style: GoogleFonts.inter(
                                              color: Colors.green,
                                              fontSize: font24,
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),
                                          Text("Total Recieved Amount",
                                              style: GoogleFonts.inter(
                                                color: grey5454,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 10,
                                              )),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            sizedBoxHT16,
                            ant.Padding(
                              padding: EdgeInsets.symmetric(horizontal: 15),
                              child: Text(
                                "Store",
                                style: TextStyle(
                                    fontSize: font12, color: Colors.black),
                              ),
                            ),
                            sizedBoxHT10,
                            ant.Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 13),
                              child: Container(
                                width: width,
                                height: 94,
                                // padding: const EdgeInsets.symmetric(
                                //     horizontal: 10, vertical: 12),
                                decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: CupertinoColors.inactiveGray
                                            .withOpacity(0.34),
                                        width: 1)),
                                child: ant.Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 5),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text("Five Gallon Bottle",
                                          style: GoogleFonts.inter(
                                            color: grey5454,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 11,
                                          )),
                                      sizedBoxHT12,
                                      Row(
                                        children: [
                                          Container(
                                            height: 35,
                                            width: 40,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: Colors.transparent,
                                                border: Border.all(
                                                    color: CupertinoColors
                                                        .inactiveGray
                                                        .withOpacity(0.10),
                                                    width: 1),
                                                image: DecorationImage(
                                                  image: AssetImage(
                                                      "assets/Bottle.png"),
                                                  scale: 2,
                                                )),
                                          ),
                                          sizedBoxWT8,
                                          Text("Five Gallon Bottle",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              )),
                                          Spacer(),
                                          Text("2000",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12,
                                              )),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            sizedBoxHT10,
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 13),
                              child: Container(
                                width: width,
                                height: 250,
                                decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: CupertinoColors.inactiveGray
                                            .withOpacity(0.34),
                                        width: 1)),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 5),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text("Pet Bottles",
                                          style: GoogleFonts.inter(
                                            color: grey5454,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 11,
                                          )),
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
                                                          fontSize: 10,
                                                        ),
                                                      ),
                                                      Text(
                                                        "300",
                                                        style: GoogleFonts.inter(
                                                          color: whiteFFFF,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          fontSize: 16,
                                                        ),
                                                      ),
                                                      Text(
                                                        "2050",
                                                        style: GoogleFonts.inter(
                                                          color: whiteFFFF,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 12,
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
                                    ant.Container(
                                      width: 400,
                                      // color: Colors.red,
                                      color: Colors.transparent,
                                      child: ant.Column(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text("Today's Overview",
                                              style: GoogleFonts.inter(
                                                color: black1111,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 14,
                                              )),
                                          sizedBoxHT10,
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
                                                          shape: BoxShape.circle,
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
                                                        style: GoogleFonts.inter(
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
                                                        style: GoogleFonts.inter(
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
                                                        style: GoogleFonts.inter(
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
                                                        style: GoogleFonts.inter(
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
                                          Consumer<MainProvider>(
                                            builder: (context, provider, _) {
                                              return SizedBox(
                                                child: ListView.separated(
                                                  separatorBuilder:
                                                      (BuildContext context,
                                                          int index) {
                                                    return const SizedBox(
                                                      height: 6,
                                                    );
                                                  },
                                                  itemCount:
                                                      provider.progressBars.length,
                                                  shrinkWrap: true,
                                                  physics:
                                                      const NeverScrollableScrollPhysics(),
                                                  padding: EdgeInsets
                                                      .zero, // Add this to remove default padding
                                                  itemBuilder: (context, index) {
                                                    final progressBarItem = provider
                                                        .progressBars[index];
                                                    return Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment.start,
                                                      children: [
                                                        Container(
                                                          width: width,
                                                          height: 40,
                                                          padding: const EdgeInsets
                                                              .symmetric(
                                                              horizontal: 8,
                                                              vertical: 10),
                                                          decoration: BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(6),
                                                              // color: Colors.yellow,
                                                              color: Colors
                                                                  .transparent),
                                                          child: Row(
                                                            children: [
                                                              SizedBox(
                                                                width: 53,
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
                                                                                6,
                                                                          )
                                                                        : index == 1
                                                                            ? Image
                                                                                .asset(
                                                                                "assets/images/user-group.png",
                                                                                color:
                                                                                    blue2C3F,
                                                                                scale:
                                                                                    5,
                                                                              )
                                                                            : index ==
                                                                                    2
                                                                                ? Image.asset(
                                                                                    "assets/images/waterbottle.png",
                                                                                    scale: 5,
                                                                                  )
                                                                                : index == 3
                                                                                    ? Image.asset(
                                                                                        "assets/images/orderbox.png",
                                                                                        scale: 5,
                                                                                      )
                                                                                    : Image.asset(
                                                                                        "assets/images/petBottle.png",
                                                                                        scale: 5,
                                                                                      ),
                                                                    Flexible(
                                                                      child: Text(
                                                                        productType[
                                                                            index],
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          color:
                                                                              grey5454,
                                                                          fontWeight:
                                                                              FontWeight
                                                                                  .w500,
                                                                          fontSize:
                                                                              7.50,
                                                                        ),
                                                                        overflow:
                                                                            TextOverflow
                                                                                .visible,
                                                                        maxLines: 1,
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
                                                                      width: width /
                                                                          1.5,
                                                                      height: 22,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        borderRadius:
                                                                            BorderRadius
                                                                                .circular(4),
                                                                        color: Colors
                                                                                .grey[
                                                                            300],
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
                                                                                22,
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              color:
                                                                                  green34C7,
                                                                              borderRadius:
                                                                                  BorderRadius.horizontal(
                                                                                left:
                                                                                    const Radius.circular(4),
                                                                                right:
                                                                                    Radius.circular(
                                                                                  progressBarItem.percentage2 == 0 && progressBarItem.percentage3 == 0 ? 4 : 0,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            child:
                                                                                Align(
                                                                              alignment:
                                                                                  Alignment.centerLeft,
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
                                                                          child: Container(
                                                                            height: 22,
                                                                            color: Colors
                                                                                .red
                                                                                .shade400,
                                                                            child:
                                                                                Align(
                                                                              alignment:
                                                                                  Alignment.centerLeft,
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
                                                                                22,
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              color:
                                                                                  blue32AD,
                                                                              borderRadius:
                                                                                  BorderRadius.horizontal(
                                                                                right:
                                                                                    const Radius.circular(4),
                                                                                left:
                                                                                    Radius.circular(
                                                                                  progressBarItem.percentage1 == 0 && progressBarItem.percentage2 == 0 ? 4 : 0,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            child:
                                                                                Align(
                                                                              alignment:
                                                                                  Alignment.centerLeft,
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
                                                                padding:
                                                                    const EdgeInsets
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
                                                                child: Text("180",
                                                                    style:
                                                                        GoogleFonts
                                                                            .inter(
                                                                      color:
                                                                          black1111,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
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
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              sizedBoxHT18,
                              ant.Padding(
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                child: Expanded(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.start,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          // callNext(const AssignedToMeScreen(), context);
                                        },
                                        child: Container(
                                          width: 150,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 12),
                                          decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              border: Border.all(
                                                  color: CupertinoColors
                                                      .inactiveGray
                                                      .withOpacity(0.34),
                                                  width: 1)),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                "assets/icons/activeCustomers.png",
                                                scale: 4.6,
                                              ),
                                              const SizedBox(
                                                width: 5,
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text("118",
                                                      style: GoogleFonts.inter(
                                                        color: black1111,
                                                        fontWeight: FontWeight.w600,
                                                        fontSize: 16,
                                                      ),
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                  Text("New Customer",
                                                      style: GoogleFonts.inter(
                                                        color: grey5454,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 10,
                                                      ),
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: width/66,),
                                      InkWell(
                                        onTap: () {
                                          // callNext(const AssignedToMeScreen(), context);
                                        },
                                        child: Container(
                                          width: 150,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 12),
                                          decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              border: Border.all(
                                                  color: CupertinoColors
                                                      .inactiveGray
                                                      .withOpacity(0.34),
                                                  width: 1)),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                "assets/icons/person3.png",
                                                scale: 4.6,
                                              ),
                                              const SizedBox(
                                                width: 5,
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text("280",
                                                      style: GoogleFonts.inter(
                                                        color: black1111,
                                                        fontWeight: FontWeight.w600,
                                                        fontSize: 16,
                                                      )),
                                                  Text("Enquiries",
                                                      style: GoogleFonts.inter(
                                                        color: grey5454,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 10,
                                                      ),
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: width/66,),
                                      InkWell(
                                        onTap: () {
                                          callNext(MissingAdjustmentAndExcessTabBar(), context);
                                        },
                                        child: Container(
                                          width: 150,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 12),
                                          decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              border: Border.all(
                                                  color: CupertinoColors
                                                      .inactiveGray
                                                      .withOpacity(0.34),
                                                  width: 1)),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                "assets/images/notePad.png",
                                                scale: 5,
                                              ),
                                              const SizedBox(
                                                width: 5,
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text("402",
                                                      style: GoogleFonts.inter(
                                                        color: black1111,
                                                        fontWeight: FontWeight.w600,
                                                        fontSize: 16,
                                                      )),
                                                  Text("Service Agreement",
                                                      style: GoogleFonts.inter(
                                                        color: grey5454,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 10,
                                                      ),
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: width/66,),
                                      InkWell(
                                        onTap: () {
                                          callNext( MissingAdjustmentAndExcessTabBar(), context);
                                        },
                                        child: Container(
                                          width: 150,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 12),
                                          decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              border: Border.all(
                                                  color: CupertinoColors
                                                      .inactiveGray
                                                      .withOpacity(0.34),
                                                  width: 1)),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                "assets/images/playlist_add_check.png",
                                                scale: 4.6,
                                              ),
                                              const SizedBox(
                                                width: 5,
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text("78",
                                                      style: GoogleFonts.inter(
                                                        color: black1111,
                                                        fontWeight: FontWeight.w600,
                                                        fontSize: 16,
                                                      )),
                                                  Text("Missing Adjustment",
                                                      style: GoogleFonts.inter(
                                                        color: grey5454,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 10,
                                                      ),
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: width/66,),
                                      InkWell(
                                        onTap: () {
                                          callNext(const ProductWiseSalesReport(), context);
                                        },
                                        child: Container(
                                          width: 155,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 12),
                                          decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              border: Border.all(
                                                  color: CupertinoColors
                                                      .inactiveGray
                                                      .withOpacity(0.34),
                                                  width: 1)),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                "assets/icons/Product Sale.png",
                                                scale: 5.6,
                                              ),
                                              const SizedBox(
                                                width: 5,
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text("1,200 AED",
                                                      style: GoogleFonts.inter(
                                                        color: black1111,
                                                        fontWeight: FontWeight.w600,
                                                        fontSize: 16,
                                                      )),
                                                  Text("Product Sales Report ",
                                                      style: GoogleFonts.inter(
                                                        color: grey5454,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 10,
                                                      )),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              sizedBoxHT16,
                              ant.Padding(
                                padding: EdgeInsets.symmetric(horizontal: 15),
                                child: Text(
                                  "Accounts",
                                  style: TextStyle(
                                      fontSize: font12, color: Colors.black),
                                ),
                              ),
                              sizedBoxHT10,
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 15),
                                child: ant.Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Container(
                                        width: width,
                                        height: 80,
                                        decoration: BoxDecoration(
                                            color: Colors.transparent,
                                            borderRadius: BorderRadius.circular(10),
                                            border: Border.all(
                                                color: CupertinoColors.inactiveGray
                                                    .withOpacity(0.34),
                                                width: 1)),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "13.360 AED",
                                              style: GoogleFonts.inter(
                                                color: blue2C3F,
                                                fontSize: font24,
                                                fontWeight: FontWeight.w900,
                                              ),
                                            ),

                                            Text("Total Sales Amount",
                                                style: GoogleFonts.inter(
                                                  color: grey5454,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 10,
                                                )),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Expanded(
                                      flex: 2,
                                      child: Container(
                                        width: width,
                                        height: 80,
                                        decoration: BoxDecoration(
                                            color: Colors.transparent,
                                            borderRadius: BorderRadius.circular(10),
                                            border: Border.all(
                                                color: CupertinoColors.inactiveGray
                                                    .withOpacity(0.34),
                                                width: 1)),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "10.460 AED",
                                              style: GoogleFonts.inter(
                                                color: Colors.green,
                                                fontSize: font24,
                                                fontWeight: FontWeight.w900,
                                              ),
                                            ),
                                            Text("Total Recieved Amount",
                                                style: GoogleFonts.inter(
                                                  color: grey5454,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 10,
                                                )),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              sizedBoxHT16,
                              ant.Padding(
                                padding: EdgeInsets.symmetric(horizontal: 15),
                                child: Text(
                                  "Store",
                                  style: TextStyle(
                                      fontSize: font12, color: Colors.black),
                                ),
                              ),
                              sizedBoxHT10,
                              ant.Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 13),
                                child: Container(
                                  width: width,
                                  height: 94,
                                  // padding: const EdgeInsets.symmetric(
                                  //     horizontal: 10, vertical: 12),
                                  decoration: BoxDecoration(
                                      color: Colors.transparent,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                          color: CupertinoColors.inactiveGray
                                              .withOpacity(0.34),
                                          width: 1)),
                                  child: ant.Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 5),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text("Five Gallon Bottle",
                                            style: GoogleFonts.inter(
                                              color: grey5454,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 11,
                                            )),
                                        sizedBoxHT12,
                                        Row(
                                          children: [
                                            Container(
                                              height: 35,
                                              width: 40,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  color: Colors.transparent,
                                                  border: Border.all(
                                                      color: CupertinoColors
                                                          .inactiveGray
                                                          .withOpacity(0.10),
                                                      width: 1),
                                                  image: DecorationImage(
                                                    image: AssetImage(
                                                        "assets/Bottle.png"),
                                                    scale: 2,
                                                  )),
                                            ),
                                            sizedBoxWT8,
                                            Text("Five Gallon Bottle",
                                                style: GoogleFonts.inter(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 12,
                                                )),
                                            Spacer(),
                                            Text("2000",
                                                style: GoogleFonts.inter(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 12,
                                                )),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              sizedBoxHT10,
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 13),
                                child: Container(
                                  width: width,
                                  height: 250,
                                  decoration: BoxDecoration(
                                      color: Colors.transparent,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                          color: CupertinoColors.inactiveGray
                                              .withOpacity(0.34),
                                          width: 1)),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 5),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text("Pet Bottles",
                                            style: GoogleFonts.inter(
                                              color: grey5454,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 11,
                                            )),

                                      // Pet Bottles list Starting .......
                                      sizedBoxHT12,
                                      Row(
                                        children: [
                                          Container(
                                            height: 35,
                                            width: 40,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: Colors.transparent,
                                                border: Border.all(
                                                    color: CupertinoColors
                                                        .inactiveGray
                                                        .withOpacity(0.10),
                                                    width: 1),
                                                image: DecorationImage(
                                                  image: AssetImage(
                                                      "assets/images/dispossibleBottle.png"),
                                                  scale: 2,
                                                )),
                                          ),
                                          sizedBoxWT8,
                                          Text("200 ml x 1 Carton",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              )),
                                          Spacer(),
                                          Text("2000",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12,
                                              )),
                                        ],
                                      ),
                                      sizedBoxHT18,
                                      Row(
                                        children: [
                                          Container(
                                            height: 35,
                                            width: 40,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: Colors.transparent,
                                                border: Border.all(
                                                    color: CupertinoColors
                                                        .inactiveGray
                                                        .withOpacity(0.10),
                                                    width: 1),
                                                image: DecorationImage(
                                                  image: AssetImage(
                                                      "assets/images/dispossibleBottle.png"),
                                                  scale: 2,
                                                )),
                                          ),
                                          sizedBoxWT8,
                                          Text("330 ml x 24 Pcs",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              )),
                                          Spacer(),
                                          Text("2000",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12,
                                              )),
                                        ],
                                      ),
                                      sizedBoxHT18,
                                      Row(
                                        children: [
                                          Container(
                                            height: 35,
                                            width: 40,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: Colors.transparent,
                                                border: Border.all(
                                                    color: CupertinoColors
                                                        .inactiveGray
                                                        .withOpacity(0.10),
                                                    width: 1),
                                                image: DecorationImage(
                                                  image: AssetImage(
                                                      "assets/images/dispossibleBottle.png"),
                                                  scale: 2,
                                                )),
                                          ),
                                          sizedBoxWT8,
                                          Text("500 ml x 24 Pcs",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              )),
                                          Spacer(),
                                          Text("2000",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12,
                                              )),
                                        ],
                                      ),
                                      sizedBoxHT18,
                                      Row(
                                        children: [
                                          Container(
                                            height: 35,
                                            width: 40,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: Colors.transparent,
                                                border: Border.all(
                                                    color: CupertinoColors
                                                        .inactiveGray
                                                        .withOpacity(0.10),
                                                    width: 1),
                                                image: DecorationImage(
                                                  image: AssetImage(
                                                      "assets/images/dispossibleBottle.png"),
                                                  scale: 2,
                                                )),
                                          ),
                                          sizedBoxWT8,
                                          Text("1.5 Ltr x 12 Pcs",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              )),
                                          Spacer(),
                                          Text("2000",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12,
                                              )),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            // Accessories List Starting.......
                            sizedBoxHT10,
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 13),
                              child: Container(
                                width: width,
                                height: 290,
                                decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: CupertinoColors.inactiveGray
                                            .withOpacity(0.34),
                                        width: 1)),
                                child: ant.Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 5),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text("Accessories",
                                          style: GoogleFonts.inter(
                                            color: grey5454,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 11,
                                          )),

                                      // Pet Bottles list Starting .......
                                      sizedBoxHT12,
                                      Row(
                                        children: [
                                          Container(
                                            height: 35,
                                            width: 40,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                color: Colors.transparent,
                                                border: Border.all(
                                                    color: CupertinoColors
                                                        .inactiveGray
                                                        .withOpacity(0.10),
                                                    width: 1),
                                                image: DecorationImage(
                                                  image: AssetImage(
                                                      "assets/hot&Cool Dispenser.png"),
                                                  scale: 4,
                                                )),
                                          ),
                                          sizedBoxWT8,
                                          Text("Hot & Cool Dispenser",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              )),
                                          Spacer(),
                                          Text("50",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12,
                                              )),
                                        ],
                                      ),
                                      sizedBoxHT18,
                                      Row(
                                        children: [
                                          Container(
                                            height: 35,
                                            width: 40,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                color: Colors.transparent,
                                                border: Border.all(
                                                    color: CupertinoColors
                                                        .inactiveGray
                                                        .withOpacity(0.10),
                                                    width: 1),
                                                image: DecorationImage(
                                                  image: AssetImage(
                                                      "assets/miniwaterdispenser.png"),
                                                  scale: 4,
                                                )),
                                          ),
                                          sizedBoxWT8,
                                          Text("Mini Water Dispenser",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              )),
                                          Spacer(),
                                          Text("50",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12,
                                              )),
                                        ],
                                      ),
                                      sizedBoxHT18,
                                      Row(
                                        children: [
                                          Container(
                                            height: 35,
                                            width: 40,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: Colors.transparent,
                                                border: Border.all(
                                                    color: CupertinoColors
                                                        .inactiveGray
                                                        .withOpacity(0.10),
                                                    width: 1),
                                                image: DecorationImage(
                                                  image: AssetImage(
                                                      "assets/manual pump.png"),
                                                  scale: 4,
                                                )),
                                          ),
                                          sizedBoxWT8,
                                          Text("Manual Pump",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              )),
                                          Spacer(),
                                          Text("50",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12,
                                              )),
                                        ],
                                      ),
                                      sizedBoxHT18,
                                      Row(
                                        children: [
                                          Container(
                                            height: 35,
                                            width: 40,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: Colors.transparent,
                                                border: Border.all(
                                                    color: CupertinoColors
                                                        .inactiveGray
                                                        .withOpacity(0.10),
                                                    width: 1),
                                                image: DecorationImage(
                                                  image: AssetImage(
                                                      "assets/bottleRak.png"),
                                                  scale: 4,
                                                )),
                                          ),
                                          sizedBoxWT8,
                                          Text("Bottle Rank",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              )),
                                          Spacer(),
                                          Text("50",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12,
                                              )),
                                        ],
                                      ),
                                      sizedBoxHT18,
                                      Row(
                                        children: [
                                          Container(
                                            height: 35,
                                            width: 40,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: Colors.transparent,
                                                border: Border.all(
                                                    color: CupertinoColors
                                                        .inactiveGray
                                                        .withOpacity(0.10),
                                                    width: 1),
                                                image: DecorationImage(
                                                  image: AssetImage(
                                                      "assets/Tissue.png"),
                                                  scale: 4,
                                                )),
                                          ),
                                          sizedBoxWT8,
                                          Text("Tissue 1*5 150 double ply",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              )),
                                          Spacer(),
                                          Text("50",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12,
                                              )),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            sizedBoxHT29,
                            ant.Padding(
                              padding: EdgeInsets.symmetric(horizontal: 15),
                              child: Text(
                                "CRM",
                                style: TextStyle(
                                    fontSize: font12, color: Colors.black),
                              ),
                            ),
                            sizedBoxHT10,
                            ant.Row(
                              children: [
                                Expanded(
                                  child: InkWell(
                                    onTap: () {
                                      // callNext(TicketsRaisedScreen(), context);
                                    },
                                    child: const CategoryContainer(
                                      completedVisibility: false,
                                      scale: 4,
                                      iconColor: Color(0xFFED5802),
                                      cancelledVisibility: false,
                                      deleverdVisibility: true,
                                      pendingVisibility: true,
                                      totalVisibility: true,
                                      cancelledCount: 0,
                                      deliveredCount: 600,
                                      pendingCount: 200,
                                      categoryTitle: 'Total Raised Tickets',
                                      iconBgColor:
                                          Color.fromARGB(26, 219, 128, 0),
                                      iconImg: 'assets/icons/ticket.png',
                                      totalCount: 800,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    onTap: () => callNext(
                                        PhoneOrdersForCustomerCareManager(),
                                        context),
                                    child: const CategoryContainer(
                                      completedVisibility: false,
                                      scale: 0.8,
                                      iconColor: blue66FF,
                                      cancelledVisibility: true,
                                      deleverdVisibility: true,
                                      pendingVisibility: true,
                                      totalVisibility: true,
                                      cancelledCount: 2,
                                      deliveredCount: 60,
                                      pendingCount: 22,
                                      categoryTitle: 'Phone Orders',
                                      iconBgColor:
                                          Color.fromARGB(20, 0, 102, 255),
                                      iconImg: 'assets/icons/order.png',
                                      totalCount: 600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      });
    });
  }
}
