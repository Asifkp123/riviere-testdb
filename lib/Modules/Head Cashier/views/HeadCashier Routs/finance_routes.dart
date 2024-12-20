import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/homeScreenForHeadCashier.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Providers/MainProvider.dart';

class HeadCashierRoutes extends StatelessWidget {
  HeadCashierRoutes({super.key});

  ScrollController verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: StatusCard(title: 'Pending', count: 62)),
            sizedBoxWT15,
            Expanded(child: StatusCard(title: 'Completed', count: 60)),
            sizedBoxWT15,
            Expanded(
              child: StatusCard(
                title: 'Pending Routs',
                count: 2,
                textColor: red30000,
              ),
            ),
          ],
        ),
        SizedBox(height: 20),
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
                  child: Consumer<MainProvider>(builder: (context, val, child) {
                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.only(left: 8),
                            decoration: BoxDecoration(
                                color: tableblue,
                                borderRadius: BorderRadius.circular(8)),
                            height: 54,
                            // width: width,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: width / 6,
                                  child: Text(
                                    "Routs",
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
                                  width: width / 7,
                                  child: Text(
                                    "Received Amount",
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
                                    "Credit Amount",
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
                                    "Received by",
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
                                  return Table(
                                    border: TableBorder(
                                        horizontalInside:
                                            BorderSide(color: grey, width: .5)),
                                    columnWidths: {
                                      0: FixedColumnWidth(width / 6),
                                      1: FixedColumnWidth(width / 6),
                                      2: FixedColumnWidth(width / 6),
                                      3: FixedColumnWidth(width / 8),
                                      4: FixedColumnWidth(width / 6),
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
                                              alignment: Alignment.center,
                                              height: height / 13,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 5,
                                                                right: 5),
                                                        child: Image.asset(
                                                          "assets/images/timeline.png",
                                                          scale: 5,
                                                        ),
                                                      ),
                                                      Text(
                                                        "Rout 105",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: black1111,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: width / 100,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            left: 5),
                                                    child: Text(
                                                      index == 0
                                                          ? "Driver : Sainul Abid"
                                                          : "Region",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: black1111,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        fontSize: width / 110,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              // color: Colors.blueGrey,
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Text(
                                                "Muhammed Naushad",
                                                style: GoogleFonts.poppins(
                                                  color: black1111,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: width / 110,
                                                ),
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              // color: Colors.red,
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Padding(
                                                padding: EdgeInsets.only(
                                                    left: width / 30),
                                                child: RichText(
                                                  text: TextSpan(
                                                    children: [
                                                      TextSpan(
                                                        text: '170',
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: black1111,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: width / 100,
                                                        ),
                                                      ),
                                                      TextSpan(
                                                        text: ' AED',
                                                        style: TextStyle(
                                                          fontSize: width / 145,
                                                          fontWeight: wt500,
                                                          color: grey5454,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              // color: Colors.blueGrey,
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: '170',
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: black1111,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: width / 100,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: ' AED',
                                                      style: TextStyle(
                                                        fontSize: width / 145,
                                                        fontWeight: wt500,
                                                        color: grey5454,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              // color: Colors.red,
                                              alignment: Alignment.center,
                                              height: height / 15,
                                              child: Text(
                                                "Muhammed Naushad",
                                                style: GoogleFonts.poppins(
                                                  color: black1111,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 110,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    }),
                                  );
                                })),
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
    );
  }
}
