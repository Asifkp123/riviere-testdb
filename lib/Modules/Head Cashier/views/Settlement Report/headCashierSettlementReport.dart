import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../Cashier(Web)/Controllers/casher_controller.dart';
import '../../../Cashier(Web)/Controllers/cashierSettlementProvider.dart';
import '../../../Cashier(Web)/widgets/PaginationForSettlementWidget.dart';


class HeadCashierSettlementReport extends StatelessWidget {
  HeadCashierSettlementReport({super.key});

  final ScrollController verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<CashierSettlementProvider>(context, listen: false);

      provider.fetchSettlements(isRefresh: true);
      provider.fetchTotalDocCount();
    });

    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: whiteF4F4,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                height: height / 10,
                width: width,
                decoration: const BoxDecoration(color: whiteFFFF),
                child: Row(
                  children: [
                    Consumer<CashierSettlementProvider>(
                      builder: (context, provider, child) {
                        String? validSelectedRouteNo = provider.selectedRouteNo != null &&
                            provider.routes.any((route) => route['ROUTE_NO'] == provider.selectedRouteNo)
                            ? provider.selectedRouteNo
                            : null;

                        return Row(
                          children: [
                            Container(
                              height: 40,
                              width: MediaQuery.of(context).size.width / 6,
                              decoration: BoxDecoration(
                                color: Colors.white, // whiteFFFF
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(color: Colors.grey.withOpacity(0.5)), // grey9B9B
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: validSelectedRouteNo,
                                  hint: Text(
                                    provider.routes.isEmpty ? "No Routes" : "Select Route",
                                    style: GoogleFonts.poppins(
                                      color: const Color(0xFF545454),
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    ),
                                  ),
                                  isExpanded: true,
                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                  items: provider.routes.map((route) {
                                    return DropdownMenuItem<String>(
                                      value: route['ROUTE_NO'],
                                      child: Text(
                                        route['ROUTE_NO'],
                                        style: GoogleFonts.poppins(
                                          color: const Color(0xFF111111),
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: provider.routes.isEmpty
                                      ? null
                                      : (value) {
                                    provider.setSelectedRouteNo(value);
                                    provider.fetchSettlements(isRefresh: true);
                                    provider.fetchTotalDocCount();
                                  },
                                ),
                              ),
                            ),
                            if (validSelectedRouteNo != null) ...[
                              SizedBox(width: MediaQuery.of(context).size.width / 80),
                              GestureDetector(
                                onTap: () {
                                  provider.setSelectedRouteNo(null);
                                  provider.fetchSettlements(isRefresh: true);
                                  provider.fetchTotalDocCount();
                                },
                                child: Container(
                                  height: 40,
                                  width: 40,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: Colors.white,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        offset: const Offset(0, 4),
                                        blurRadius: 4,
                                        spreadRadius: -1,
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    color: Colors.red,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        );
                      },
                    ),
                    SizedBox(width: width / 80),
                    Consumer<CashierSettlementProvider>(
                      builder: (context, value10, child) {
                        return Container(
                          height: 40,
                          width: width / 4,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: grey9B9B.withOpacity(0.5)),
                          ),
                          child: TextField(
                            controller: value10.searchController,
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.only(left: 10, bottom: 8),
                              border: InputBorder.none,
                              hintText: "Search Name",
                              hintStyle: GoogleFonts.poppins(
                                color: grey5454,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                            onChanged: (value) {
                              Provider.of<CashierSettlementProvider>(context, listen: false)
                                  .setSearchQuery(value);
                            },
                          ),
                        );
                      },
                    ),
                    SizedBox(width: width / 80),
                    Consumer<CashierSettlementProvider>(
                      builder: (context, provider, child) => GestureDetector(
                        onTap: () {
                          provider.setSearchQuery(provider.searchController.text);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: blue2C3F,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Search",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  color: whiteFFFF,
                                ),
                              ),
                              const SizedBox(width: 5),
                              const Icon(
                                Icons.search_rounded,
                                color: whiteFFFF,
                                size: 18,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: width / 80),
                    const DatePickersettlement(),
                    SizedBox(width: width / 80),
                    Consumer<CashierSettlementProvider>(
                      builder: (context, value10200, child) {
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
                                  color: const Color(0xFF000000).withOpacity(0.2),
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
                    Consumer2<CashierSettlementProvider,CashierProvider>(
                      builder: (context, value10,cashierPro, child) {
                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          ),
                          onPressed: () {
                            cashierPro.selectedsettlementdate="";
                            value10.resetAndFetchPendingTaskProvider();
                            value10.setSelectedRouteNo(null);
                            value10.fetchSettlements(isRefresh: true);
                            value10.fetchTotalDocCount();
                            cashierPro.notifyListeners();
                          },
                          child: Container(
                            width: width / 40,
                            height: height / 17,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.blue,
                              boxShadow: [
                                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                              ],
                            ),
                            child: Icon(Icons.replay, color: Colors.white, size: width / 50),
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
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                decoration: BoxDecoration(
                                  color: tableblue,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                height: 54,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: width / 14,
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
                                        "Salesman",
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
                                        "Sales by Credit",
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
                                        "Credit",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 5.5,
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
                                      width: width / 5.5,
                                      child: Text(
                                        "Receivable Amount",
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
                              Flexible(
                                fit: FlexFit.tight,
                                child: Consumer<CashierSettlementProvider>(
                                    builder: (context, provider, child) {
                                    return    provider.isLoading && provider.settlements.isEmpty
                                        ? SizedBox(
                                          height: height/2,
                                          width: width/1.5,
                                          child: const Center(child: CircularProgressIndicator()),
                                        ):
                                      SingleChildScrollView(
                                      controller: verticalScrollCT,
                                      scrollDirection: Axis.vertical,
                                      child: Consumer<CashierSettlementProvider>(
                                        builder: (context, provider, child) {
                                          
                                          if (provider.settlements.isEmpty) {
                                            return Padding(
                                              padding: const EdgeInsets.only(right: 5000),
                                              child: Container(
                                                height: height / 2,
                                                width: width,
                                                // alignment: Alignment.center,
                                                child: Column(
                                                  // mainAxisAlignment: MainAxisAlignment.center,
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
                                              ),
                                            );
                                          }
                                    
                                          double totalSalesByCard = provider.settlements.fold(0.0, (sum, item) => sum + item.salesByCard);
                                          double totalSalesByCredit = provider.settlements.fold(0.0, (sum, item) => sum + item.salesByCredit);
                                          double totalSalesByCash = provider.settlements.fold(0.0, (sum, item) => sum + item.salesByCash);
                                          double totalCredit = provider.settlements.fold(0.0, (sum, item) => sum + item.credit);
                                          double totelRec = provider.settlements.fold(0.0, (sum, item) => sum + item.cashReceived);
                                          double totelPending = provider.settlements.fold(0.0, (sum, item) => sum + item.pendingAmount);
                                    
                                          // return Column(
                                          //   children: [
                                          //     Table(
                                          //       columnWidths: {
                                          //         0: FixedColumnWidth(width / 14),
                                          //         1: FixedColumnWidth(width / 10),
                                          //         2: FixedColumnWidth(width / 8),
                                          //         3: FixedColumnWidth(width / 9),
                                          //         4: FixedColumnWidth(width / 9),
                                          //         5: FixedColumnWidth(width / 5.8),
                                          //         6: FixedColumnWidth(width / 6),
                                          //         7: FixedColumnWidth(width / 6),
                                          //         8: FixedColumnWidth(width / 6),
                                          //         9: FixedColumnWidth(width / 6),
                                          //         10: FixedColumnWidth(width / 5.5),
                                          //         11: FixedColumnWidth(width / 5.5),
                                          //
                                          //       },
                                          //       children: List.generate(provider.settlements.length, (index) {
                                          //         Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                          //         final settlement = provider.settlements[index];
                                          //         return TableRow(
                                          //           decoration: BoxDecoration(color: colorRow),
                                          //           children: [
                                          //             TableCell(
                                          //               child: Container(
                                          //                 alignment: Alignment.centerLeft,
                                          //                 height: height / 15,
                                          //                 child: Padding(
                                          //                   padding: const EdgeInsets.only(left: 5),
                                          //                   child: Text(
                                          //                     "${provider.pageSize * (provider.currentPageIndex - 1) + index + 1}",
                                          //
                                          //                     style: GoogleFonts.poppins(
                                          //                       color: black1111,
                                          //                       fontWeight: FontWeight.w500,
                                          //                       fontSize: 12,
                                          //                     ),
                                          //                   ),
                                          //                 ),
                                          //               ),
                                          //             ),
                                          //             TableCell(
                                          //               child: Container(
                                          //                 alignment: Alignment.centerLeft,
                                          //                 height: height / 15,
                                          //                 child: Padding(
                                          //                   padding: const EdgeInsets.only(left: 5),
                                          //                   child: Consumer<CashierSettlementProvider>(
                                          //                     builder: (context, value100, child) {
                                          //                       return Text(
                                          //                         value100.outputDateFormat.format(settlement.addedDate),
                                          //                         style: GoogleFonts.poppins(
                                          //                           color: black1111,
                                          //                           fontWeight: FontWeight.w500,
                                          //                           fontSize: 12,
                                          //                         ),
                                          //                       );
                                          //                     },
                                          //                   ),
                                          //                 ),
                                          //               ),
                                          //             ),
                                          //             TableCell(
                                          //               child: Container(
                                          //                 alignment: Alignment.centerLeft,
                                          //                 height: height / 15,
                                          //                 child: Padding(
                                          //                   padding: const EdgeInsets.only(left: 5),
                                          //                   child: Consumer<CashierSettlementProvider>(
                                          //                     builder: (context, value100, child) {
                                          //                       return Text(
                                          //                           settlement.addedTime,
                                          //                         style: GoogleFonts.poppins(
                                          //                           color: black1111,
                                          //                           fontWeight: FontWeight.w500,
                                          //                           fontSize: 12,
                                          //                         ),
                                          //                       );
                                          //                     },
                                          //                   ),
                                          //                 ),
                                          //               ),
                                          //             ),
                                          //             TableCell(
                                          //               child: Container(
                                          //                 alignment: Alignment.centerLeft,
                                          //                 height: height / 15,
                                          //                 child: Text(
                                          //                   settlement.routeNumber.join(", "),
                                          //                   style: GoogleFonts.poppins(
                                          //                     color: black1111,
                                          //                     fontWeight: FontWeight.w500,
                                          //                     fontSize: 12,
                                          //                   ),
                                          //                 ),
                                          //               ),
                                          //             ),
                                          //             TableCell(
                                          //               child: Container(
                                          //                 alignment: Alignment.centerLeft,
                                          //                 height: height / 15,
                                          //                 child: Text(
                                          //                   settlement.cashier,
                                          //                   style: GoogleFonts.poppins(
                                          //                     color: black1111,
                                          //                     fontWeight: FontWeight.w500,
                                          //                     fontSize: 12,
                                          //                   ),
                                          //                 ),
                                          //               ),
                                          //             ),
                                          //             TableCell(
                                          //               child: Container(
                                          //                 alignment: Alignment.centerLeft,
                                          //                 height: height / 15,
                                          //                 child: Text(
                                          //                   settlement.salesman,
                                          //                   style: GoogleFonts.poppins(
                                          //                     color: black1111,
                                          //                     fontWeight: FontWeight.w500,
                                          //                     fontSize: 12,
                                          //                   ),
                                          //                 ),
                                          //               ),
                                          //             ),
                                          //             TableCell(
                                          //               child: Container(
                                          //                 alignment: Alignment.centerLeft,
                                          //                 height: height / 15,
                                          //                 child: Row(
                                          //                   children: [
                                          //                     RichText(
                                          //                       text: TextSpan(
                                          //                         children: [
                                          //                           TextSpan(
                                          //                             text: settlement.salesByCard.toString(),
                                          //                             style: TextStyle(
                                          //                               fontSize: 12,
                                          //                               fontWeight: wt500,
                                          //                               color: black1111,
                                          //                             ),
                                          //                           ),
                                          //                           TextSpan(
                                          //                             text: ' AED',
                                          //                             style: TextStyle(
                                          //                               fontSize: 9,
                                          //                               fontWeight: wt500,
                                          //                               color: grey5454,
                                          //                             ),
                                          //                           ),
                                          //                         ],
                                          //                       ),
                                          //                     ),
                                          //                     const SizedBox(width: 5),
                                          //                     Container(
                                          //                       width: width / 30,
                                          //                       height: height / 40,
                                          //                       decoration: BoxDecoration(
                                          //                         borderRadius: BorderRadius.circular(5),
                                          //                         color: blueDBF3,
                                          //                       ),
                                          //                       child: Center(
                                          //                         child: Text(
                                          //                           settlement.salesByCardCount.toString(),
                                          //                           style: GoogleFonts.poppins(
                                          //                             color: blue2C3F,
                                          //                             fontWeight: FontWeight.w600,
                                          //                             fontSize: 12,
                                          //                           ),
                                          //                         ),
                                          //                       ),
                                          //                     ),
                                          //                   ],
                                          //                 ),
                                          //               ),
                                          //             ),
                                          //             TableCell(
                                          //               child: Container(
                                          //                 alignment: Alignment.centerLeft,
                                          //                 height: height / 15,
                                          //                 child: Row(
                                          //                   children: [
                                          //                     RichText(
                                          //                       text: TextSpan(
                                          //                         children: [
                                          //                           TextSpan(
                                          //                             text: settlement.salesByCredit.toString(),
                                          //                             style: TextStyle(
                                          //                               fontSize: 12,
                                          //                               fontWeight: wt500,
                                          //                               color: black1111,
                                          //                             ),
                                          //                           ),
                                          //                           TextSpan(
                                          //                             text: ' AED',
                                          //                             style: TextStyle(
                                          //                               fontSize: 9,
                                          //                               fontWeight: wt500,
                                          //                               color: grey5454,
                                          //                             ),
                                          //                           ),
                                          //                         ],
                                          //                       ),
                                          //                     ),
                                          //                     const SizedBox(width: 5),
                                          //                     Container(
                                          //                       width: width / 30,
                                          //                       height: height / 40,
                                          //                       decoration: BoxDecoration(
                                          //                         borderRadius: BorderRadius.circular(5),
                                          //                         color: blueDBF3,
                                          //                       ),
                                          //                       child: Center(
                                          //                         child: Text(
                                          //                           settlement.salesByCreditCount.toString(),
                                          //                           style: GoogleFonts.poppins(
                                          //                             color: blue2C3F,
                                          //                             fontWeight: FontWeight.w600,
                                          //                             fontSize: 12,
                                          //                           ),
                                          //                         ),
                                          //                       ),
                                          //                     ),
                                          //                   ],
                                          //                 ),
                                          //               ),
                                          //             ),
                                          //             TableCell(
                                          //               child: Container(
                                          //                 alignment: Alignment.centerLeft,
                                          //                 height: height / 15,
                                          //                 child: Row(
                                          //                   children: [
                                          //                     RichText(
                                          //                       text: TextSpan(
                                          //                         children: [
                                          //                           TextSpan(
                                          //                             text: settlement.salesByCash.toString(),
                                          //                             style: TextStyle(
                                          //                               fontSize: 12,
                                          //                               fontWeight: wt500,
                                          //                               color: black1111,
                                          //                             ),
                                          //                           ),
                                          //                           TextSpan(
                                          //                             text: ' AED',
                                          //                             style: TextStyle(
                                          //                               fontSize: 9,
                                          //                               fontWeight: wt500,
                                          //                               color: grey5454,
                                          //                             ),
                                          //                           ),
                                          //                         ],
                                          //                       ),
                                          //                     ),
                                          //                     const SizedBox(width: 5),
                                          //                     Container(
                                          //                       width: width / 30,
                                          //                       height: height / 40,
                                          //                       decoration: BoxDecoration(
                                          //                         borderRadius: BorderRadius.circular(5),
                                          //                         color: blueDBF3,
                                          //                       ),
                                          //                       child: Center(
                                          //                         child: Text(
                                          //                           settlement.salesByCashCount.toString(),
                                          //                           style: GoogleFonts.poppins(
                                          //                             color: blue2C3F,
                                          //                             fontWeight: FontWeight.w600,
                                          //                             fontSize: 12,
                                          //                           ),
                                          //                         ),
                                          //                       ),
                                          //                     ),
                                          //                   ],
                                          //                 ),
                                          //               ),
                                          //             ),
                                          //             TableCell(
                                          //               child: Container(
                                          //                 alignment: Alignment.centerLeft,
                                          //                 height: height / 15,
                                          //                 child: Row(
                                          //                   children: [
                                          //                     RichText(
                                          //                       text: TextSpan(
                                          //                         children: [
                                          //                           TextSpan(
                                          //                             text: settlement.credit.toString(),
                                          //                             style: TextStyle(
                                          //                               fontSize: 12,
                                          //                               fontWeight: wt500,
                                          //                               color: black1111,
                                          //                             ),
                                          //                           ),
                                          //                           TextSpan(
                                          //                             text: ' AED',
                                          //                             style: TextStyle(
                                          //                               fontSize: 9,
                                          //                               fontWeight: wt500,
                                          //                               color: grey5454,
                                          //                             ),
                                          //                           ),
                                          //                         ],
                                          //                       ),
                                          //                     ),
                                          //                   ],
                                          //                 ),
                                          //               ),
                                          //             ),
                                          //             TableCell(
                                          //               child: Container(
                                          //                 alignment: Alignment.centerLeft,
                                          //                 height: height / 15,
                                          //                 child: Row(
                                          //                   children: [
                                          //                     RichText(
                                          //                       text: TextSpan(
                                          //                         children: [
                                          //                           TextSpan(
                                          //                             text: settlement.cashReceived.toString(),
                                          //                             style: TextStyle(
                                          //                               fontSize: 12,
                                          //                               fontWeight: wt500,
                                          //                               color: black1111,
                                          //                             ),
                                          //                           ),
                                          //                           TextSpan(
                                          //                             text: ' AED',
                                          //                             style: TextStyle(
                                          //                               fontSize: 9,
                                          //                               fontWeight: wt500,
                                          //                               color: grey5454,
                                          //                             ),
                                          //                           ),
                                          //                         ],
                                          //                       ),
                                          //                     ),
                                          //                   ],
                                          //                 ),
                                          //               ),
                                          //             ),
                                          //             TableCell(
                                          //               child: Container(
                                          //                 alignment: Alignment.centerLeft,
                                          //                 height: height / 15,
                                          //                 child: Row(
                                          //                   children: [
                                          //                     RichText(
                                          //                       text: TextSpan(
                                          //                         children: [
                                          //                           TextSpan(
                                          //                             text: settlement.pendingAmount.toString(),
                                          //                             style: TextStyle(
                                          //                               fontSize: 12,
                                          //                               fontWeight: wt500,
                                          //                               color: black1111,
                                          //                             ),
                                          //                           ),
                                          //                           TextSpan(
                                          //                             text: ' AED',
                                          //                             style: TextStyle(
                                          //                               fontSize: 9,
                                          //                               fontWeight: wt500,
                                          //                               color: grey5454,
                                          //                             ),
                                          //                           ),
                                          //                         ],
                                          //                       ),
                                          //                     ),
                                          //                   ],
                                          //                 ),
                                          //               ),
                                          //             ),
                                          //           ],
                                          //         );
                                          //       }),
                                          //     ),
                                          //     if (provider.isLoading)
                                          //       const Padding(
                                          //         padding: EdgeInsets.all(0),
                                          //         child: Center(child: CircularProgressIndicator()),
                                          //       ),
                                          //     Row(
                                          //       children: [
                                          //         Container(
                                          //           width: width / 6,
                                          //           alignment: Alignment.centerLeft,
                                          //           height: height / 20,
                                          //           color: blueDBF3,
                                          //           child: Text(
                                          //             "",
                                          //             style: GoogleFonts.poppins(
                                          //               color: black1111,
                                          //               fontWeight: FontWeight.w500,
                                          //               fontSize: 12,
                                          //             ),
                                          //           ),
                                          //         ),
                                          //         Container(
                                          //           width: width / 8,
                                          //           alignment: Alignment.centerLeft,
                                          //           height: height / 20,
                                          //           color: blueDBF3,
                                          //           child: Text(
                                          //             "",
                                          //             style: GoogleFonts.poppins(
                                          //               color: black1111,
                                          //               fontWeight: FontWeight.w500,
                                          //               fontSize: 12,
                                          //             ),
                                          //           ),
                                          //         ),
                                          //         Container(
                                          //           width: width / 9,
                                          //           alignment: Alignment.centerLeft,
                                          //           height: height / 20,
                                          //           color: blueDBF3,
                                          //           child: Text(
                                          //             "",
                                          //             style: GoogleFonts.poppins(
                                          //               color: black1111,
                                          //               fontWeight: FontWeight.w500,
                                          //               fontSize: 12,
                                          //             ),
                                          //           ),
                                          //         ),
                                          //         Container(
                                          //           width: width / 9,
                                          //           alignment: Alignment.centerLeft,
                                          //           height: height / 20,
                                          //           color: blueDBF3,
                                          //           child: Text(
                                          //             "",
                                          //             style: GoogleFonts.poppins(
                                          //               color: black1111,
                                          //               fontWeight: FontWeight.w500,
                                          //               fontSize: 12,
                                          //             ),
                                          //           ),
                                          //         ),
                                          //         Container(
                                          //           width: width / 6,
                                          //           alignment: Alignment.centerLeft,
                                          //           height: height / 20,
                                          //           color: blueDBF3,
                                          //           child: Text(
                                          //             "",
                                          //             style: GoogleFonts.poppins(
                                          //               color: black1111,
                                          //               fontWeight: FontWeight.w500,
                                          //               fontSize: 12,
                                          //             ),
                                          //           ),
                                          //         ),
                                          //         Container(
                                          //           width: width / 6,
                                          //           alignment: Alignment.centerLeft,
                                          //           height: height / 20,
                                          //           color: blueDBF3,
                                          //           child: RichText(
                                          //             text: TextSpan(
                                          //               children: [
                                          //                 TextSpan(
                                          //                   text: totalSalesByCard.toString(),
                                          //                   style: TextStyle(
                                          //                     fontSize: 12,
                                          //                     fontWeight: wt700,
                                          //                     color: blue2C3F,
                                          //                   ),
                                          //                 ),
                                          //                 TextSpan(
                                          //                   text: ' AED',
                                          //                   style: TextStyle(
                                          //                     fontSize: 9,
                                          //                     fontWeight: wt700,
                                          //                     color: blue2C3F,
                                          //                   ),
                                          //                 ),
                                          //               ],
                                          //             ),
                                          //           ),
                                          //         ),
                                          //         Container(
                                          //           width: width / 6,
                                          //           alignment: Alignment.centerLeft,
                                          //           height: height / 20,
                                          //           color: blueDBF3,
                                          //           child: RichText(
                                          //             text: TextSpan(
                                          //               children: [
                                          //                 TextSpan(
                                          //                   text: totalSalesByCredit.toString(),
                                          //                   style: TextStyle(
                                          //                     fontSize: 12,
                                          //                     fontWeight: wt700,
                                          //                     color: blue2C3F,
                                          //                   ),
                                          //                 ),
                                          //                 TextSpan(
                                          //                   text: ' AED',
                                          //                   style: TextStyle(
                                          //                     fontSize: 9,
                                          //                     fontWeight: wt700,
                                          //                     color: blue2C3F,
                                          //                   ),
                                          //                 ),
                                          //               ],
                                          //             ),
                                          //           ),
                                          //         ),
                                          //         Container(
                                          //           width: width / 6,
                                          //           alignment: Alignment.centerLeft,
                                          //           height: height / 20,
                                          //           color: blueDBF3,
                                          //           child: RichText(
                                          //             text: TextSpan(
                                          //               children: [
                                          //                 TextSpan(
                                          //                   text: totalSalesByCash.toString(),
                                          //                   style: TextStyle(
                                          //                     fontSize: 12,
                                          //                     fontWeight: wt700,
                                          //                     color: blue2C3F,
                                          //                   ),
                                          //                 ),
                                          //                 TextSpan(
                                          //                   text: ' AED',
                                          //                   style: TextStyle(
                                          //                     fontSize: 9,
                                          //                     fontWeight: wt700,
                                          //                     color: blue2C3F,
                                          //                   ),
                                          //                 ),
                                          //               ],
                                          //             ),
                                          //           ),
                                          //         ),
                                          //         Container(
                                          //           width: width / 6,
                                          //           alignment: Alignment.centerLeft,
                                          //           height: height / 20,
                                          //           color: blueDBF3,
                                          //           child: RichText(
                                          //             text: TextSpan(
                                          //               children: [
                                          //                 TextSpan(
                                          //                   text: totalCredit.toString(),
                                          //                   style: TextStyle(
                                          //                     fontSize: 12,
                                          //                     fontWeight: wt700,
                                          //                     color: blue2C3F,
                                          //                   ),
                                          //                 ),
                                          //                 TextSpan(
                                          //                   text: ' AED',
                                          //                   style: TextStyle(
                                          //                     fontSize: 9,
                                          //                     fontWeight: wt700,
                                          //                     color: blue2C3F,
                                          //                   ),
                                          //                 ),
                                          //               ],
                                          //             ),
                                          //           ),
                                          //         ),
                                          //         Container(
                                          //           width: width / 5.5,
                                          //           alignment: Alignment.centerLeft,
                                          //           height: height / 20,
                                          //           color: blueDBF3,
                                          //           child: Text(
                                          //             "",
                                          //             style: GoogleFonts.poppins(
                                          //               color: black1111,
                                          //               fontWeight: FontWeight.w500,
                                          //               fontSize: 12,
                                          //             ),
                                          //           ),
                                          //         ),
                                          //
                                          //         Container(
                                          //           alignment: Alignment.centerLeft,
                                          //           height: height / 20,
                                          //           color: blueDBF3,
                                          //           child: Text(
                                          //             "",
                                          //             style: GoogleFonts.poppins(
                                          //               color: black1111,
                                          //               fontWeight: FontWeight.w500,
                                          //               fontSize: 12,
                                          //             ),
                                          //           ),
                                          //         ),
                                          //
                                          //
                                          //       ],
                                          //     ),
                                          //   ],
                                          // );
                                    
                                          return Column(
                                            children: [
                                              Table(
                                                columnWidths: {
                                                  0: FixedColumnWidth(width / 14),
                                                  1: FixedColumnWidth(width / 10),
                                                  2: FixedColumnWidth(width / 8),
                                                  3: FixedColumnWidth(width / 9),
                                                  4: FixedColumnWidth(width / 9),
                                                  5: FixedColumnWidth(width / 5.8),
                                                  6: FixedColumnWidth(width / 6),
                                                  7: FixedColumnWidth(width / 6),
                                                  8: FixedColumnWidth(width / 6),
                                                  9: FixedColumnWidth(width / 6),
                                                  10: FixedColumnWidth(width / 5.5),
                                                  11: FixedColumnWidth(width / 5.5),
                                                },
                                                children: List.generate(provider.settlements.length, (index) {
                                                  Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                                  final settlement = provider.settlements[index];
                                                  return TableRow(
                                                    decoration: BoxDecoration(color: colorRow),
                                                    children: [
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 15,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 5),
                                                            child: Text(
                                                              "${provider.pageSize * (provider.currentPageIndex - 1) + index + 1}",
                                                              style: GoogleFonts.poppins(
                                                                color: black1111,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 12,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 15,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 5),
                                                            child: Consumer<CashierSettlementProvider>(
                                                              builder: (context, value100, child) {
                                                                return Text(
                                                                  value100.outputDateFormat.format(settlement.addedDate),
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
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 15,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 5),
                                                            child: Consumer<CashierSettlementProvider>(
                                                              builder: (context, value100, child) {
                                                                return Text(
                                                                  settlement.addedTime,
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
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 15,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 5),
                                                            child: Text(
                                                              settlement.routeNumber.join(", "),
                                                              style: GoogleFonts.poppins(
                                                                color: black1111,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 12,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 15,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 5),
                                                            child: Text(
                                                              settlement.cashier,
                                                              style: GoogleFonts.poppins(
                                                                color: black1111,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 12,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 15,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 5),
                                                            child: Text(
                                                              settlement.salesman,
                                                              style: GoogleFonts.poppins(
                                                                color: black1111,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 12,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 15,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 5),
                                                            child: Row(
                                                              mainAxisSize: MainAxisSize.min,
                                                              children: [
                                                                Flexible(
                                                                  child: RichText(
                                                                    text: TextSpan(
                                                                      children: [
                                                                        TextSpan(
                                                                          text: settlement.salesByCard.toString(),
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
                                                                const SizedBox(width: 5),
                                                                Container(
                                                                  width: width / 30,
                                                                  height: height / 40,
                                                                  decoration: BoxDecoration(
                                                                    borderRadius: BorderRadius.circular(5),
                                                                    color: blueDBF3,
                                                                  ),
                                                                  child: Center(
                                                                    child: Text(
                                                                      settlement.salesByCardCount.toString(),
                                                                      style: GoogleFonts.poppins(
                                                                        color: blue2C3F,
                                                                        fontWeight: FontWeight.w600,
                                                                        fontSize: 12,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 15,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 5),
                                                            child: Row(
                                                              mainAxisSize: MainAxisSize.min,
                                                              children: [
                                                                Flexible(
                                                                  child: RichText(
                                                                    text: TextSpan(
                                                                      children: [
                                                                        TextSpan(
                                                                          text: settlement.salesByCredit.toString(),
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
                                                                const SizedBox(width: 5),
                                                                Container(
                                                                  width: width / 30,
                                                                  height: height / 40,
                                                                  decoration: BoxDecoration(
                                                                    borderRadius: BorderRadius.circular(5),
                                                                    color: blueDBF3,
                                                                  ),
                                                                  child: Center(
                                                                    child: Text(
                                                                      settlement.salesByCreditCount.toString(),
                                                                      style: GoogleFonts.poppins(
                                                                        color: blue2C3F,
                                                                        fontWeight: FontWeight.w600,
                                                                        fontSize: 12,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 15,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 5),
                                                            child: Row(
                                                              mainAxisSize: MainAxisSize.min,
                                                              children: [
                                                                Flexible(
                                                                  child: RichText(
                                                                    text: TextSpan(
                                                                      children: [
                                                                        TextSpan(
                                                                          text: settlement.salesByCash.toString(),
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
                                                                const SizedBox(width: 5),
                                                                Container(
                                                                  width: width / 30,
                                                                  height: height / 40,
                                                                  decoration: BoxDecoration(
                                                                    borderRadius: BorderRadius.circular(5),
                                                                    color: blueDBF3,
                                                                  ),
                                                                  child: Center(
                                                                    child: Text(
                                                                      settlement.salesByCashCount.toString(),
                                                                      style: GoogleFonts.poppins(
                                                                        color: blue2C3F,
                                                                        fontWeight: FontWeight.w600,
                                                                        fontSize: 12,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 15,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 5),
                                                            child: RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text: settlement.credit.toString(),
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
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 15,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 5),
                                                            child: RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text: settlement.salesByCash.toString(),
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
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 15,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 5),
                                                            child: RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text: settlement.cashReceived.toString(),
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
                                                      ),
                                                    ],
                                                  );
                                                }),
                                              ),
                                              if (provider.isLoading)
                                                const Padding(
                                                  padding: EdgeInsets.all(16),
                                                  child: Center(child: CircularProgressIndicator()),
                                                ),
                                    
                                              Table(
                                                columnWidths: {
                                                  0: FixedColumnWidth(width / 14),
                                                  1: FixedColumnWidth(width / 10),
                                                  2: FixedColumnWidth(width / 8),
                                                  3: FixedColumnWidth(width / 9),
                                                  4: FixedColumnWidth(width / 9),
                                                  5: FixedColumnWidth(width / 5.8),
                                                  6: FixedColumnWidth(width / 6),
                                                  7: FixedColumnWidth(width / 6),
                                                  8: FixedColumnWidth(width / 6),
                                                  9: FixedColumnWidth(width / 6),
                                                  10: FixedColumnWidth(width / 5.5),
                                                  11: FixedColumnWidth(width / 5.5),
                                                },
                                                children: [
                                                  TableRow(
                                                    decoration: BoxDecoration(color: blueDBF3),
                                                    children: [
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 20,
                                                          child: Text(
                                                            "",
                                                            style: GoogleFonts.poppins(
                                                              color: black1111,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: 12,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 20,
                                                          child: Text(
                                                            "",
                                                            style: GoogleFonts.poppins(
                                                              color: black1111,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: 12,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 20,
                                                          child: Text(
                                                            "",
                                                            style: GoogleFonts.poppins(
                                                              color: black1111,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: 12,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 20,
                                                          child: Text(
                                                            "",
                                                            style: GoogleFonts.poppins(
                                                              color: black1111,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: 12,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 20,
                                                          child: Text(
                                                            "",
                                                            style: GoogleFonts.poppins(
                                                              color: black1111,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: 12,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 20,
                                                          child: Text(
                                                            "",
                                                            style: GoogleFonts.poppins(
                                                              color: black1111,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: 12,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 20,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 5),
                                                            child: RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text: totalSalesByCard.toString(),
                                                                    style: TextStyle(
                                                                      fontSize: 12,
                                                                      fontWeight: wt700,
                                                                      color: blue2C3F,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text: ' AED',
                                                                    style: TextStyle(
                                                                      fontSize: 9,
                                                                      fontWeight: wt700,
                                                                      color: blue2C3F,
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
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 20,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 5),
                                                            child: RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text: totalSalesByCredit.toString(),
                                                                    style: TextStyle(
                                                                      fontSize: 12,
                                                                      fontWeight: wt700,
                                                                      color: blue2C3F,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text: ' AED',
                                                                    style: TextStyle(
                                                                      fontSize: 9,
                                                                      fontWeight: wt700,
                                                                      color: blue2C3F,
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
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 20,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 5),
                                                            child: RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text: totalSalesByCash.toString(),
                                                                    style: TextStyle(
                                                                      fontSize: 12,
                                                                      fontWeight: wt700,
                                                                      color: blue2C3F,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text: ' AED',
                                                                    style: TextStyle(
                                                                      fontSize: 9,
                                                                      fontWeight: wt700,
                                                                      color: blue2C3F,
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
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 20,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 5),
                                                            child: RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text: totalCredit.toString(),
                                                                    style: TextStyle(
                                                                      fontSize: 12,
                                                                      fontWeight: wt700,
                                                                      color: blue2C3F,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text: ' AED',
                                                                    style: TextStyle(
                                                                      fontSize: 9,
                                                                      fontWeight: wt700,
                                                                      color: blue2C3F,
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
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 20,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 5),
                                                            child: RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text:totelRec.toString(),
                                                                    style: TextStyle(
                                                                      fontSize: 12,
                                                                      fontWeight: wt700,
                                                                      color: blue2C3F,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text: ' AED',
                                                                    style: TextStyle(
                                                                      fontSize: 9,
                                                                      fontWeight: wt700,
                                                                      color: blue2C3F,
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
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 20,
                                                          child: Padding(
                                                            padding: const EdgeInsets.only(left: 5),
                                                            child: RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text:totelPending.toString(),
                                                                    style: TextStyle(
                                                                      fontSize: 12,
                                                                      fontWeight: wt700,
                                                                      color: blue2C3F,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text: ' AED',
                                                                    style: TextStyle(
                                                                      fontSize: 9,
                                                                      fontWeight: wt700,
                                                                      color: blue2C3F,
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
                                                ],
                                              ),
                                            ],
                                          );
                                        },
                                      ),
                                    );
                                  }
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const PaginationForSettlementWidget(),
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

class DatePickersettlement extends StatelessWidget {
  const DatePickersettlement();

  @override
  Widget build(BuildContext context) {
    return Consumer<CashierProvider>(
        builder: (context, dateProvider, _){
        return InkWell(
          onTap: (){
            _showDatePicker(context, dateProvider);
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
                  dateProvider.selectedsettlementdate.isEmpty
                      ? 'Today'
                      : dateProvider.selectedsettlementdate,
                  style: const TextStyle(fontSize: 14),
                ),
                const SizedBox(width: 25),
                const Icon(Icons.calendar_month),
              ],
            ),
          ),
        );
      }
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