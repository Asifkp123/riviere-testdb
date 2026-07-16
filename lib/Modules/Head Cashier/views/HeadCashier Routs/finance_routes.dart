import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/HeadCashierMainProvider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/homeScreenForHeadCashier.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../Admin(web)/controllers/pagination_provider.dart';
import 'dart:math' as math;

class HeadCashierRoutes extends StatelessWidget {
  HeadCashierRoutes({super.key});

  ScrollController verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Consumer<HeadCashierDashboardScreenProvider>(
          builder: (context1, value22, child) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: StatusCard(title: 'Pending', count: value22.totalRouteCount)),
                sizedBoxWT15,
                Expanded(child: StatusCard(title: 'Completed', count: value22.completedCount)),
                sizedBoxWT15,
                Expanded(
                  child: StatusCard(
                    title: 'Pending Routes',
                    count: value22.pendingCount,
                    textColor: red30000,
                  ),
                ),
              ],
            );
          },
        ),
        SizedBox(height: 20),
        Flexible(
          fit: FlexFit.tight,
          child: Container(
            height: height / 1.2,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
            ),
            child: Column(
              children: [
                Flexible(
                  fit: FlexFit.tight,
                  child: Consumer2<HeadCashierDashboardScreenProvider, PaginationProvider>(
                      builder: (context, val, paginationProvider, _) {
                        final routeList = val.filterrouteSettlementList;

                    final itemsPerPage = paginationProvider.itemsPerPage;
                    final totalPages = (routeList.length / itemsPerPage).ceil();
                    final currentPage = paginationProvider.currentPage;
                    final startIndex = (currentPage - 1) * itemsPerPage;
                    final endIndex = math.min(startIndex + itemsPerPage, routeList.length);
                    final paginatedRoutes = routeList.sublist(startIndex, endIndex);
                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.only(left: 8),
                            decoration: BoxDecoration(
                              color: tableblue,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            height: 54,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: width / 6,
                                  child: Text(
                                    "Routes",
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
                                SizedBox(
                                  width: width / 7,
                                  child: Text(
                                    "Date",
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                      fontSize: width / 110,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Flexible(
                            fit: FlexFit.tight,
                            child: SingleChildScrollView(
                              scrollDirection: Axis.vertical,
                              controller: verticalScrollCT,
                              physics: const BouncingScrollPhysics(),
                              child: Consumer2<HeadCashierDashboardScreenProvider, PaginationProvider>(
                                builder: (context, val, paginationProvider, _) {
                                  print("fddddddddd");
                                  if (routeList.isEmpty) {
                                    return Center(child: Text("No data found"));
                                  }

                                  // Pagination logic


                                  return Column(
                                    children: [
                                      Table(
                                        border: TableBorder(
                                          horizontalInside: BorderSide(color: grey, width: .5),
                                        ),
                                        columnWidths: {
                                          0: FixedColumnWidth(width / 6),
                                          1: FixedColumnWidth(width / 6),
                                          2: FixedColumnWidth(width / 6),
                                          3: FixedColumnWidth(width / 8),
                                          4: FixedColumnWidth(width / 6),
                                          5: FixedColumnWidth(width / 7),
                                        },
                                        children: List.generate(paginatedRoutes.length, (index) {
                                          final route = paginatedRoutes[index];
                                          String formatDate(DateTime? date) {
                                            if (date == null) return 'N/A';

                                            String day = date.day.toString().padLeft(2, '0');
                                            String month = date.month.toString().padLeft(2, '0');
                                            String year = date.year.toString().substring(2); // Last 2 digits of year

                                            return '$day/$month/$year';
                                          }

                                          return TableRow(
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                            ),
                                            children: [

                                              TableCell(
                                                child: Container(
                                                  alignment: Alignment.center,
                                                  height: height / 13,
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Padding(
                                                            padding: const EdgeInsets.only(left: 5, right: 5),
                                                            child: Image.asset(
                                                              "assets/images/timeline.png",
                                                              scale: 5,
                                                            ),
                                                          ),
                                                          Text(
                                                            "Route ${route.routeNo}",
                                                            style: GoogleFonts.poppins(
                                                              color: black1111,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: width / 100,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Padding(
                                                        padding: const EdgeInsets.only(left: 5),
                                                        child: Text(
                                                          "Region: ${route.regionName}",
                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w400,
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
                                                  alignment: Alignment.centerLeft,
                                                  height: height / 15,
                                                  child: Text(
                                                    route.salesmanName,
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
                                                  alignment: Alignment.centerLeft,
                                                  height: height / 15,
                                                  child: Padding(
                                                    padding: EdgeInsets.only(left: width / 40),
                                                    child: RichText(
                                                      text: TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text: route.cashReceived.toStringAsFixed(2),
                                                            style: GoogleFonts.poppins(
                                                              color: black1111,
                                                              fontWeight: FontWeight.w500,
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
                                                  alignment: Alignment.centerLeft,
                                                  height: height / 15,
                                                  child: RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: route.creditAmount.toStringAsFixed(2),
                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w500,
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
                                                  alignment: Alignment.center,
                                                  height: height / 15,
                                                  child: Text(
                                                    route.cashierName,
                                                    style: GoogleFonts.poppins(
                                                      color: black1111,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: width / 110,
                                                    ),
                                                  ),
                                                ),
                                              ),

                                              TableCell(
                                                child: Container(
                                                  alignment: Alignment.center,
                                                  height: height / 15,
                                                  child: Text(
                                                    formatDate(route.addedDate),
                                                    style: GoogleFonts.poppins(
                                                      color: black1111,
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: width / 115,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          );
                                        }),
                                      ),
                                      SizedBox(height: height/4,),
                                      if (totalPages > 0) ...[
                                        SizedBox(height: 16),
                                        _buildPagination(totalPages, paginationProvider),
                                      ],
                                    ],
                                  );
                                },
                              ),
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
    );
  }

  Widget _buildPagination(int totalPages, PaginationProvider provider) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(
        color: whiteFFFF,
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
                ? () => provider.previousPage()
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
                ? () => provider.nextPage(totalPages)
                : null,
            color: provider.currentPage < totalPages
                ? const Color(0xFF3F9DE0)
                : Colors.grey,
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
          color: provider.currentPage == pageNum
              ? const Color(0xFF3F9DE0)
              : Colors.grey,
          fontWeight: provider.currentPage == pageNum
              ? FontWeight.bold
              : FontWeight.normal,
        ),
      ),
    );
  }
}
