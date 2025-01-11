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
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import 'package:riviere/Widgets/containerWidgets/circular_indicator_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';



class Product {
  final String image;
  final String text;
  final String count;
  final double amount;

  const Product({
    required this.image,
    required this.text,
    required this.count,
    required this.amount,
  });
}


final List<Product> petBottlesData = [
  const Product(
    image: 'assets/petBottles/petBottle.png',
    text: '220 ml x 1 Carton',
    count: '4000',
    amount: 2000,
  ),
  const Product(
    image: 'assets/petBottles/petBottle.png',
    text: '330 ml x 24 Pcs',
    count: '4000',
    amount: 2000,
  ),
  const Product(
    image: 'assets/petBottles/petBottle.png',
    text: '500 ml x 24 Pcs',
    count: '4000',
    amount: 2000,
  ),
  const Product(
    image: 'assets/petBottles/petBottle.png',
    text: '1.5 Ltr x 12 Pcs',
    count: '4000',
    amount: 2000,
  ),
];

final List<Product> accessoriesData = [
  const Product(
    image: 'assets/hot&Cool Dispenser.png',
    text: 'Hot & Cool Dispenser',
    count: '350',
    amount: 2000,
  ),
  const Product(
    image: 'assets/bottleRak.png',
    text: 'Bottle Rak',
    count: '350',
    amount: 2000,
  ),
  const Product(
    image: 'assets/icons/miniwaterdispenser.png',
    text: 'Mini Water Dispenser',
    count: '350',
    amount: 2000,
  ),
  const Product(
    image: 'assets/manual pump.png',
    text: 'Manual Pump',
    count: '350',
    amount: 2000,
  ),
  const Product(
    image: 'assets/Tissue.png',
    text: 'Tissue 1*5 150 double ply',
    count: '350',
    amount: 2000,
  ),
];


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
    return Consumer<MainProvider>(builder: (context, mainPro, child) {
      return Consumer<BranchController>(builder: (context, branchValue, child) {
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
                                          onTap: () => branchValue
                                              .fromeDatepickerForBranchHome(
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
                                              .ToDatepickerForBranchHome(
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
                            ),
                            sizedBoxHT35,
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
                                        provider.showTotalSalesAmountScreen();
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
                                                  fontWeight: FontWeight.w500,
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
                                                  fontWeight: FontWeight.w500,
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
                            sizedBoxHT18,
                            _buildMainContent(context, width, height),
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
                                  ),
                                ],
                              ),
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



Widget _buildMainContent(BuildContext context, double width, double height) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      color: Colors.white,
      border: Border.all(color: const Color(0xFFEBEBEB)),
    ),
    child: Column(
      children: [
        // _buildDateSelection(context, width, height),
        const SizedBox(height: 20),
        _buildProductList(width, height),
      ],
    ),
  );
}

Widget _buildProductList(double width, double height) {
  return Container(
    padding: EdgeInsets.symmetric(
      horizontal: width / 80,
      vertical: width / 80,
    ),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: const Color(0xFFEBEBEB)),
    ),
    child: Column(
      children: [
        _buildProductSection(
          title: "Five Gallon Bottle",
          products: [
            const Product(
              image: 'assets/bottle_Img.png',
              text: 'Five Gallon Bottle',
              count: '2000',
              amount: 40000,
            ),
          ],
          width: width,
          height: height,
        ),
        const SizedBox(height: 15),
        _buildProductSection(
          title: "Pet Bottles",
          products: petBottlesData,
          width: width,
          height: height,
        ),
        const SizedBox(height: 15),
        _buildProductSection(
          title: "Accessories",
          products: accessoriesData,
          width: width,
          height: height,
        ),
      ],
    ),
  );
}
Widget _buildProductSection({
  required String title,
  required List<Product> products,
  required double width,
  required double height,
}) {
  return Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15),
      color: Colors.white,
      border: Border.all(color: const Color(0xFFEBEBEB)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(),
        const SizedBox(height: 10),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          itemBuilder: (context, index) => _buildProductRow(
            product: products[index],
            width: width,
            height: height,
          ),
        ),
      ],
    ),
  );
}
Widget _buildSectionHeader() {
  return Row(
    children: [
      Expanded(
        flex: 2,
        child: Text('Product',
            style: GoogleFonts.poppins(
              textStyle: const TextStyle(
                color: Color(0xFF545454),
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            )),
      ),
      Expanded(
        child: Center(
          child: Text('Quantity',
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  color: Color(0xFF545454),
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              )),
        ),
      ),
      Expanded(
        child: Align(
          alignment: Alignment.centerRight,
          child: Text('Amount',
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  color: Color(0xFF545454),
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              )),
        ),
      ),
    ],
  );
}
Widget _buildProductRow({
  required Product product,
  required double width,
  required double height,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      children: [
        Expanded(
          flex: 2,
          child: Row(
            children: [
              _buildProductImage(
                product.image,
                width: width,
                height: height,
              ),
              Text(product.text,
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  )),
            ],
          ),
        ),
        Expanded(
          child: Center(
            child: Text(product.count,
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                )),
          ),
        ),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: Text('${product.amount.toStringAsFixed(0)} AED',
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                )),
          ),
        ),
      ],
    ),
  );
}

Widget _buildProductImage(
    String image, {
      required double width,
      required double height,
    }) {
  return Container(
    height: height / 19,
    width: width / 20,
    margin: const EdgeInsets.only(right: 10),
    padding: const EdgeInsets.all(6),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0D0D0D0D),
          blurRadius: 1,
          spreadRadius: 1,
        ),
      ],
      color: Colors.white,
    ),
    child: Image.asset(
      image,
      fit: BoxFit.contain,
    ),
  );
}

Widget _buildToggleButton(BuildContext context, int index, String text,
    {int? count}) {
  final generalController = Provider.of<BranchController>(context);
  final isSelected = generalController.selectedToggleIndex == index;

  return GestureDetector(
    onTap: () {
      generalController.updateToggleIndex(index);
    },
    child: Container(
      height: 45,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF3F51B5) : Colors.grey[100],
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: isSelected ? Colors.white : Colors.black,
              fontWeight: FontWeight.w400,
            ),
          ),
          // Display count only if it's selected
          if (isSelected && count != null) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                count.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ],
      ),
    ),
  );
}

