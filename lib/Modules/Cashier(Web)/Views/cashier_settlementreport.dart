import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activityLogs/activities_new_structure/activities_new_structure_dashboard.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/my_functions.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../Controllers/casher_controller.dart';
import '../Controllers/cashierSettlementProvider.dart';
import '../widgets/PaginationForSettlementWidget.dart';

class CashierSettlementReport extends StatelessWidget {
  CashierSettlementReport({super.key});

  final ScrollController verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider =
          Provider.of<CashierSettlementProvider>(context, listen: false);
      provider.fetchSettlements(isRefresh: true, from: 'cashier');
      provider.fetchTotalDocCount(from: "cashier");
    });

    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: whiteFFFF,
          leading: InkWell(
            onTap: () {
              back(context);
            },
            child: const Icon(Icons.keyboard_arrow_left_sharp),
          ),
          title: Text(
            "Settlement Report",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w500,
              fontSize: 18,
              color: black1111,
            ),
          ),
        ),
        backgroundColor: whiteF4F4,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                height: height / 10,
                width: width,
                decoration: const BoxDecoration(color: whiteFFFF),
                child: Row(
                  children: [
                    Consumer<CashierSettlementProvider>(
                        builder: (context, value, child) {
                      return Container(
                        height: 60,
                        width: width / 7.8,
                        decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(4)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text_Widget(
                              text: "Sales by Card(AED)",
                              fontSize: 10,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            sizedBoxHT8,
                            Text_Widget(
                              text:
                                  '${value.settlements.fold(0.0, (sum, item) => sum + item.salesByCard)}',
                              fontSize: 14,
                              fontweight: wt700,
                              color: blue3F9D,
                            ),
                          ],
                        ),
                      );
                    }),
                    SizedBox(
                      width: width / 160,
                    ),
                    Consumer<CashierSettlementProvider>(
                        builder: (context, value, child) {
                      return Container(
                        height: 60,
                        width: width / 7.8,
                        decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(4)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text_Widget(
                              text: " Sales by Cash(AED)",
                              fontSize: 10,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            sizedBoxHT8,
                            Text_Widget(
                              text:
                                  '${value.settlements.fold(0.0, (sum, item) => sum + item.salesByCash)}',
                              fontSize: 14,
                              fontweight: wt700,
                              color: blue3F9D,
                            ),
                          ],
                        ),
                      );
                    }),
                    SizedBox(
                      width: width / 160,
                    ),
                    Consumer<CashierSettlementProvider>(
                        builder: (context, value, child) {
                      return Container(
                        height: 60,
                        width: width / 7.8,
                        decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(4)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text_Widget(
                              text: " Received Amount(AED)",
                              fontSize: 10,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            sizedBoxHT8,
                            Text_Widget(
                              text:
                                  '${value.settlements.fold(0.0, (sum, item) => sum + item.cashReceived)}',
                              fontSize: 14,
                              fontweight: wt700,
                              color: blue3F9D,
                            ),
                          ],
                        ),
                      );
                    }),

                    const Spacer(),

                    Consumer<CashierSettlementProvider>(
                      builder: (context, value10, child) {
                        return Container(
                          height: 40,
                          width: width / 4,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(30),
                            border:
                                Border.all(color: grey9B9B.withOpacity(0.5)),
                          ),
                          child: TextField(
                            controller: value10.searchController,
                            decoration: InputDecoration(
                              contentPadding:
                                  const EdgeInsets.only(left: 10, bottom: 8),
                              border: InputBorder.none,
                              hintText: "Search Name",
                              hintStyle: GoogleFonts.poppins(
                                color: grey5454,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                            onChanged: (value) {
                              Provider.of<CashierSettlementProvider>(context,
                                      listen: false)
                                  .setSearchQuery(value);
                            },
                          ),
                        );
                      },
                    ),
                    // SizedBox(width: width / 80),
                    // Consumer<CashierSettlementProvider>(
                    //   builder: (context, provider, child) => GestureDetector(
                    //     onTap: () {
                    //       provider.setSearchQuery(provider.searchController.text);
                    //     },
                    //     child: Container(
                    //       padding: const EdgeInsets.symmetric(horizontal: 15),
                    //       height: 40,
                    //       decoration: BoxDecoration(
                    //         borderRadius: BorderRadius.circular(30),
                    //         color: blue2C3F,
                    //       ),
                    //       child: Row(
                    //         mainAxisAlignment: MainAxisAlignment.center,
                    //         children: [
                    //           Text(
                    //             "Search",
                    //             style: GoogleFonts.poppins(
                    //               fontWeight: FontWeight.w500,
                    //               fontSize: 14,
                    //               color: whiteFFFF,
                    //             ),
                    //           ),
                    //           const SizedBox(width: 5),
                    //           const Icon(
                    //             Icons.search_rounded,
                    //             color: whiteFFFF,
                    //             size: 18,
                    //           ),
                    //         ],
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    SizedBox(width: width / 80),
                    const DatePickersettlement(),
                    SizedBox(width: width / 80),
                    Consumer<CashierSettlementProvider>(
                      builder: (context, value10, child) {
                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            fixedSize: Size(
                              width / 40,
                              width / 40,
                            ),
                            maximumSize: Size(
                              width / 40,
                              width / 40,
                            ),
                            minimumSize: Size(
                              width / 40,
                              width / 40,
                            ),
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30)),
                          ),
                          onPressed: () {
                            value10.startSettlementDate = null;
                            value10.endSettlementDate = null;
                            value10.resetAndFetchPendingTaskProvider(
                                from: "cashier");
                          },
                          child: Container(
                            width: width / 17,
                            height: height / 17,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.blue,
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2)),
                                BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    blurRadius: 6,
                                    spreadRadius: -0.25,
                                    offset: const Offset(0, 4)),
                              ],
                            ),
                            child: Icon(Icons.replay,
                                color: Colors.white, size: width / 50),
                          ),
                        );
                      },
                    ),
                    SizedBox(width: width / 160),
                    Consumer<CashierSettlementProvider>(
                      builder: (context83, value10200, child) {
                        return InkWell(
                          onTap: () {
                            value10200.generateExcel();
                          },
                          child: Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: whiteFFFF,
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      const Color(0xFF000000).withOpacity(0.2),
                                  offset: const Offset(0, 4),
                                  blurRadius: 4,
                                  spreadRadius: -1,
                                ),
                              ],
                            ),
                            child: Image.asset(
                              "assets/icons/excel.png",
                              scale: 5,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: height / 30),
              Flexible(
                fit: FlexFit.tight,
                child: Container(
                  height: height / 1.2,
                  width: width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      Flexible(
                        fit: FlexFit.tight,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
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
                                        "Route",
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
                                      width: width / 6,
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
                                        "Sales by Card",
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
                                        "Corporate Customer",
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
                                        "Sales by Cash",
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
                                        "Received Amount",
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
                                        "Receivable Amount",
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
                                        "Credit",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    // SizedBox(
                                    //   width: width / 5.5,
                                    //   child: Text(
                                    //     "Credit Party",
                                    //     style: GoogleFonts.poppins(
                                    //       color: black1111,
                                    //       fontWeight: FontWeight.w500,
                                    //       fontSize: 12,
                                    //     ),
                                    //   ),
                                    // ),
                                  ],
                                ),
                              ),
                              Flexible(
                                fit: FlexFit.tight,
                                child: SingleChildScrollView(
                                  controller: verticalScrollCT,
                                  scrollDirection: Axis.vertical,
                                  child: Consumer<CashierSettlementProvider>(
                                    builder: (context, provider, child) {
                                      if (provider.isLoading &&
                                          provider.settlements.isEmpty) {
                                        return const Center(
                                            child: CircularProgressIndicator());
                                      }

                                      if (provider.settlements.isEmpty) {
                                        return Container(
                                          height: height / 2,
                                          width: width,
                                          alignment: Alignment.center,
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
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

                                      double totalSalesByCard =
                                          provider.settlements.fold(
                                              0.0,
                                              (sum, item) =>
                                                  sum + item.salesByCard);
                                      double totalSalesByCredit =
                                          provider.settlements.fold(
                                              0.0,
                                              (sum, item) =>
                                                  sum + item.salesByCredit);
                                      double totalSalesByCash =
                                          provider.settlements.fold(
                                              0.0,
                                              (sum, item) =>
                                                  sum + item.salesByCash);
                                      double totalCredit = provider.settlements
                                          .fold(0.0,
                                              (sum, item) => sum + item.credit);

                                      return Column(
                                        children: [
                                          Table(
                                            columnWidths: {
                                              0: FixedColumnWidth(width / 20),
                                              1: FixedColumnWidth(width / 10),
                                              2: FixedColumnWidth(width / 8),
                                              3: FixedColumnWidth(width / 9),
                                              4: FixedColumnWidth(width / 9),
                                              5: FixedColumnWidth(width / 5.8),
                                              6: FixedColumnWidth(width / 6),
                                              7: FixedColumnWidth(width / 6),
                                              8: FixedColumnWidth(width / 6),
                                              9: FixedColumnWidth(width / 6),
                                              10: FixedColumnWidth(width / 6),
                                              11: FixedColumnWidth(width / 6),
                                              // 12: FixedColumnWidth(width / 5.5),
                                            },
                                            children: List.generate(
                                                provider.settlements.length,
                                                (index) {
                                              Color colorRow = index.isEven
                                                  ? Colors.white
                                                  : whiteF4F4;
                                              final settlement =
                                                  provider.settlements[index];
                                              return TableRow(
                                                decoration: BoxDecoration(
                                                    color: colorRow),
                                                children: [
                                                  TableCell(
                                                    child: Container(
                                                      alignment:
                                                          Alignment.center,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(left: 5),
                                                        child: Text(
                                                          "${provider.pageSize * (provider.currentPageIndex - 1) + index + 1}",
                                                          style: GoogleFonts
                                                              .poppins(
                                                            color: black1111,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 12,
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
                                                        padding:
                                                            const EdgeInsets
                                                                .only(left: 5),
                                                        child: Consumer<
                                                            CashierSettlementProvider>(
                                                          builder: (context,
                                                              value100, child) {
                                                            return Text(
                                                              value100
                                                                  .outputDateFormat
                                                                  .format(settlement
                                                                      .addedDate),
                                                              style: GoogleFonts
                                                                  .poppins(
                                                                color:
                                                                    black1111,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontSize: 12,
                                                              ),
                                                            );
                                                          },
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
                                                        settlement.addedTime,
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: black1111,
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
                                                        settlement.routeNumber
                                                            .join(", "),
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: black1111,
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
                                                        settlement.cashier,
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: black1111,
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
                                                        settlement.salesman,
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: black1111,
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
                                                      child: Row(
                                                        children: [
                                                          RichText(
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: settlement
                                                                      .salesByCard
                                                                      .toStringAsFixed(
                                                                          2),
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        12,
                                                                    fontWeight:
                                                                        wt500,
                                                                    color:
                                                                        black1111,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: ' AED',
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize: 9,
                                                                    fontWeight:
                                                                        wt500,
                                                                    color:
                                                                        grey5454,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                              width: 5),
                                                          Container(
                                                            width: width / 30,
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
                                                                settlement
                                                                    .salesByCardCount
                                                                    .toString(),
                                                                style:
                                                                    GoogleFonts
                                                                        .poppins(
                                                                  color:
                                                                      blue2C3F,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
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
                                                                  text: settlement
                                                                      .salesByCredit
                                                                      .toStringAsFixed(
                                                                          2),
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        12,
                                                                    fontWeight:
                                                                        wt500,
                                                                    color:
                                                                        black1111,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: ' AED',
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize: 9,
                                                                    fontWeight:
                                                                        wt500,
                                                                    color:
                                                                        grey5454,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                              width: 5),
                                                          Container(
                                                            width: width / 30,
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
                                                                settlement
                                                                    .salesByCreditCount
                                                                    .toString(),
                                                                style:
                                                                    GoogleFonts
                                                                        .poppins(
                                                                  color:
                                                                      blue2C3F,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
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
                                                                  text: settlement
                                                                      .salesByCash
                                                                      .toStringAsFixed(
                                                                          2),
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        12,
                                                                    fontWeight:
                                                                        wt500,
                                                                    color:
                                                                        black1111,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: ' AED',
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize: 9,
                                                                    fontWeight:
                                                                        wt500,
                                                                    color:
                                                                        grey5454,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                              width: 5),
                                                          Container(
                                                            width: width / 30,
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
                                                                settlement
                                                                    .salesByCashCount
                                                                    .toString(),
                                                                style:
                                                                    GoogleFonts
                                                                        .poppins(
                                                                  color:
                                                                      blue2C3F,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Text(
                                                        settlement.cashReceived
                                                            .toStringAsFixed(2),
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: black1111,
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
                                                        settlement
                                                            .receivableAmount
                                                            .toStringAsFixed(2),
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: black1111,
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
                                                      child: Row(
                                                        children: [
                                                          RichText(
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: settlement
                                                                      .pendingAmount
                                                                      .toStringAsFixed(
                                                                          2),
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        12,
                                                                    fontWeight:
                                                                        wt500,
                                                                    color:
                                                                        black1111,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: ' AED',
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize: 9,
                                                                    fontWeight:
                                                                        wt500,
                                                                    color:
                                                                        grey5454,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  // TableCell(
                                                  //   child: Container(
                                                  //     alignment: Alignment.centerLeft,
                                                  //     height: height / 15,
                                                  //     child: Padding(
                                                  //       padding: const EdgeInsets.only(left: 20),
                                                  //       child: Text(
                                                  //         settlement.cashier,
                                                  //         style: GoogleFonts.poppins(
                                                  //           color: black1111,
                                                  //           fontWeight: FontWeight.w500,
                                                  //           fontSize: 12,
                                                  //         ),
                                                  //       ),
                                                  //     ),
                                                  //   ),
                                                  // ),
                                                ],
                                              );
                                            }),
                                          ),
                                          if (provider.isLoading)
                                            const Padding(
                                              padding: EdgeInsets.all(8.0),
                                              child: Center(
                                                  child:
                                                      CircularProgressIndicator()),
                                            ),

                                          ///commented on 5/7/2025 ,don't remove
                                          // Row(
                                          //   children: [
                                          //     Container(
                                          //       width: width / 20,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: Text(
                                          //         "",
                                          //         style: GoogleFonts.poppins(
                                          //           color: black1111,
                                          //           fontWeight: FontWeight.w500,
                                          //           fontSize: 12,
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 10,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: Text(
                                          //         "",
                                          //         style: GoogleFonts.poppins(
                                          //           color: black1111,
                                          //           fontWeight: FontWeight.w500,
                                          //           fontSize: 12,
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 8,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: Text(
                                          //         "",
                                          //         style: GoogleFonts.poppins(
                                          //           color: black1111,
                                          //           fontWeight: FontWeight.w500,
                                          //           fontSize: 12,
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 9,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: Text(
                                          //         "",
                                          //         style: GoogleFonts.poppins(
                                          //           color: black1111,
                                          //           fontWeight: FontWeight.w500,
                                          //           fontSize: 12,
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 9,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: Text(
                                          //         "",
                                          //         style: GoogleFonts.poppins(
                                          //           color: black1111,
                                          //           fontWeight: FontWeight.w500,
                                          //           fontSize: 12,
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 6,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: Text(
                                          //         "",
                                          //         style: GoogleFonts.poppins(
                                          //           color: black1111,
                                          //           fontWeight: FontWeight.w500,
                                          //           fontSize: 12,
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 6,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: RichText(
                                          //         text: TextSpan(
                                          //           children: [
                                          //             TextSpan(
                                          //               text: totalSalesByCard.toString(),
                                          //               style: TextStyle(
                                          //                 fontSize: 12,
                                          //                 fontWeight: wt700,
                                          //                 color: blue2C3F,
                                          //               ),
                                          //             ),
                                          //             TextSpan(
                                          //               text: ' AED',
                                          //               style: TextStyle(
                                          //                 fontSize: 9,
                                          //                 fontWeight: wt700,
                                          //                 color: blue2C3F,
                                          //               ),
                                          //             ),
                                          //           ],
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 6,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: RichText(
                                          //         text: TextSpan(
                                          //           children: [
                                          //             TextSpan(
                                          //               text: totalSalesByCredit.toString(),
                                          //               style: TextStyle(
                                          //                 fontSize: 12,
                                          //                 fontWeight: wt700,
                                          //                 color: blue2C3F,
                                          //               ),
                                          //             ),
                                          //             TextSpan(
                                          //               text: ' AED',
                                          //               style: TextStyle(
                                          //                 fontSize: 9,
                                          //                 fontWeight: wt700,
                                          //                 color: blue2C3F,
                                          //               ),
                                          //             ),
                                          //           ],
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 6,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: RichText(
                                          //         text: TextSpan(
                                          //           children: [
                                          //             TextSpan(
                                          //               text: totalSalesByCash.toString(),
                                          //               style: TextStyle(
                                          //                 fontSize: 12,
                                          //                 fontWeight: wt700,
                                          //                 color: blue2C3F,
                                          //               ),
                                          //             ),
                                          //             TextSpan(
                                          //               text: ' AED',
                                          //               style: TextStyle(
                                          //                 fontSize: 9,
                                          //                 fontWeight: wt700,
                                          //                 color: blue2C3F,
                                          //               ),
                                          //             ),
                                          //           ],
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 6,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: RichText(
                                          //         text: TextSpan(
                                          //           children: [
                                          //             TextSpan(
                                          //               text: totalCredit.toString(),
                                          //               style: TextStyle(
                                          //                 fontSize: 12,
                                          //                 fontWeight: wt700,
                                          //                 color: blue2C3F,
                                          //               ),
                                          //             ),
                                          //             TextSpan(
                                          //               text: ' AED',
                                          //               style: TextStyle(
                                          //                 fontSize: 9,
                                          //                 fontWeight: wt700,
                                          //                 color: blue2C3F,
                                          //               ),
                                          //             ),
                                          //           ],
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 5.5,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: Text(
                                          //         "",
                                          //         style: GoogleFonts.poppins(
                                          //           color: black1111,
                                          //           fontWeight: FontWeight.w500,
                                          //           fontSize: 12,
                                          //         ),
                                          //       ),
                                          //     ),
                                          //   ],
                                          // ),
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
                      const PaginationForSettlementWidget(
                        from: "cashier",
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
}

// class DatePickersettlement extends StatelessWidget {
//   const DatePickersettlement();
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(color: Colors.grey),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             offset: const Offset(0, 4),
//             blurRadius: 8,
//             spreadRadius: -2,
//           ),
//         ],
//       ),
//       child: Consumer<CashierProvider>(
//         builder: (context, dateProvider, _) => Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             GestureDetector(
//               onTap: () => _showDatePicker(context, dateProvider),
//               child: Text(
//                 dateProvider.selectedsettlementdate.isEmpty
//                     ? 'Today'
//                     : dateProvider.selectedsettlementdate,
//                 style: const TextStyle(fontSize: 14),
//               ),
//             ),
//             const SizedBox(width: 25),
//             const Icon(Icons.calendar_month),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Future<void> _showDatePicker(
//       BuildContext context, CashierProvider dateProvider) async {
//     final DateTime? pickedDate = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2101),
//     );
//
//     if (pickedDate != null) {
//       final formattedDate =
//           "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
//       dateProvider.selectSettlementDate(formattedDate);
//       Provider.of<CashierSettlementProvider>(context, listen: false)
//           .setDateFilter(formattedDate);
//     }
//   }
// }

class DatePickersettlement extends StatelessWidget {
  const DatePickersettlement();

  @override
  Widget build(BuildContext context) {
    return Consumer<CashierSettlementProvider>(
      builder: (context, dateProvider, _) => GestureDetector(
        // onTap: () => _showDatePicker(context, dateProvider),
        onTap: () async {
          PickerDateRange? pickedRange;

          final startController = TextEditingController(
            text: dateProvider.startSettlementDate != null
                ? "${dateProvider.startSettlementDate!.day.toString().padLeft(2, '0')}/${dateProvider.startSettlementDate!.month.toString().padLeft(2, '0')}/${dateProvider.startSettlementDate!.year}"
                : "",
          );
          final endController = TextEditingController(
            text: dateProvider.endSettlementDate != null
                ? "${dateProvider.endSettlementDate!.day.toString().padLeft(2, '0')}/${dateProvider.endSettlementDate!.month.toString().padLeft(2, '0')}/${dateProvider.endSettlementDate!.year}"
                : "",
          );

          await showDialog(
            barrierDismissible: false,
            context: context,
            builder: (dialogContext) {
              bool isManual = false;
              String? startError;
              String? endError;

              DateTime? parseDate(String text) {
                try {
                  final parts = text.trim().split('/');
                  if (parts.length != 3) return null;
                  final day = int.parse(parts[0]);
                  final month = int.parse(parts[1]);
                  final year = int.parse(parts[2]);
                  if (month < 1 || month > 12) return null;
                  if (day < 1 || day > 31) return null;
                  if (year < 2000 || year > 2100) return null;
                  return DateTime(year, month, day);
                } catch (_) {
                  return null;
                }
              }

              return StatefulBuilder(
                builder: (context, setDialogState) {
                  return AlertDialog(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isManual ? "Enter Dates" : "Select Date Range",
                          style: const TextStyle(fontSize: 16),
                        ),
                        IconButton(
                          icon: Icon(
                            isManual ? Icons.calendar_month : Icons.edit,
                            color: Colors.blue,
                          ),
                          onPressed: () {
                            setDialogState(() {
                              isManual = !isManual;
                              startError = null;
                              endError = null;
                            });
                          },
                        ),
                      ],
                    ),
                    content: SizedBox(
                      width: 320,
                      height: 300,
                      child: isManual
                          ? Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const SizedBox(height: 20),

                                // From Date
                                TextField(
                                  controller: startController,
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                    LengthLimitingTextInputFormatter(8),
                                    DateInputFormatter(),
                                  ],
                                  decoration: InputDecoration(
                                    labelText: "From Date (DD/MM/YYYY)",
                                    hintText: "01/01/2025",
                                    errorText: startError,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  onChanged: (_) {
                                    setDialogState(() => startError = null);
                                  },
                                ),

                                const SizedBox(height: 20),

                                // To Date
                                TextField(
                                  controller: endController,
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                    LengthLimitingTextInputFormatter(8),
                                    DateInputFormatter(),
                                  ],
                                  decoration: InputDecoration(
                                    labelText: "To Date (DD/MM/YYYY)",
                                    hintText: "30/01/2025",
                                    errorText: endError,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  onChanged: (_) {
                                    setDialogState(() => endError = null);
                                  },
                                ),
                              ],
                            )
                          : SfDateRangePicker(
                              selectionMode: DateRangePickerSelectionMode.range,
                              initialSelectedRange:
                                  dateProvider.startSettlementDate != null &&
                                          dateProvider.endSettlementDate != null
                                      ? PickerDateRange(
                                          dateProvider.startSettlementDate!,
                                          dateProvider.endSettlementDate!)
                                      : null,
                              minDate: DateTime(2020),
                              maxDate: DateTime.now(),
                              onSelectionChanged:
                                  (DateRangePickerSelectionChangedArgs args) {
                                setDialogState(() {
                                  pickedRange = args.value;
                                });
                              },
                            ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext),
                        child: const Text("Cancel",
                            style: TextStyle(color: Colors.red)),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          if (isManual) {
                            // ── Manual validation ──
                            final start = parseDate(startController.text);
                            final end = parseDate(endController.text);
                            bool hasError = false;

                            if (start == null) {
                              setDialogState(() =>
                                  startError = "Invalid date (DD/MM/YYYY)");
                              hasError = true;
                            }
                            if (end == null) {
                              setDialogState(
                                  () => endError = "Invalid date (DD/MM/YYYY)");
                              hasError = true;
                            }
                            if (!hasError && end!.isBefore(start!)) {
                              setDialogState(() => endError =
                                  "End date must be after start date");
                              hasError = true;
                            }
                            if (!hasError && start!.isAfter(DateTime.now())) {
                              setDialogState(() => startError =
                                  "Start date cannot be future date");
                              hasError = true;
                            }
                            if (hasError) return;

                            Navigator.pop(dialogContext);
                            dateProvider.startSettlementDate = start!;
                            dateProvider.endSettlementDate = end!;
                            dateProvider.resetAndFetchPendingTaskProvider(
                                from: 'cashier');
                          } else {
                            // ── Picker validation ──
                            if (pickedRange == null ||
                                pickedRange!.startDate == null) return;

                            final selectedStart = pickedRange!.startDate!;
                            final selectedEnd =
                                pickedRange!.endDate ?? selectedStart;

                            Navigator.pop(dialogContext);
                            dateProvider.startSettlementDate = selectedStart;
                            dateProvider.endSettlementDate = selectedEnd;
                            dateProvider.resetAndFetchPendingTaskProvider(
                                from: 'cashier');
                          }
                        },
                        child: const Text("OK"),
                      ),
                    ],
                  );
                },
              );
            },
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.grey),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                offset: const Offset(0, 4),
                blurRadius: 8,
                spreadRadius: -2,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                dateProvider.startSettlementDate == null ||
                        dateProvider.endSettlementDate == null
                    ? "Filter by Date"
                    : "${DateFormat('dd MMM yyyy').format(dateProvider.startSettlementDate!)}-${dateProvider.endSettlementDate == null ? "End Date" : DateFormat('dd MMM yyyy').format(dateProvider.endSettlementDate!)}",
                style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: dateProvider.startSettlementDate == null ||
                            dateProvider.endSettlementDate == null
                        ? Colors.grey
                        : black1111),
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
              const SizedBox(width: 25),
              const Icon(Icons.calendar_month),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showDatePicker(
      BuildContext context, CashierProvider dateProvider) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      final formattedDate =
          "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      dateProvider.selectSettlementDate(formattedDate);
      Provider.of<CashierSettlementProvider>(context, listen: false)
          .setDateFilter(formattedDate);
    }
  }
}
