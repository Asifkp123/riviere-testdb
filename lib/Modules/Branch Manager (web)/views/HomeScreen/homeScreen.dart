import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/dashboardScreen/dashboardScreenForCMR.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/widgets/datePickerHeaderSection.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/widgets/graphSection.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class HomeScreen extends StatelessWidget {
  List<String> images = ["assets/images/notePad.png"];
  List<String> productType = [
    'Building',
    'Customers',
    'Bottles',
    'Phone Orders',
    'PetBottles'
  ];

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForBM>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<MainProvider>(
      builder: (context, mainPro, child) {
        return Consumer<BranchController>(
            builder: (context, branchValue, child) {
          return LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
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
                                color: CupertinoColors.inactiveGray
                                    .withOpacity(0.30),
                                width: 1)),
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                constraints.maxWidth > 900
                                    ? Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8.0),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              flex: constraints.maxWidth > 900
                                                  ? 4
                                                  : 3,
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
                                                    onTap: () => branchValue
                                                        .fromeDatepickerForBranchHome(
                                                            context),
                                                    child: Container(
                                                      width: double.infinity,
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 13,
                                                          horizontal: 16),
                                                      decoration: BoxDecoration(
                                                          color: Colors
                                                              .transparent,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(14),
                                                          border: Border.all(
                                                              color: CupertinoColors
                                                                  .inactiveGray
                                                                  .withOpacity(
                                                                      0.34),
                                                              width: 1)),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          branchValue.selectedFromDateBranchHome !=
                                                                  null
                                                              ? Text(DateFormat(
                                                                      'dd/MM/yyyy')
                                                                  .format(branchValue
                                                                      .selectedFromDateBranchHome!))
                                                              : Text(
                                                                  "From Date",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color:
                                                                        grey5454,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        14,
                                                                  )),
                                                          const Icon(
                                                            Icons
                                                                .calendar_month,
                                                            color: grey5454,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxHT15,
                                                  InkWell(
                                                    onTap: () => branchValue
                                                        .ToDatepickerForBranchHome(
                                                            context),
                                                    child: Container(
                                                      width: double.infinity,
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 13,
                                                          horizontal: 16),
                                                      decoration: BoxDecoration(
                                                          color: Colors
                                                              .transparent,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(14),
                                                          border: Border.all(
                                                              color: CupertinoColors
                                                                  .inactiveGray
                                                                  .withOpacity(
                                                                      0.34),
                                                              width: 1)),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          branchValue.selectedToDateBranchHome !=
                                                                  null
                                                              ? Text(DateFormat(
                                                                      'dd/MM/yyyy')
                                                                  .format(branchValue
                                                                      .selectedToDateBranchHome!))
                                                              : Text("To Date",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color:
                                                                        grey5454,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        14,
                                                                  )),
                                                          const Icon(
                                                            Icons
                                                                .calendar_month,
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
                                      )
                                    : ResponsiveDatePickerHeaderSection(),
                                sizedBoxHT35,
                                constraints.maxWidth > 830
                                    ? HorizontalGraphSection()
                                    : VerticalGraphSection(),
                                sizedBoxHT18,
                                Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 10),
                                    child: GridView(
                                      shrinkWrap: true,
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount:
                                                  constraints.maxWidth > 900
                                                      ? 5
                                                      : 3,
                                              mainAxisExtent: 70,
                                              crossAxisSpacing: 10,
                                              mainAxisSpacing: 10),
                                      children: [
                                        InkWell(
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
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontSize: 16,
                                                      ),
                                                    ),
                                                    Text("New Customer",
                                                        style:
                                                            GoogleFonts.inter(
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
                                                        style:
                                                            GoogleFonts.inter(
                                                          color: black1111,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 16,
                                                        )),
                                                    Text("Enquiries",
                                                        style:
                                                            GoogleFonts.inter(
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
                                            provider
                                                .showServiceAgreementScreen();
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
                                                        style:
                                                            GoogleFonts.inter(
                                                          color: black1111,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 16,
                                                        )),
                                                    Text("Service Agreement",
                                                        style:
                                                            GoogleFonts.inter(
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
                                            provider
                                                .showMissingAdjustmentScreen();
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
                                                        style:
                                                            GoogleFonts.inter(
                                                          color: black1111,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 16,
                                                        )),
                                                    Text("Missing Adjustment",
                                                        style:
                                                            GoogleFonts.inter(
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
                                            provider
                                                .showProductWiseSalesReportScreen();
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
                                                        style:
                                                            GoogleFonts.inter(
                                                          color: black1111,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 16,
                                                        )),
                                                    Text(
                                                        "Product Sales Report ",
                                                        style:
                                                            GoogleFonts.inter(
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
                                    ) //Row(
                                    //   mainAxisAlignment:
                                    //       MainAxisAlignment.spaceEvenly,
                                    //   children: [
                                    //     Expanded(
                                    //       child:
                                    //     ),
                                    //     sizedBoxWT10,
                                    //     Expanded(
                                    //       child:
                                    //     ),
                                    //     sizedBoxWT10,
                                    //     Expanded(
                                    //       child:
                                    //     ),
                                    //     sizedBoxWT10,
                                    //     Expanded(
                                    //       child:
                                    //     ),
                                    //     sizedBoxWT10,
                                    //     Expanded(
                                    //       child:
                                    //     ),
                                    //   ],
                                    // ),
                                    ),
                                sizedBoxHT16,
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
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 15),
                                  child: Text(
                                    "Store",
                                    style: TextStyle(
                                        fontSize: font14, color: Colors.black),
                                  ),
                                ),
                                sizedBoxHT10,
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 13),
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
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
                                                        BorderRadius.circular(
                                                            10),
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
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 13),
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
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
                                                        BorderRadius.circular(
                                                            10),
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
                                              Text("2000",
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
                                                        BorderRadius.circular(
                                                            10),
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
                                              Text("2000",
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
                                                        BorderRadius.circular(
                                                            10),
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
                                              Text("2000",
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
                                                        BorderRadius.circular(
                                                            10),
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
                                              Text("2000",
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

                                // Accessories List Starting.......
                                sizedBoxHT10,
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 13),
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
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
                                                        BorderRadius.circular(
                                                            5),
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
                                                        BorderRadius.circular(
                                                            5),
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
                                                        BorderRadius.circular(
                                                            10),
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
                                                        BorderRadius.circular(
                                                            10),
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
                                                        BorderRadius.circular(
                                                            10),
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

                                sizedBoxHT29,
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
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10.0),
                                    child: GridView(
                                      shrinkWrap: true,
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount:
                                                  constraints.maxWidth > 1030
                                                      ? 2
                                                      : 1,
                                              mainAxisExtent: 130,
                                              crossAxisSpacing: 10,
                                              mainAxisSpacing: 10),
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            provider
                                                .showTotalRaisedTicketsScreen();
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
                                            categoryTitle:
                                                'Total Raised Tickets',
                                            iconBgColor:
                                                Color.fromARGB(26, 219, 128, 0),
                                            iconImg: 'assets/icons/ticket.png',
                                            totalCount: 800,
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () =>
                                              provider.showPhoneOrderScreen(),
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
                                      ],
                                    )),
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
      },
    );
  }
}
