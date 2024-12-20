import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Providers/MainProvider.dart';
import '../../Controllers/head_cashier_controllers.dart';
import '../Corporate Customers/widgets/custom_tabs_for_FM.dart';

class HeadCashierSettlementTab extends StatelessWidget {
  HeadCashierSettlementTab({super.key});

  final List<String> _locations = [
    'All',
    'Abu Dhabi',
    'Dubai',
    'Sharjah',
    'Umm Al Qaiwain',
    'Fujairah',
    'Ajman',
    'Ras Al Khaimah'
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<HeadCashierController>(builder: (context, value, child) {
      String selectedCategory = value.selectedTab;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // CustomTabBarForFM(
          //   tabs: _locations,
          //   onTabChanged: (selectedTab) {},
          // ),
          FinanceSettlementReport(context),
        ],
      );
    });
  }

  // Widget _getContentForSelectedCategory(String category, BuildContext context) {
  //   switch (category) {
  //     case "All":
  //       return FinanceSettlementReport(context);
  //     case "Abu Dhabi":
  //       return FinanceSettlementReport(context);
  //     case "Dubai":
  //       return Text('Dubai');
  //     case "Sharjah":
  //       return Text('Sharjah');
  //     case "Umm Al Qaiwain":
  //       return Text('Umm Al Qaiwain');
  //     case "Fujairah":
  //       return Text('Fujairah');
  //     case "Ajman":
  //       return Text('Ajman');
  //     case "Ras Al Khaimah":
  //       return Text('Ras Al Khaimah');
  //     default:
  //       return const Center(child: Text("No Data Available"));
  //   }
  // }
}

