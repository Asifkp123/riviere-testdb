import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/financeManagerMainProvider.dart';

import '../../../Constants/fontWeights.dart';
import '../../../Providers/MainProvider.dart';

class FinanceRoutes extends StatelessWidget {
  FinanceRoutes({super.key});

  ScrollController verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {
    final value = Provider.of<FinanaceManagerMainProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    print('this ss ss  s s s s s');
    return Column(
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
                                  width: width / 8,
                                  child: Text(
                                    "Sl No",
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
                                    "Staff",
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
                                  return value.filteredSettlements == null ||
                                          value.filteredSettlements!.isEmpty
                                      ? Center(
                                          child: Text(
                                            "No data available",
                                            style: GoogleFonts.poppins(
                                              fontSize: width / 80,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                        )
                                      : Table(
                                          columnWidths: {
                                            0: FixedColumnWidth(
                                                width / 8), // Sl No
                                            1: FixedColumnWidth(
                                                width / 6), // Routes
                                            2: FixedColumnWidth(
                                                width / 6), // Staff
                                            3: FixedColumnWidth(
                                                width / 7), // Received Amount
                                            4: FixedColumnWidth(
                                                width / 6), // Credit Amount
                                            5: FixedColumnWidth(
                                                width / 6), // Received by
                                          },
                                          children: List.generate(
                                              value.filteredSettlements
                                                      ?.length ??
                                                  0, (index) {
                                            Color colorRow = Colors.white;
                                            final settlement = value
                                                .filteredSettlements![index];

                                            return TableRow(
                                              decoration: BoxDecoration(
                                                color: colorRow,
                                              ),
                                              children: [
                                                // Sl No
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.center,
                                                    height: height / 13,
                                                    child: Text(
                                                      "${index + 1}",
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
                                                // Routes
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.center,
                                                    height: height / 13,
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      left: 5,
                                                                      right: 5),
                                                              child:
                                                                  Image.asset(
                                                                "assets/images/timeline.png",
                                                                scale: 5,
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: Text(
                                                                settlement
                                                                        .routeNumber
                                                                        .isNotEmpty
                                                                    ? "Route ${settlement.routeNumber.join(', ')}"
                                                                    : "No Route",
                                                                style:
                                                                    GoogleFonts
                                                                        .poppins(
                                                                  color:
                                                                      black1111,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontSize:
                                                                      width /
                                                                          100,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                // Staff
                                                TableCell(
                                                  child: Container(
                                                    // color: Colors.blueGrey,
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    height: height / 15,
                                                    child: Text(
                                                      settlement.staffName,
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: black1111,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        fontSize: width / 110,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                // Received Amount
                                                TableCell(
                                                  child: Container(
                                                    // color: Colors.red,
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    height: height / 15,
                                                    child: Padding(
                                                      padding: EdgeInsets.only(
                                                          left: width / 30),
                                                      child: RichText(
                                                        text: TextSpan(
                                                          children: [
                                                            TextSpan(
                                                              text:
                                                                  '${settlement.cashReceived.toStringAsFixed(1)}',
                                                              style: TextStyle(
                                                                fontSize:
                                                                    width / 70,
                                                                fontWeight:
                                                                    wt600,
                                                                color:
                                                                    black1111,
                                                              ),
                                                            ),
                                                            TextSpan(
                                                              text: ' AED',
                                                              style: TextStyle(
                                                                fontSize:
                                                                    width / 110,
                                                                fontWeight:
                                                                    wt600,
                                                                color: grey5454,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                // Credit Amount
                                                TableCell(
                                                  child: Container(
                                                    // color: Colors.blueGrey,
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    height: height / 15,
                                                    child: RichText(
                                                      text: TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text:
                                                                '${settlement.pendingAmount.toStringAsFixed(1)}',
                                                            style: TextStyle(
                                                              fontSize:
                                                                  width / 70,
                                                              fontWeight: wt600,
                                                              color: black1111,
                                                            ),
                                                          ),
                                                          TextSpan(
                                                            text: ' AED',
                                                            style: TextStyle(
                                                              fontSize:
                                                                  width / 110,
                                                              fontWeight: wt600,
                                                              color: grey5454,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                // Received by
                                                TableCell(
                                                  child: Container(
                                                    // color: Colors.red,
                                                    alignment: Alignment.center,
                                                    height: height / 15,
                                                    child: Text(
                                                      settlement.cashier,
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
