import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../Controllers/head_cashier_controllers.dart';
import '../Corporate Customers/widgets/custom_tabs_for_FM.dart';

class HeadCashierCreditSettlement extends StatelessWidget {
  HeadCashierCreditSettlement({super.key});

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
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Consumer<HeadCashierController>(builder: (context, value, child) {
        String selectedCategory = value.selectedTab;
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Container(
                    height: height / 15,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: blueDBF3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Credit Amount (AED)",
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w400,
                            fontSize: width / 100,
                          ),
                        ),
                        Text(
                          "15,000",
                          style: GoogleFonts.poppins(
                            color: blue2C3F,
                            fontWeight: FontWeight.w700,
                            fontSize: width / 100,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxWT8,
                Expanded(
                  child: Container(
                    height: height / 15,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: blueDBF3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Amount Paid (AED)",
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w400,
                            fontSize: width / 100,
                          ),
                        ),
                        Text(
                          "15,000",
                          style: GoogleFonts.poppins(
                            color: blue2C3F,
                            fontWeight: FontWeight.w700,
                            fontSize: width / 100,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxWT8,
                Expanded(
                  child: Container(
                    height: height / 15,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: blueDBF3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Debit Amount",
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w400,
                            fontSize: width / 100,
                          ),
                        ),
                        Text(
                          "15,000",
                          style: GoogleFonts.poppins(
                            color: blue2C3F,
                            fontWeight: FontWeight.w700,
                            fontSize: width / 100,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxWT8,
                Expanded(
                  child: Container(
                    height: height / 15,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: blueDBF3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Credit Balance",
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w400,
                            fontSize: width / 100,
                          ),
                        ),
                        Text(
                          "15,000",
                          style: GoogleFonts.poppins(
                            color: blue2C3F,
                            fontWeight: FontWeight.w700,
                            fontSize: width / 100,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: height / 40,
            ),
            // Align(
            //   alignment: Alignment.centerLeft,
            //   child: CustomTabBarForFM(
            //     tabs: _locations,
            //     onTabChanged: (selectedTab) {
            //       value.selectTab(selectedTab);
            //     },
            //   ),
            // ),
            CreditSettlementReport(context),
            // _getContentForSelectedCategory(selectedCategory, context),
          ],
        );
      }),
    );
  }

  // Widget _getContentForSelectedCategory(String category, BuildContext context) {
  //   switch (category) {
  //     case "All":
  //       return CreditSettlementReport(context);
  //     case "Abu Dhabi":
  //       return CreditSettlementReport(context);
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

Widget CreditSettlementReport(BuildContext context) {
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
                                          color: Colors.black,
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
                                          color: Colors.black,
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
                                          color: Colors.black,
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
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 6,
                                      child: Text(
                                        "Requested By",
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 8,
                                      child: Text(
                                        "Credit Amount",
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 7,
                                      child: Text(
                                        "Debit Amount",
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 7,
                                      child: Text(
                                        "Amount Paid",
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 110,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 7,
                                      child: Text(
                                        "Credit Balance",
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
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
                                    return Table(
                                      columnWidths: {
                                        0: FixedColumnWidth(width / 10),
                                        1: FixedColumnWidth(width / 8),
                                        2: FixedColumnWidth(width / 9),
                                        3: FixedColumnWidth(width / 10),
                                        4: FixedColumnWidth(width / 7),
                                        5: FixedColumnWidth(width / 6),
                                        6: FixedColumnWidth(width / 7),
                                        7: FixedColumnWidth(width / 7),
                                        8: FixedColumnWidth(width / 7),
                                      },
                                      children: List.generate(10, (index) {
                                        Color colorRow = Colors.white;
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
                                                    padding: EdgeInsets.only(
                                                        left: width / 100),
                                                    child: Text(
                                                      "12/02/2024",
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
                                              ),
                                              TableCell(
                                                child: Container(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  height: height / 15,
                                                  child: Text(
                                                    "12:00PM",
                                                    style: GoogleFonts.poppins(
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
                                                    style: GoogleFonts.poppins(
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
                                                    "Rout 105",
                                                    style: GoogleFonts.poppins(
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
                                                  child: Padding(
                                                    padding: EdgeInsets.only(
                                                        left: width / 50),
                                                    child: Text(
                                                      "Ameen Yasar",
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
                                              ),
                                              TableCell(
                                                child: Container(
                                                  alignment: Alignment.center,
                                                  height: height / 15,
                                                  child: Padding(
                                                    padding: EdgeInsets.only(
                                                        right: width / 50),
                                                    child: Text(
                                                      "1500 AED",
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
                                              ),
                                              TableCell(
                                                child: Container(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  height: height / 15,
                                                  child: Padding(
                                                    padding: EdgeInsets.only(
                                                        left: width / 80),
                                                    child: Text(
                                                      "1500 AED",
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
                                              ),
                                              TableCell(
                                                child: Container(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  height: height / 15,
                                                  child: Text(
                                                    "1500 AED",
                                                    style: GoogleFonts.poppins(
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
                                                    "1500 AED",
                                                    style: GoogleFonts.poppins(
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
