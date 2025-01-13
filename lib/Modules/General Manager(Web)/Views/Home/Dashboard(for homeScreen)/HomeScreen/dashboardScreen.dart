
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Widgets/containerWidgets/circular_indicator_widget.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Controllers/dashboardScreenControllerForGM.dart';
import '../../../../Controllers/generalcontroller.dart';
import '../../../../Widgets/regionFilterButton.dart';
import '../dashboradScreenForGM.dart';

class DashboardScreen_GM extends StatelessWidget {
  const DashboardScreen_GM({super.key});



  @override
  Widget build(BuildContext context) {
    List<String> images = ["assets/images/notePad.png"];
    List<String> productType = [
      'Building',
      'Customers',
      'Bottles',
      'Phone Orders',
      'PetBottles'
    ];
    List<String> regionList=[
      "Dubai",
      "Abu Dhabi",
      "Al Ain",
      "Sharjah",
      "Ajman"
    ];
    final provider = Provider.of<DashboardScreenControllerForGM>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<MainProvider>(builder: (context, mainPro, child) {
      return Consumer<GeneralController>(builder: (context, generalValue, child) {
        String selectedFilter=generalValue.selectedFilterBtn;
        ///filter the region list based on selected filter
        List<String>filteredRegionList=[];
        if(selectedFilter=="All"){
          filteredRegionList=List.from(regionList);
        }
        else{
          filteredRegionList=regionList.where((element) => element!=selectedFilter).toList();
        }
        return Scaffold(
          backgroundColor: whiteFFFF,
          body: Padding(
            padding: EdgeInsets.all(4),
            child: Row(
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
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ///filter button
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: Row(
                                children: [
                                  RegionFilterButton(
                                    label: "All",
                                    isSelected: generalValue.selectedFilterBtn == "All",
                                    onTap: () => generalValue.updateFilterBtn("All"),
                                  ),
                                  sizedBoxWT10,
                                  RegionFilterButton(
                                    label: "Dubai",
                                    isSelected: generalValue.selectedFilterBtn == "Dubai",
                                    onTap: () => generalValue.updateFilterBtn("Dubai"),
                                  ),

                                  sizedBoxWT10,
                                  RegionFilterButton(
                                    label: "Abu Dhabi",
                                    isSelected: generalValue.selectedFilterBtn == "Abu Dhabi",
                                    onTap: () => generalValue.updateFilterBtn("Abu Dhabi"),
                                  ),
                                  sizedBoxWT10,
                                  RegionFilterButton(
                                    label: "Al Ain",
                                    isSelected: generalValue.selectedFilterBtn == "Al Ain",
                                    onTap: () => generalValue.updateFilterBtn("Al Ain"),
                                  ),
                                  sizedBoxWT10,
                                  RegionFilterButton(
                                    label: "Sharjah",
                                    isSelected: generalValue.selectedFilterBtn == "Sharjah",
                                    onTap: () => generalValue.updateFilterBtn("Sharjah"),
                                  ),
                                  sizedBoxWT10,

                                  RegionFilterButton(
                                    label: "Ajman",
                                    isSelected: generalValue.selectedFilterBtn == "Ajman",
                                    onTap: () => generalValue.updateFilterBtn("Ajman"),
                                  ),
                                ],
                              ),
                            ),
                            sizedBoxHT20,
                            ///calender date picker
                            Padding(
                              padding:
                              const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 4,
                                    child: Container(
                                        height: 110,
                                        child: HorizontalCalendar()),
                                  ),
                                  sizedBoxHT10,
                                  Expanded(
                                    flex: 1,
                                    child: Column(
                                      children: [
                                        InkWell(
                                          onTap: () => generalValue
                                              .fromeDatepickerForGeneralHome(
                                              context),
                                          child: Container(
                                            width: double.infinity,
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
                                              MainAxisAlignment
                                                  .spaceBetween,
                                              children: [
                                                generalValue.selectedFromDateBranchHome !=
                                                    null
                                                    ? Text(DateFormat(
                                                    'dd/MM/yyyy')
                                                    .format(generalValue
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
                                          onTap: () => generalValue
                                              .ToDatepickerForGeneralHome(
                                              context),
                                          child: Container(
                                            width: double.infinity,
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
                                              MainAxisAlignment
                                                  .spaceBetween,
                                              children: [
                                                generalValue.selectedToDateBranchHome !=
                                                    null
                                                    ? Text(DateFormat(
                                                    'dd/MM/yyyy')
                                                    .format(generalValue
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
                            ),
                            sizedBoxHT35,
                            ///gragh
                            Padding(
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
                            ),
                            sizedBoxHT18,
                            ///Row
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceEvenly,
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        provider.showNewCustomerScreen();
                                        //callNext(const AssignedToMeScreen(), context);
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
                                              scale: 4,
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
                                  ),
                                  sizedBoxWT10,
                                  Expanded(
                                    child: InkWell(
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
                                              scale: 4,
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
                                  ),
                                  sizedBoxWT10,
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        provider.showServiceAgreementScreen();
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
                                              scale: 4,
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
                                  ),
                                  sizedBoxWT10,
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        provider.showMissingAdjustmentScreen();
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
                                              scale: 4,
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
                                  ),
                                  sizedBoxWT10,
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        provider.showProductWiseSalesReportScreen();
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
                                              scale: 4,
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
                                  ),
                                ],
                              ),
                            ),
                            sizedBoxHT16,
                            ///for accounts
                            if(generalValue.selectedFilterBtn=="All")...[
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 13),
                                child:

                                Text_Widget(
                                  text: "Accounts",
                                  fontweight: wt500,
                                  fontSize: 16,
                                  color: Colors.black,
                                ),
                              ),
                              sizedBoxHT10,

                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 13),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(child: buildCityCard("Dubai", "50,000 AED", width,)),
                                    sizedBoxWT15,
                                    Expanded(child: buildCityCard("Abu Dhabi", "10,000 AED", width,)),
                                    sizedBoxWT15,
                                    Expanded(child: buildCityCard("Sharjah", "10,000 AED", width,)),
                                    sizedBoxWT15,
                                    Expanded(child: buildCityCard("Ajman", "10,000 AED", width,)),
                                    sizedBoxWT15,
                                    Expanded(child: buildCityCard("Al Ain", "10,000 AED", width,)),
                                    sizedBoxWT15,
                                    Expanded(child: buildCityCard("Dubai", "10,000 AED", width,)),

                                  ],
                                ),
                              ),
                              sizedBoxHT29,
                            ],
                            if(generalValue.selectedFilterBtn=="All")...[
                              ///for CRM
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 15),
                                child: Text_Widget(
                                  text: "CRM",
                                  fontweight: wt500,
                                  fontSize: 16,
                                  color: Colors.black,
                                ),
                              ),
                              sizedBoxHT10,


                              Padding(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 10.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          provider.showTotalRaisedTicketsScreen();
                                          // callNext(TicketsRaisedScreen(), context);
                                        },
                                        child: const CategoryContainerGM(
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
                                        onTap: () =>
                                            provider.showPhoneOrderScreen(),

                                        child: const CategoryContainerGM(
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
                              ),
                            ],
                            if(generalValue.selectedFilterBtn=="Dubai")...[
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 15),
                                child: Text(
                                  "Accounts",
                                  style: TextStyle(
                                      fontWeight: wt500,
                                      fontSize: font14,
                                      color: Colors.black),
                                ),

                              ),
                              sizedBoxHT10,
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 15),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: InkWell(
                                        onTap: () {
                                          provider
                                              .showTotalSalesAmountScreen();
                                        },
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
                                                  fontSize: font32,
                                                  fontWeight: FontWeight.w800,
                                                ),
                                              ),
                                              Text("Total Sales Amount",
                                                  style: GoogleFonts.inter(
                                                    color: grey5454,
                                                    fontWeight:
                                                    FontWeight.w500,
                                                    fontSize: 12,
                                                  )),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Expanded(
                                      flex: 2,
                                      child: InkWell(
                                        onTap: () {
                                          provider.showTotalReceivedScreen();
                                        },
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
                                                  fontSize: font32,
                                                  fontWeight: FontWeight.w800,
                                                ),
                                              ),
                                              Text("Total Recieved Amount",
                                                  style: GoogleFonts.inter(
                                                    color: grey5454,
                                                    fontWeight:
                                                    FontWeight.w500,
                                                    fontSize: 12,
                                                  )),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              sizedBoxHT16,
                            ],

                            ///total ticket raised///phone orders
                            sizedBoxHT16,
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 15),
                              child:
                              Text_Widget(
                                text: "Store",
                                fontweight: wt500,
                                fontSize: 16,
                                color: Colors.black,
                              ),                            ),
                            sizedBoxHT10,
                            //five gallon
                            Padding(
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
                                child: Padding(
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
                                            fontSize: 14,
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
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14,
                                              )),
                                          Spacer(),
                                          Text("2000",
                                              style: GoogleFonts.inter(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 14,
                                              )),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            sizedBoxHT10,
                            //pet bootle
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
                                            fontSize: 14,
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
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14,
                                              )),
                                          Spacer(),
                                          Text("4000",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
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
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14,
                                              )),
                                          Spacer(),
                                          Text("4000",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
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
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14,
                                              )),
                                          Spacer(),
                                          Text("4000",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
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
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14,
                                              )),
                                          Spacer(),
                                          Text("4000",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
                                              )),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            //accessories
                            // Accessories List Starting.......
                            sizedBoxHT10,
                            Padding(
                              padding:
                              const EdgeInsets.symmetric(horizontal: 13),
                              child: Container(
                                width: width,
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
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text("Accessories",
                                          style: GoogleFonts.inter(
                                            color: grey5454,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14,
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
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14,
                                              )),
                                          Spacer(),
                                          Text("50",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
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
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14,
                                              )),
                                          Spacer(),
                                          Text("50",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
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
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14,
                                              )),
                                          Spacer(),
                                          Text("50",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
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
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14,
                                              )),
                                          Spacer(),
                                          Text("50",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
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
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14,
                                              )),
                                          Spacer(),
                                          Text("50",
                                              style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
                                              )),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                      if(generalValue.selectedFilterBtn=="Dubai")...[
                        ///for CRM
                        sizedBoxHT10,
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          child: Text_Widget(
                            text: "CRM",
                            fontweight: wt500,
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                        sizedBoxHT10,

                        Padding(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 10.0),
                          child: Row(
                            children: [
                              Expanded(
                                child: InkWell(
                                  onTap: () {
                                    provider.showTotalRaisedTicketsScreen();
                                    // callNext(TicketsRaisedScreen(), context);
                                  },
                                  child: const CategoryContainerGM(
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
                                  onTap: () =>
                                      provider.showPhoneOrderScreen(),

                                  child: const CategoryContainerGM(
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
                        ),
                      ],
                      /// for listview seperator
                           Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 13),
                        child: ListView.separated(
                          shrinkWrap: true,
                          physics: ScrollPhysics(),

                          itemBuilder: (context, index) {
                            return Container(
                              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              child: Row(
                                children: [
                                  Image.asset("assets/images/location.png",color: black1111,height: 14,),

                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      filteredRegionList[index],
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: black1111,
                                        fontFamily: GoogleFonts.inter().fontFamily
                                      ),
                                    ),
                                  ),

                                  Icon(
                                    Icons.arrow_forward_ios,
                                    color: black1111, // Customize the color as needed
                                    size: 16,
                                  ),
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (context, index) {
                            return Divider(
                              thickness: 1,
                              color: Colors.grey[300], // Customize the divider color as needed
                              height: 1,
                            );
                          },
                          itemCount: filteredRegionList.length,
                        ),
                      )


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
Widget buildCityCard(String cityName, String amount, double width) {
  return Container(
    width: width / 4.3,
    padding: EdgeInsets.all(width / 91.42),
    decoration: BoxDecoration(
      color: blueDAEE,
      borderRadius: BorderRadius.circular(width / 128),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          cityName,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.poppins(
            color: grey5454,
            fontWeight: FontWeight.w400,
            fontSize: 21,
          ),
        ),
        SizedBox(height: width / 128), // Adjust spacing
        Text(
          amount,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
      ],
    ),
  );
}
