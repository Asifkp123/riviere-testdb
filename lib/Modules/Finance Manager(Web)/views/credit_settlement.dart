import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Providers/MainProvider.dart';
import '../Controllers/financeManagerMainProvider.dart';
import '../Controllers/finance_manager_controllers.dart';
import 'Corporate Customers/widgets/custom_tabs_for_FM.dart';

class CreditSettlement extends StatelessWidget {
  CreditSettlement({super.key});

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
      child:
          Consumer<FinanceManagerProvider>(builder: (context, value, child) {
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
            Align(
              alignment: Alignment.centerLeft,
              child: CustomTabBarForFM(
                tabs: _locations,
                onTabChanged: (selectedTab) {
                  value.selectTab(selectedTab);
                },
              ),
            ),
            _getContentForSelectedCategory(selectedCategory, context),
          ],
        );
      }),
    );
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context) {
    switch (category) {
      case "All":
        return CreditSettlementReport(context);
      case "Abu Dhabi":
        return CreditSettlementReport(context);
      case "Dubai":
        return Text('Dubai');
      case "Sharjah":
        return Text('Sharjah');
      case "Umm Al Qaiwain":
        return Text('Umm Al Qaiwain');
      case "Fujairah":
        return Text('Fujairah');
      case "Ajman":
        return Text('Ajman');
      case "Ras Al Khaimah":
        return Text('Ras Al Khaimah');
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
}

Widget CreditSettlementReport(BuildContext context) {
  ScrollController verticalScrollCT = ScrollController();

  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Expanded(
    child: Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15),
        child: Column(
          children: [
            Flexible(
              fit: FlexFit.tight,
              child: SingleChildScrollView(
                controller: verticalScrollCT,
                scrollDirection: Axis.vertical,
                child: Consumer<FinanaceManagerMainProvider>(
                  builder: (context, provider, child) {
                    // Show loading indicator
                    if (provider.isLoading) {
                      return Container(
                        height: height / 2,
                        width: width,
                        alignment: Alignment.center,
                        child: const CircularProgressIndicator(),
                      );
                    }

                    if (provider.filteredSettlementReport.isEmpty) {
                      return Container(
                        height: height / 2,
                        width: width,
                        alignment: Alignment.center,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "No records found",
                              style: GoogleFonts.poppins(
                                color: Colors.black54,
                                fontWeight: FontWeight.w500,
                                fontSize: width / 80,
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                    return Column(
                      children: [
                        // Horizontal Scroll for Header, Table, and Footer
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Header Row
                              Container(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 10),
                                decoration: BoxDecoration(
                                  color: tableblue,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                height: 54,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: width / 20,
                                      child: Text(
                                        "Sl No",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 10,
                                      child: Text(
                                        "Date",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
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
                                          fontSize: 12,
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
                                          fontSize: 12,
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
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 5.8,
                                      child: Text(
                                        "Staff",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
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
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 6,
                                      child: Text(
                                        "Amount Paid",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 6,
                                      child: Text(
                                        "Credit Balance",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Table
                              Table(
                                columnWidths: {
                                  0: FixedColumnWidth(width / 20),  // Sl No
                                  1: FixedColumnWidth(width / 10),  // Date
                                  2: FixedColumnWidth(width / 8),   // Time
                                  3: FixedColumnWidth(width / 9),   // Cashier
                                  4: FixedColumnWidth(width / 9),   // Route
                                  5: FixedColumnWidth(width / 5.8), // Staff
                                  6: FixedColumnWidth(width / 6),   // Credit Amount
                                  7: FixedColumnWidth(width / 6),   // Amount Paid
                                  8: FixedColumnWidth(width / 6),   // Credit Balance
                                },
                                children: List.generate(
                                    provider.filteredSettlementReport.length,
                                        (index) {
                                      Color colorRow =
                                      index.isEven ? Colors.white : whiteF4F4;
                                      final settlement =
                                      provider.filteredSettlementReport[index];
                                      return TableRow(
                                        decoration: BoxDecoration(color: colorRow),
                                        children: [
                                          // Sl No
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.center,
                                              height: height / 15,
                                              child: Padding(
                                                padding:
                                                const EdgeInsets.only(left: 5),
                                                child: Text(
                                                  (index + 1).toString(),
                                                  style: GoogleFonts.poppins(
                                                    color: black1111,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          // Date
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Padding(
                                                padding:
                                                const EdgeInsets.only(left: 5),
                                                child: Consumer<
                                                    FinanaceManagerMainProvider>(
                                                  builder:
                                                      (context, value100, child) {
                                                    return Text(
                                                      settlement.addedDate != null
                                                          ? value100
                                                          .outputDateFormat
                                                          .format(settlement
                                                          .addedDate!)
                                                          : '',
                                                      style: GoogleFonts.poppins(
                                                        color: black1111,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 12,
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
                                          ),
                                          // Time
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Text(
                                                settlement.addedTime ?? '',
                                                style: GoogleFonts.poppins(
                                                  color: black1111,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ),
                                          ),
                                          // Cashier
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Text(
                                                settlement.cashier ?? '',
                                                style: GoogleFonts.poppins(
                                                  color: black1111,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ),
                                          ),
                                          // Route
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Text(
                                                settlement.routeNumber
                                                    ?.join(", ") ??
                                                    '',
                                                style: GoogleFonts.poppins(
                                                  color: black1111,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ),
                                          ),
                                          // Staff
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Text(
                                                settlement.staffName ?? '',
                                                style: GoogleFonts.poppins(
                                                  color: black1111,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ),
                                          ),
                                          // Credit Amount
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: (settlement
                                                          .creditAmount ??
                                                          0)
                                                          .toString(),
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight: wt500,
                                                        color: black1111,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: ' AED',
                                                      style: TextStyle(
                                                        fontSize: 9,
                                                        fontWeight: wt500,
                                                        color: grey5454,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          // Amount Paid
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: (settlement
                                                          .receivedAmount ??
                                                          0)
                                                          .toString(),
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight: wt500,
                                                        color: black1111,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: ' AED',
                                                      style: TextStyle(
                                                        fontSize: 9,
                                                        fontWeight: wt500,
                                                        color: grey5454,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          // Credit Balance
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: (settlement
                                                          .pendingAmount ??
                                                          0)
                                                          .toString(),
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight: wt500,
                                                        color: black1111,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: ' AED',
                                                      style: TextStyle(
                                                        fontSize: 9,
                                                        fontWeight: wt500,
                                                        color: grey5454,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    }),
                              ),
                              // Footer Row
                              Row(
                                children: [
                                  // Empty cells for non-total columns
                                  Container(
                                    width: width / 20,
                                    alignment: Alignment.centerLeft,
                                    height: height / 20,
                                    color: blueDBF3,
                                    child: Text(""),
                                  ),
                                  Container(
                                    width: width / 10,
                                    alignment: Alignment.centerLeft,
                                    height: height / 20,
                                    color: blueDBF3,
                                    child: Text(""),
                                  ),
                                  Container(
                                    width: width / 8,
                                    alignment: Alignment.centerLeft,
                                    height: height / 20,
                                    color: blueDBF3,
                                    child: Text(""),
                                  ),
                                  Container(
                                    width: width / 9,
                                    alignment: Alignment.centerLeft,
                                    height: height / 20,
                                    color: blueDBF3,
                                    child: Text(""),
                                  ),
                                  Container(
                                    width: width / 9,
                                    alignment: Alignment.centerLeft,
                                    height: height / 20,
                                    color: blueDBF3,
                                    child: Text(""),
                                  ),
                                  Container(
                                    width: width / 5.8,
                                    alignment: Alignment.centerLeft,
                                    height: height / 20,
                                    color: blueDBF3,
                                    child: Text(""),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        if (provider.isLoading)
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Center(child: CircularProgressIndicator()),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}