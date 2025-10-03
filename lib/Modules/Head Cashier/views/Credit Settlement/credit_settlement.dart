import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../Admin(web)/controllers/pagination_provider.dart';
import '../../Controllers/head_cashier_controllers.dart';
import 'dart:math' as math;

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
                          NumberFormat("#,##0.00").format(value.totalCreditAmount),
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
                          NumberFormat("#,##0.00").format(value.totalReceivedAmount),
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
                // Expanded(
                //   child: Container(
                //     height: height / 15,
                //     decoration: BoxDecoration(
                //         borderRadius: BorderRadius.circular(4),
                //         color: blueDBF3),
                //     child: Column(
                //       mainAxisAlignment: MainAxisAlignment.center,
                //       children: [
                //         Text(
                //           "Debit Amount",
                //           style: GoogleFonts.poppins(
                //             color: grey5454,
                //             fontWeight: FontWeight.w400,
                //             fontSize: width / 100,
                //           ),
                //         ),
                //         Text(
                //           "15,000",
                //           style: GoogleFonts.poppins(
                //             color: blue2C3F,
                //             fontWeight: FontWeight.w700,
                //             fontSize: width / 100,
                //           ),
                //         ),
                //       ],
                //     ),
                //   ),
                // ),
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
                          NumberFormat("#,##0.00").format(value.totalPendingAmount),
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
            SizedBox(height: height / 40),
            CreditSettlementReport(context),
          ],
        );
      }),
    );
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
              child: Container(
                // Remove the fixed height to allow natural sizing
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: Consumer<MainProvider>(builder: (context, val, child) {
                        return SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: tableblue,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                height: 54,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                      alignment: Alignment.centerLeft,
                                      padding: EdgeInsets.only(left: 18),
                                      width: width / 12,
                                      child: Text(
                                        "Sl No",
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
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
                                        "Route",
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
                                        "Salesman",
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
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Scrollbar(
                                  controller: verticalScrollCT,
                                  scrollbarOrientation: ScrollbarOrientation.right,
                                  thumbVisibility: true,
                                  thickness: 8,
                                  child: SingleChildScrollView(
                                    controller: verticalScrollCT,
                                    physics: const BouncingScrollPhysics(),
                                    scrollDirection: Axis.vertical,
                                    child: Consumer2<HeadCashierProvider, PaginationProvider>(
                                      builder: (context, provider, paginationProvider, _) {
                                        if (provider.isLoadingSettlements) {
                                          return SizedBox(
                                            height: height/2,
                                            width: width/1.5,
                                            child: const Center(
                                              child: CircularProgressIndicator(
                                                color: blue3F9D,
                                              ),
                                            ),
                                          );
                                        }
                                        final items = provider.filteredSettlements;
                                        final itemsPerPage = paginationProvider.itemsPerPage;
                                        // Ensure at least 1 page even if no items
                                        final totalPages = items.isEmpty ? 1 : (items.length / itemsPerPage).ceil();
                                        final currentPage = paginationProvider.currentPage.clamp(1, totalPages);
                                        final startIndex = (currentPage - 1) * itemsPerPage;
                                        final endIndex = math.min(startIndex + itemsPerPage, items.length);
                                        final paginatedItems = items.isEmpty ? [] : items.sublist(startIndex, endIndex);

                                        return Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            items.isNotEmpty
                                                ? Table(
                                              columnWidths: {
                                                0: FixedColumnWidth(width / 12),
                                                1: FixedColumnWidth(width / 9),
                                                2: FixedColumnWidth(width / 10),
                                                3: FixedColumnWidth(width / 7),
                                                4: FixedColumnWidth(width / 9),
                                                5: FixedColumnWidth(width / 7),
                                                6: FixedColumnWidth(width / 7),
                                                7: FixedColumnWidth(width / 9),
                                                8: FixedColumnWidth(width / 8),
                                              },
                                              children: List.generate(paginatedItems.length, (index) {
                                                final settlement = paginatedItems[index];
                                                bool isEven = index.isEven;
                                                return TableRow(
                                                  decoration: BoxDecoration(
                                                    color: isEven ? Colors.white : whiteF4F4,
                                                  ),
                                                  children: [
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment.centerLeft,
                                                        height: height / 15,
                                                        child: Padding(
                                                          padding: const EdgeInsets.only(left: 5),
                                                          child: Text(
                                                            "${ index + 1}",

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
                                                        padding: const EdgeInsets.only(left: 18),
                                                        child: Text(
                                                          DateFormat('dd/MM/yyyy').format(settlement.settlementDate),
                                                          style: GoogleFonts.poppins(
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment.centerLeft,
                                                        height: height / 15,
                                                        child: Text(
                                                          DateFormat('hh:mm a').format(settlement.settlementDate),
                                                          style: GoogleFonts.poppins(
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment.centerLeft,
                                                        height: height / 15,
                                                        child: Text(
                                                          settlement.addedByName,
                                                          style: GoogleFonts.poppins(
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment.centerLeft,
                                                        height: height / 15,
                                                        child: Text(
                                                          settlement.salesmanRoute,
                                                          style: GoogleFonts.poppins(
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment.centerLeft,
                                                        height: height / 15,
                                                        child: Text(
                                                          settlement.salesmanName,
                                                          style: GoogleFonts.poppins(
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment.centerLeft,
                                                        height: height / 15,
                                                        child: Text(
                                                          "${settlement.totalCredit.toStringAsFixed(2)} AED",
                                                          style: GoogleFonts.poppins(
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment.centerLeft,
                                                        height: height / 15,
                                                        child: Text(
                                                          "${settlement.receivedAmount.toStringAsFixed(2)} AED",
                                                          style: GoogleFonts.poppins(
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment.centerLeft,
                                                        height: height / 15,
                                                        child: Text(
                                                          "${settlement.pendingAmount.toStringAsFixed(2)} AED",
                                                          style: GoogleFonts.poppins(
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                );
                                              }),
                                            )
                                                : Center(
                                              child: Text(
                                                "No settlements found",
                                                style: GoogleFonts.poppins(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ),
                    // Place pagination outside the scroll view to ensure it's always at the bottom
                    SizedBox(height: 16),
                    Consumer<PaginationProvider>(
                      builder: (context, paginationProvider, _) {
                        final items = Provider.of<HeadCashierProvider>(context, listen: false).filteredSettlements;
                        final itemsPerPage = paginationProvider.itemsPerPage;
                        final totalPages = items.isEmpty ? 1 : (items.length / itemsPerPage).ceil();
                        return _buildPagination(totalPages, paginationProvider);
                      },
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

Widget _buildPagination(int totalPages, PaginationProvider provider) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 8),
    decoration: const BoxDecoration(
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Color(0x1F000000),
          offset: Offset(0, -1),
          blurRadius: 16.6,
        ),
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Previous page button
        IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: provider.currentPage > 1
              ? () => provider.setPage(provider.currentPage - 1) // Same logic as numbers!
              : null,
          color: provider.currentPage > 1 ? const Color(0xFF3F9DE0) : Colors.grey,
        ),

        // First page
        _buildPageButton(1, provider),
        // Ellipsis if needed
        if (provider.currentPage > 3)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Text('...', style: TextStyle(color: Colors.grey)),
          ),
        // Current page and surrounding pages
        for (int i = math.max(2, provider.currentPage - 1);
        i <= math.min(totalPages - 1, provider.currentPage + 1);
        i++)
          _buildPageButton(i, provider),
        // Ellipsis if needed
        if (provider.currentPage < totalPages - 2)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Text('...', style: TextStyle(color: Colors.grey)),
          ),
        // Last page
        if (totalPages > 1) _buildPageButton(totalPages, provider),
        // Next page button
        IconButton(
          icon: const Icon(Icons.chevron_right),
          onPressed: provider.currentPage < totalPages
              ? () => provider.setPage(provider.currentPage + 1) // Same logic as numbers!
              : null,
          color: provider.currentPage < totalPages ? const Color(0xFF3F9DE0) : Colors.grey,
        ),
      ],
    ),
  );
}

Widget _buildPageButton(int pageNum, PaginationProvider provider) {
  return TextButton(
    onPressed: () => provider.setPage(pageNum),
    child: Text(
      '$pageNum',
      style: TextStyle(
        color: provider.currentPage == pageNum ? const Color(0xFF3F9DE0) : Colors.grey,
        fontWeight: provider.currentPage == pageNum ? FontWeight.bold : FontWeight.normal,
      ),
    ),
  );
}