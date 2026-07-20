import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Controllers/dashboardScreenControllerForGM.dart';
import '../../../../Controllers/generalcontroller.dart';
import '../../../../Widgets/regionFilterButton.dart';

class ProductWiseSalesReportGM extends StatelessWidget {
  const ProductWiseSalesReportGM({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final provider = Provider.of<DashboardScreenProviderForGM>(context);

    return Consumer<GeneralProvider>(builder: (context, generalValue, child) {
      return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                sizedBoxHT10,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 17),
                  child: Container(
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
                            height: 40,
                            width: 40,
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
                        Expanded(
                          flex: 3,
                          child: Text_Widget(
                            text: "Product wise sales Reports ",
                            fontSize: 18,
                            fontweight: FontWeight.w600,
                            color: black1111,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxHT10,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 17),
                  child: Container(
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
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              child: Row(
                                children: [
                                  RegionFilterButton(
                                    label: "All",
                                    isSelected:
                                        generalValue.selectedFilterBtn == "All",
                                    onTap: () =>
                                        generalValue.updateFilterBtn("All"),
                                  ),
                                  sizedBoxWT10,
                                  RegionFilterButton(
                                    label: "Dubai",
                                    isSelected:
                                        generalValue.selectedFilterBtn ==
                                            "Dubai",
                                    onTap: () =>
                                        generalValue.updateFilterBtn("Dubai"),
                                  ),
                                  sizedBoxWT10,
                                  RegionFilterButton(
                                    label: "Abu Dhabi",
                                    isSelected:
                                        generalValue.selectedFilterBtn ==
                                            "Abu Dhabi",
                                    onTap: () => generalValue
                                        .updateFilterBtn("Abu Dhabi"),
                                  ),
                                  sizedBoxWT10,
                                  RegionFilterButton(
                                    label: "Al Ain",
                                    isSelected:
                                        generalValue.selectedFilterBtn ==
                                            "Al Ain",
                                    onTap: () =>
                                        generalValue.updateFilterBtn("Al Ain"),
                                  ),
                                  sizedBoxWT10,
                                  RegionFilterButton(
                                    label: "Sharjah",
                                    isSelected:
                                        generalValue.selectedFilterBtn ==
                                            "Sharjah",
                                    onTap: () =>
                                        generalValue.updateFilterBtn("Sharjah"),
                                  ),
                                  sizedBoxWT10,
                                  RegionFilterButton(
                                    label: "Ajman",
                                    isSelected:
                                        generalValue.selectedFilterBtn ==
                                            "Ajman",
                                    onTap: () =>
                                        generalValue.updateFilterBtn("Ajman"),
                                  ),
                                ],
                              ),
                            ),
                            sizedBoxHT10,
                            Row(
                              children: [
                                Expanded(
                                  flex: 6,
                                  child: Container(
                                      height: 110,
                                      child: Expanded(
                                          child: HorizontalCalendar(staffRegionId: '',))),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Column(
                                    children: [
                                      InkWell(
                                        onTap: () => generalValue
                                            .fromeDatepickerForProductPage(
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
                                              generalValue.selectedFromDateProductPage !=
                                                      null
                                                  ? Text(DateFormat(
                                                          'dd/MM/yyyy')
                                                      .format(generalValue
                                                          .selectedFromDateProductPage!))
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
                                            .ToDatepickerForProductPage(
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
                                              generalValue.selectedToDateProductPage !=
                                                      null
                                                  ? Text(DateFormat(
                                                          'dd/MM/yyyy')
                                                      .format(generalValue
                                                          .selectedToDateProductPage!))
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
                            sizedBoxHT10,
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: Container(
                                width: width,
                                height: 84,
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
                                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                              child: Text_Widget(
                                            text: "Five Gallon Bottle",
                                            color: grey5454,
                                            fontweight: FontWeight.w500,
                                            fontSize: 15,
                                            textAlign: TextAlign.left,
                                          )),
                                          Expanded(
                                              child: Text_Widget(
                                            text: "Quantity",
                                            color: grey5454,
                                            fontweight: FontWeight.w500,
                                            fontSize: 14,
                                            textAlign: TextAlign.center,
                                          )),
                                          Expanded(
                                              child: Text_Widget(
                                            text: "Amount",
                                            color: grey5454,
                                            fontweight: FontWeight.w500,
                                            fontSize: 15,
                                            textAlign: TextAlign.right,
                                          )),
                                        ],
                                      ),
                                      sizedBoxHT12,
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Row(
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
                                                              .withOpacity(
                                                                  0.10),
                                                          width: 1),
                                                      image: DecorationImage(
                                                        image: AssetImage(
                                                            "assets/Bottle.png"),
                                                        scale: 2,
                                                      )),
                                                ),
                                                sizedBoxWT8,
                                                Text_Widget(
                                                  text: "Five Gallon Bottle",
                                                  textAlign: TextAlign.left,
                                                  color: Colors.black,
                                                  fontweight: FontWeight.w500,
                                                  fontSize: 14,
                                                )
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "2000",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "40,000 AED",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.right,
                                            ),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            sizedBoxHT10,

                            ///pet bottles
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
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                              child: Text_Widget(
                                            text: "Pet Bottles",
                                            color: grey5454,
                                            fontweight: FontWeight.w500,
                                            fontSize: 16,
                                            textAlign: TextAlign.left,
                                          )),
                                          Expanded(
                                              child: Text_Widget(
                                            text: "Quantity",
                                            color: grey5454,
                                            fontweight: FontWeight.w500,
                                            fontSize: 14,
                                            textAlign: TextAlign.center,
                                          )),
                                          Expanded(
                                              child: Text_Widget(
                                            text: "Amount",
                                            color: grey5454,
                                            fontweight: FontWeight.w500,
                                            fontSize: 15,
                                            textAlign: TextAlign.right,
                                          )),
                                        ],
                                      ),
                                      //

                                      // Pet Bottles list Starting .......
                                      sizedBoxHT12,
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Row(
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
                                                              .withOpacity(
                                                                  0.10),
                                                          width: 1),
                                                      image: DecorationImage(
                                                        image: AssetImage(
                                                            "assets/web/images/dispossibleBottle.png"),
                                                        scale: 2,
                                                      )),
                                                ),
                                                sizedBoxWT8,
                                                Text_Widget(
                                                  text: "200 ml x 1 Carton",
                                                  textAlign: TextAlign.left,
                                                  color: Colors.black,
                                                  fontweight: FontWeight.w500,
                                                  fontSize: 14,
                                                )
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "4000",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "2,000 AED",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.right,
                                            ),
                                          ),
                                        ],
                                      ),

                                      sizedBoxHT18,
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Row(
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
                                                              .withOpacity(
                                                                  0.10),
                                                          width: 1),
                                                      image: DecorationImage(
                                                        image: AssetImage(
                                                            "assets/web/images/dispossibleBottle.png"),
                                                        scale: 2,
                                                      )),
                                                ),
                                                sizedBoxWT8,
                                                Text_Widget(
                                                  text: "330 ml x 24 Pcs",
                                                  textAlign: TextAlign.left,
                                                  color: Colors.black,
                                                  fontweight: FontWeight.w500,
                                                  fontSize: 14,
                                                )
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "4000",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "2,000 AED",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.right,
                                            ),
                                          ),
                                        ],
                                      ),
                                      sizedBoxHT18,
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Row(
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
                                                              .withOpacity(
                                                                  0.10),
                                                          width: 1),
                                                      image: DecorationImage(
                                                        image: AssetImage(
                                                            "assets/web/images/dispossibleBottle.png"),
                                                        scale: 2,
                                                      )),
                                                ),
                                                sizedBoxWT8,
                                                Text_Widget(
                                                  text: "500 ml x 24 Pcs",
                                                  textAlign: TextAlign.left,
                                                  color: Colors.black,
                                                  fontweight: FontWeight.w500,
                                                  fontSize: 14,
                                                )
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "4000",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "2,000 AED",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.right,
                                            ),
                                          ),
                                        ],
                                      ),
                                      sizedBoxHT18,
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Row(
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
                                                              .withOpacity(
                                                                  0.10),
                                                          width: 1),
                                                      image: DecorationImage(
                                                        image: AssetImage(
                                                            "assets/web/images/dispossibleBottle.png"),
                                                        scale: 2,
                                                      )),
                                                ),
                                                sizedBoxWT8,
                                                Text_Widget(
                                                  text: "1.50 ltr x 12 Pcs",
                                                  textAlign: TextAlign.left,
                                                  color: Colors.black,
                                                  fontweight: FontWeight.w500,
                                                  fontSize: 14,
                                                )
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "4000",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "2,000 AED",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.right,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            ///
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
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 2),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                              child: Text_Widget(
                                            text: "Accessories",
                                            color: grey5454,
                                            fontweight: FontWeight.w500,
                                            fontSize: 16,
                                            textAlign: TextAlign.left,
                                          )),
                                          Expanded(
                                              child: Text_Widget(
                                            text: "Quantity",
                                            color: grey5454,
                                            fontweight: FontWeight.w500,
                                            fontSize: 14,
                                            textAlign: TextAlign.center,
                                          )),
                                          Expanded(
                                              child: Text_Widget(
                                            text: "Amount",
                                            color: grey5454,
                                            fontweight: FontWeight.w500,
                                            fontSize: 15,
                                            textAlign: TextAlign.right,
                                          )),
                                        ],
                                      ),

                                      // Pet Bottles list Starting .......
                                      sizedBoxHT12,
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Row(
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
                                                              .withOpacity(
                                                                  0.10),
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
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12,
                                                    )),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "50",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "2,000 AED",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.right,
                                            ),
                                          ),
                                        ],
                                      ),
                                      sizedBoxHT18,
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Row(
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
                                                              .withOpacity(
                                                                  0.10),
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
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12,
                                                    )),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "50",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "2,000 AED",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.right,
                                            ),
                                          ),
                                        ],
                                      ),
                                      sizedBoxHT18,
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Row(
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
                                                              .withOpacity(
                                                                  0.10),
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
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12,
                                                    )),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "50",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "2,000 AED",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.right,
                                            ),
                                          ),
                                        ],
                                      ),

                                      sizedBoxHT18,
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Row(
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
                                                              .withOpacity(
                                                                  0.10),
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
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12,
                                                    )),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "50",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "2,000 AED",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.right,
                                            ),
                                          ),
                                        ],
                                      ),

                                      sizedBoxHT18,
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Row(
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
                                                              .withOpacity(
                                                                  0.10),
                                                          width: 1),
                                                      image: DecorationImage(
                                                        image: AssetImage(
                                                            "assets/Tissue.png"),
                                                        scale: 4,
                                                      )),
                                                ),
                                                sizedBoxWT8,
                                                Text(
                                                    "Tissue 1*5 150 double ply",
                                                    style: GoogleFonts.inter(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12,
                                                    )),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "50",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: "2,000 AED",
                                              color: Colors.black,
                                              fontweight: FontWeight.w600,
                                              fontSize: 14,
                                              textAlign: TextAlign.right,
                                            ),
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
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ));
    });
  }
}