Widget FinanceSettlementReport(BuildContext context) {
  ScrollController verticalScrollCT = ScrollController();

  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Expanded(
    child: Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 15,
        ),
        child: Column(
          children: [
            Flexible(
              fit: FlexFit.tight,
              child: Container(
                height: height / 1.2,
                // width: width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    Flexible(
                      fit: FlexFit.tight,
                      child: Consumer<MainProvider>(
                          builder: (context, val, child) {
                        return SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                decoration: BoxDecoration(
                                    color: tableblue,
                                    borderRadius: BorderRadius.circular(8)),
                                height: 54,
                                // width: width,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: width / 10,
                                      child: Text(
                                        "Date",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 8,
                                      child: Text(
                                        "Time",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 9,
                                      child: Text(
                                        "Route",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 9,
                                      child: Text(
                                        "Cashier",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 6,
                                      child: Text(
                                        "Salesman",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 6,
                                      child: Text(
                                        "Sales by Card",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 6.5,
                                      child: Text(
                                        "Sales by Credit",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 6,
                                      child: Text(
                                        "Sales by offline Coupen",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 6,
                                      child: Text(
                                        "Sales by online Coupen",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 6,
                                      child: Text(
                                        "Sales by Cash",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 6,
                                      child: Text(
                                        "Penalty",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 6,
                                      child: Text(
                                        "Company Adjustment",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 6,
                                      child: Text(
                                        "Cash Recieved",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 6,
                                      child: Text(
                                        "Credit",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 6,
                                      child: Text(
                                        "Credit Party",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    Scrollbar(
                                      controller: verticalScrollCT,
                                      scrollbarOrientation:
                                          ScrollbarOrientation.right,
                                      thumbVisibility: true,
                                      thickness: 8,
                                      child: SingleChildScrollView(
                                        controller: verticalScrollCT,
                                        physics: const BouncingScrollPhysics(),
                                        padding: const EdgeInsets.only(left: 8),
                                        scrollDirection: Axis.vertical,
                                        child: child,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Flexible(
                                fit: FlexFit.tight,
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.vertical,
                                  child: Consumer<MainProvider>(
                                      builder: (context, val, _) {
                                    return Column(
                                      children: [
                                        Table(
                                          columnWidths: {
                                            0: FixedColumnWidth(width / 10),
                                            1: FixedColumnWidth(width / 8),
                                            2: FixedColumnWidth(width / 9),
                                            3: FixedColumnWidth(width / 9),
                                            4: FixedColumnWidth(width / 6),
                                            5: FixedColumnWidth(width / 6),
                                            6: FixedColumnWidth(width / 6),
                                            7: FixedColumnWidth(width / 6),
                                            8: FixedColumnWidth(width / 6),
                                            9: FixedColumnWidth(width / 6),
                                            10: FixedColumnWidth(width / 6),
                                            11: FixedColumnWidth(width / 6),
                                            12: FixedColumnWidth(width / 6),
                                            13: FixedColumnWidth(width / 6),
                                            14: FixedColumnWidth(width / 5.5),
                                          },
                                          children: List.generate(10, (index) {
                                            Color colorRow = index.isEven
                                                ? Colors.white
                                                : whiteF4F4;
                                            return TableRow(
                                                decoration: BoxDecoration(
                                                  color: colorRow,
                                                ),
                                                children: [
                                                  TableCell(
                                                    child: Container(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsets.only(
                                                                left: width /
                                                                    120),
                                                        child: Text(
                                                          "12/02/2024",
                                                          style: GoogleFonts
                                                              .poppins(
                                                            color: black1111,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize:
                                                                width / 110,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Text(
                                                        "11:54 AM",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: black1111,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: width / 110,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Text(
                                                        "Route 102",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: black1111,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: width / 110,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Text(
                                                        "Sainul Abid",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: black1111,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: width / 110,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Text(
                                                        "Salman Faris",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: black1111,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: width / 110,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Row(
                                                        children: [
                                                          RichText(
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: '170',
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color:
                                                                        black1111,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontSize:
                                                                        width /
                                                                            110,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: ' AED',
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        width /
                                                                            145,
                                                                    fontWeight:
                                                                        wt500,
                                                                    color:
                                                                        grey5454,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            width: 5,
                                                          ),
                                                          Container(
                                                            width: width / 40,
                                                            height: height / 40,
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          5),
                                                              color: blueDBF3,
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                "23",
                                                                style:
                                                                    GoogleFonts
                                                                        .poppins(
                                                                  color:
                                                                      blue2C3F,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontSize:
                                                                      width /
                                                                          120,
                                                                ),
                                                              ),
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Row(
                                                        children: [
                                                          RichText(
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: '170',
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color:
                                                                        black1111,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontSize:
                                                                        width /
                                                                            110,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: ' AED',
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        width /
                                                                            145,
                                                                    fontWeight:
                                                                        wt500,
                                                                    color:
                                                                        grey5454,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            width: 5,
                                                          ),
                                                          Container(
                                                            width: width / 40,
                                                            height: height / 40,
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          5),
                                                              color: blueDBF3,
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                "23",
                                                                style:
                                                                    GoogleFonts
                                                                        .poppins(
                                                                  color:
                                                                      blue2C3F,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontSize:
                                                                      width /
                                                                          120,
                                                                ),
                                                              ),
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment:
                                                          Alignment.center,
                                                      height: height / 15,
                                                      child: Align(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        child: Row(
                                                          children: [
                                                            RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text: '170',
                                                                    style: GoogleFonts
                                                                        .poppins(
                                                                      color:
                                                                          black1111,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      fontSize:
                                                                          width /
                                                                              110,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text:
                                                                        ' AED',
                                                                    style:
                                                                        TextStyle(
                                                                      fontSize:
                                                                          width /
                                                                              145,
                                                                      fontWeight:
                                                                          wt500,
                                                                      color:
                                                                          grey5454,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              width: 5,
                                                            ),
                                                            Container(
                                                              width: width / 40,
                                                              height:
                                                                  height / 40,
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                color: blueDBF3,
                                                              ),
                                                              child: Center(
                                                                child: Text(
                                                                  "23",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color:
                                                                        blue2C3F,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize:
                                                                        width /
                                                                            120,
                                                                  ),
                                                                ),
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        height: height / 15,
                                                        child: Row(
                                                          children: [
                                                            RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text: '170',
                                                                    style: GoogleFonts
                                                                        .poppins(
                                                                      color:
                                                                          black1111,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      fontSize:
                                                                          width /
                                                                              110,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text:
                                                                        ' AED',
                                                                    style:
                                                                        TextStyle(
                                                                      fontSize:
                                                                          width /
                                                                              145,
                                                                      fontWeight:
                                                                          wt500,
                                                                      color:
                                                                          grey5454,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              width: 5,
                                                            ),
                                                            Container(
                                                              width: width / 40,
                                                              height:
                                                                  height / 40,
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                color: blueDBF3,
                                                              ),
                                                              child: Center(
                                                                child: Text(
                                                                  "23",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color:
                                                                        blue2C3F,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize:
                                                                        width /
                                                                            120,
                                                                  ),
                                                                ),
                                                              ),
                                                            )
                                                          ],
                                                        )),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        height: height / 15,
                                                        child: Row(
                                                          children: [
                                                            RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text: '170',
                                                                    style: GoogleFonts
                                                                        .poppins(
                                                                      color:
                                                                          black1111,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      fontSize:
                                                                          width /
                                                                              110,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text:
                                                                        ' AED',
                                                                    style:
                                                                        TextStyle(
                                                                      fontSize:
                                                                          width /
                                                                              145,
                                                                      fontWeight:
                                                                          wt500,
                                                                      color:
                                                                          grey5454,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              width: 5,
                                                            ),
                                                            Container(
                                                              width: width / 40,
                                                              height:
                                                                  height / 40,
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                color: blueDBF3,
                                                              ),
                                                              child: Center(
                                                                child: Text(
                                                                  "23",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color:
                                                                        blue2C3F,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize:
                                                                        width /
                                                                            120,
                                                                  ),
                                                                ),
                                                              ),
                                                            )
                                                          ],
                                                        )),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        height: height / 15,
                                                        child: Row(
                                                          children: [
                                                            RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text: '170',
                                                                    style: GoogleFonts
                                                                        .poppins(
                                                                      color:
                                                                          black1111,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      fontSize:
                                                                          width /
                                                                              110,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text:
                                                                        ' AED',
                                                                    style:
                                                                        TextStyle(
                                                                      fontSize:
                                                                          width /
                                                                              145,
                                                                      fontWeight:
                                                                          wt500,
                                                                      color:
                                                                          grey5454,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              width: 5,
                                                            ),
                                                            Container(
                                                              width: width / 40,
                                                              height:
                                                                  height / 40,
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                color: blueDBF3,
                                                              ),
                                                              child: Center(
                                                                child: Text(
                                                                  "23",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color:
                                                                        blue2C3F,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize:
                                                                        width /
                                                                            120,
                                                                  ),
                                                                ),
                                                              ),
                                                            )
                                                          ],
                                                        )),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        height: height / 15,
                                                        child: Row(
                                                          children: [
                                                            RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text: '170',
                                                                    style: GoogleFonts
                                                                        .poppins(
                                                                      color:
                                                                          black1111,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      fontSize:
                                                                          width /
                                                                              110,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text:
                                                                        ' AED',
                                                                    style:
                                                                        TextStyle(
                                                                      fontSize:
                                                                          width /
                                                                              145,
                                                                      fontWeight:
                                                                          wt500,
                                                                      color:
                                                                          grey5454,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              width: 5,
                                                            ),
                                                            Container(
                                                              width: width / 40,
                                                              height:
                                                                  height / 40,
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                color: blueDBF3,
                                                              ),
                                                              child: Center(
                                                                child: Text(
                                                                  "23",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color:
                                                                        blue2C3F,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize:
                                                                        width /
                                                                            120,
                                                                  ),
                                                                ),
                                                              ),
                                                            )
                                                          ],
                                                        )),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        height: height / 15,
                                                        child: Row(
                                                          children: [
                                                            RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text: '170',
                                                                    style: GoogleFonts
                                                                        .poppins(
                                                                      color:
                                                                          black1111,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      fontSize:
                                                                          width /
                                                                              110,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text:
                                                                        ' AED',
                                                                    style:
                                                                        TextStyle(
                                                                      fontSize:
                                                                          width /
                                                                              145,
                                                                      fontWeight:
                                                                          wt500,
                                                                      color:
                                                                          grey5454,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              width: 5,
                                                            ),
                                                            Container(
                                                              width: width / 40,
                                                              height:
                                                                  height / 40,
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                color: blueDBF3,
                                                              ),
                                                              child: Center(
                                                                child: Text(
                                                                  "23",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color:
                                                                        blue2C3F,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize:
                                                                        width /
                                                                            120,
                                                                  ),
                                                                ),
                                                              ),
                                                            )
                                                          ],
                                                        )),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        height: height / 15,
                                                        child: Row(
                                                          children: [
                                                            RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text: '170',
                                                                    style: GoogleFonts
                                                                        .poppins(
                                                                      color:
                                                                          black1111,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      fontSize:
                                                                          width /
                                                                              110,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text:
                                                                        ' AED',
                                                                    style:
                                                                        TextStyle(
                                                                      fontSize:
                                                                          width /
                                                                              145,
                                                                      fontWeight:
                                                                          wt500,
                                                                      color:
                                                                          grey5454,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              width: 5,
                                                            ),
                                                            Container(
                                                              width: width / 40,
                                                              height:
                                                                  height / 40,
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                color: blueDBF3,
                                                              ),
                                                              child: Center(
                                                                child: Text(
                                                                  "23",
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    color:
                                                                        blue2C3F,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize:
                                                                        width /
                                                                            120,
                                                                  ),
                                                                ),
                                                              ),
                                                            )
                                                          ],
                                                        )),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Text(
                                                        "Sainul Abid",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: black1111,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: width / 110,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ]);
                                          }),
                                        ),
                                        Row(
                                          children: [
                                            Container(
                                              width: width / 6,
                                              alignment: Alignment.centerLeft,
                                              height: height / 20,
                                              color: blueDBF3,
                                              child: Text(
                                                "",
                                                style: GoogleFonts.poppins(
                                                  color: black1111,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 135,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              width: width / 8,
                                              alignment: Alignment.centerLeft,
                                              height: height / 20,
                                              color: blueDBF3,
                                              child: Text(
                                                "",
                                                style: GoogleFonts.poppins(
                                                  color: black1111,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 135,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              width: width / 9,
                                              alignment: Alignment.centerLeft,
                                              height: height / 20,
                                              color: blueDBF3,
                                              child: Text(
                                                "",
                                                style: GoogleFonts.poppins(
                                                  color: black1111,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 135,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              width: width / 9,
                                              alignment: Alignment.centerLeft,
                                              height: height / 20,
                                              color: blueDBF3,
                                              child: Text(
                                                "",
                                                style: GoogleFonts.poppins(
                                                  color: black1111,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 135,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              width: width / 9,
                                              alignment: Alignment.centerLeft,
                                              height: height / 20,
                                              color: blueDBF3,
                                              child: Text(
                                                "",
                                                style: GoogleFonts.poppins(
                                                  color: black1111,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 135,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              width: width / 6,
                                              alignment: Alignment.centerLeft,
                                              height: height / 20,
                                              color: blueDBF3,
                                              child: RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: '1700',
                                                      style: TextStyle(
                                                        fontSize: width / 60,
                                                        fontWeight: wt700,
                                                        color: blue2C3F,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: ' AED',
                                                      style: TextStyle(
                                                        fontSize: width / 120,
                                                        fontWeight: wt700,
                                                        color: blue2C3F,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Container(
                                              width: width / 6,
                                              alignment: Alignment.centerLeft,
                                              height: height / 20,
                                              color: blueDBF3,
                                              child: RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: '1700',
                                                      style: TextStyle(
                                                        fontSize: width / 60,
                                                        fontWeight: wt700,
                                                        color: blue2C3F,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: ' AED',
                                                      style: TextStyle(
                                                        fontSize: width / 120,
                                                        fontWeight: wt700,
                                                        color: blue2C3F,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Container(
                                              width: width / 6,
                                              alignment: Alignment.centerLeft,
                                              height: height / 20,
                                              color: blueDBF3,
                                              child: RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: '1700',
                                                      style: TextStyle(
                                                        fontSize: width / 60,
                                                        fontWeight: wt700,
                                                        color: blue2C3F,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: ' AED',
                                                      style: TextStyle(
                                                        fontSize: width / 120,
                                                        fontWeight: wt700,
                                                        color: blue2C3F,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Container(
                                              width: width / 6,
                                              alignment: Alignment.centerLeft,
                                              height: height / 20,
                                              color: blueDBF3,
                                              child: RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: '1700',
                                                      style: TextStyle(
                                                        fontSize: width / 60,
                                                        fontWeight: wt700,
                                                        color: blue2C3F,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: ' AED',
                                                      style: TextStyle(
                                                        fontSize: width / 120,
                                                        fontWeight: wt700,
                                                        color: blue2C3F,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Container(
                                              width: width / 6,
                                              alignment: Alignment.centerLeft,
                                              height: height / 20,
                                              color: blueDBF3,
                                              child: RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: '1700',
                                                      style: TextStyle(
                                                        fontSize: width / 60,
                                                        fontWeight: wt700,
                                                        color: blue2C3F,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: ' AED',
                                                      style: TextStyle(
                                                        fontSize: width / 120,
                                                        fontWeight: wt700,
                                                        color: blue2C3F,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Container(
                                              width: width / 6,
                                              alignment: Alignment.centerLeft,
                                              height: height / 20,
                                              color: blueDBF3,
                                              child: RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: '1700',
                                                      style: TextStyle(
                                                        fontSize: width / 60,
                                                        fontWeight: wt700,
                                                        color: blue2C3F,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: ' AED',
                                                      style: TextStyle(
                                                        fontSize: width / 120,
                                                        fontWeight: wt700,
                                                        color: blue2C3F,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Container(
                                              width: width / 6,
                                              alignment: Alignment.centerLeft,
                                              height: height / 20,
                                              color: blueDBF3,
                                              child: RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: '1700',
                                                      style: TextStyle(
                                                        fontSize: width / 60,
                                                        fontWeight: wt700,
                                                        color: blue2C3F,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: ' AED',
                                                      style: TextStyle(
                                                        fontSize: width / 120,
                                                        fontWeight: wt700,
                                                        color: blue2C3F,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Container(
                                              width: width / 6,
                                              alignment: Alignment.centerLeft,
                                              height: height / 20,
                                              color: blueDBF3,
                                              child: RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: '1700',
                                                      style: TextStyle(
                                                        fontSize: width / 60,
                                                        fontWeight: wt700,
                                                        color: blue2C3F,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: ' AED',
                                                      style: TextStyle(
                                                        fontSize: width / 120,
                                                        fontWeight: wt700,
                                                        color: blue2C3F,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Container(
                                              width: width / 6,
                                              alignment: Alignment.centerLeft,
                                              height: height / 20,
                                              color: blueDBF3,
                                              child: RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: '1700',
                                                      style: TextStyle(
                                                        fontSize: width / 60,
                                                        fontWeight: wt700,
                                                        color: blue2C3F,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: ' AED',
                                                      style: TextStyle(
                                                        fontSize: width / 120,
                                                        fontWeight: wt700,
                                                        color: blue2C3F,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Container(
                                              width: width / 5.5,
                                              alignment: Alignment.centerLeft,
                                              height: height / 20,
                                              color: blueDBF3,
                                              child: Text(
                                                "",
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 135,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    );
                                  }),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
