import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../Controllers/head_cashier_controllers.dart';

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
      child: Consumer<HeadCashierProvider>(builder: (context, value, child) {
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
                          NumberFormat("#,##0.00")
                                  .format(value.totalCreditAmount),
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
                          NumberFormat("#,##0.00")
                                  .format(value.totalReceivedAmount),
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
                          NumberFormat("#,##0.00")
                                  .format(value.totalPendingAmount),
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
                    child:
                        Consumer<MainProvider>(builder: (context, val, child) {
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  color: tableblue,
                                  borderRadius: BorderRadius.circular(8)),
                              height: 54,
                              // width: width,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.only(left: 18),
                                    width: width / 9,
                                    child: Text(
                                      "Date",
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 10,
                                    child: Text(
                                      "Time",
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 7,
                                    child: Text(
                                      "Cashier",
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 9,
                                    child: Text(
                                        style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 12),
                                        "Route"),
                                  ),
                                  SizedBox(
                                    width: width / 7,
                                    child: Text(
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                        "Salesman"),
                                  ),
                                  SizedBox(
                                    width: width / 7,
                                    child: Text(
                                      "Credit Amount",
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 9,
                                    child: Text(
                                      "Amount Paid",
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 8,
                                    child: Text(
                                      "Credit Balance",
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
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
                                  child: Consumer<HeadCashierProvider>(
                                    builder: (context, provider, _) {
                                      if (provider.isLoadingSettlements) {
                                        return Center(
                                            child: CircularProgressIndicator(
                                          color: blue3F9D,
                                        ));
                                      }

                                      if (provider
                                          .filteredSettlements.isEmpty) {
                                        return Center(
                                          child: Text(
                                            "No settlements found",
                                            style: GoogleFonts.poppins(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        );
                                      }

                                      return Table(
                                        columnWidths: {
                                          0: FixedColumnWidth(width / 9),
                                          1: FixedColumnWidth(width / 10),
                                          2: FixedColumnWidth(width / 7),
                                          3: FixedColumnWidth(width / 9),
                                          4: FixedColumnWidth(width / 7),
                                          5: FixedColumnWidth(width / 7),
                                          6: FixedColumnWidth(width / 9),
                                          7: FixedColumnWidth(width / 8),
                                        },
                                        children: provider.filteredSettlements
                                            .map((settlement) {
                                          bool isEven = provider
                                              .filteredSettlements
                                              .indexOf(settlement)
                                              .isEven;
                                          return TableRow(
                                            decoration: BoxDecoration(
                                              color: isEven
                                                  ? Colors.white
                                                  : whiteF4F4,
                                            ),
                                            children: [
                                              TableCell(
                                                child: Container(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  height: height / 15,
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 18),
                                                  child: Text(
                                                    DateFormat('dd/MM/yyyy')
                                                        .format(settlement
                                                            .settlementDate),
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12,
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
                                                    DateFormat('hh:mm a')
                                                        .format(settlement
                                                            .settlementDate),
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12,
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
                                                    settlement.addedByName,
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12,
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
                                                    settlement.salesmanRoute,
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12,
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
                                                    settlement.salesmanName,
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12,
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
                                                    "${settlement.totalCredit.toStringAsFixed(2)} AED",
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12,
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
                                                    "${settlement.receivedAmount.toStringAsFixed(2)} AED",
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12,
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
                                                    "${settlement.pendingAmount.toStringAsFixed(2)} AED",
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          );
                                        }).toList(),
                                      );
                                    },
                                  )),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ],
              ),
            
            ),
            )
          ],
        ),
      ),
    ),
  );
}
