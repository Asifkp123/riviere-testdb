import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/financeManagerMainProvider.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../Controllers/dashboardScreenController.dart';
import '../Controllers/finance_manager_controllers.dart';
import '../model/modelClass.dart';
import 'Corporate Customers/widgets/custom_tabs_for_FM.dart';

class FinanceSettlementTab extends StatelessWidget {
  FinanceSettlementTab({super.key});
  @override
  Widget build(BuildContext context) {
    return Consumer<FinanaceManagerMainProvider>(
        builder: (context2, value2, child) {
      return Consumer<FinanceManagerProvider>(builder: (context, value, child) {
        String selectedCategory = value.selectedTab;
        // WidgetsBinding.instance.addPostFrameCallback((_) {
        //   if (!value2.hasInitialDataFetch &&
        //       value2.filteredSettlementReport.isEmpty &&
        //       !value2.isLoading) {
        //     print("Initial load - fetching all settlement data");
        //     value2.fetchSettlementReport();
        //   }
        // });

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CustomTabBarForFM(
                  tabs: [
                    "All",
                    ...value2.regionsListForFM
                        .map((region) => region.regionName)
                        .toList()
                  ],
                  onTabChanged: (selectedTab) {},
                ),

                sizedBoxWT15,
                Center(
                  child: InkWell(
                    onTap: () {
                      value2.downloadSettlementReportPDF(context, value2);
                    },
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            offset: Offset(0, 4),
                            blurRadius: 8,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Center(
                          child: Image.asset(
                            "assets/images/vscode-icons_file-type-pdf2.png",
                            scale: 4,
                          )),
                    ),
                  ),
                ),
                sizedBoxWT10,
                Center(
                  child: InkWell(
                    onTap: () {
                     value2. downloadSettlementReportExcel(context, value2);

                    },
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            offset: Offset(0, 4),
                            blurRadius: 8,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Center(
                          child: Image.asset(
                            "assets/images/vscode-icons_file-type-excel.png",
                            scale: 4,
                          )),
                    ),
                  ),
                ),
              ],
            ),
            getContentForSelectedCategory(
                selectedCategory, context, value2.regionsListForFM,value2),

          ],
        );
      });
    });
  }
  Widget getContentForSelectedCategory(String category, BuildContext context,
      List<RegionModelForFc> regionsList, FinanaceManagerMainProvider provider) {

    if (category == "All") {
      return FinanceSettlementReport(context);
    }

    bool regionExists = regionsList.any((region) => region.regionName == category);

    if (regionExists) {
      if (provider.filteredSettlementReport.isNotEmpty) {
        return FinanceSettlementReport(context);
      } else if (provider.hasInitialDataFetch) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      } else {
        return const Center(
          child: Text(
            "No Data Available",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        );
      }
    } else {
      return const Center(
        child: Text(
          "No Data Available",
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
      );
    }
  }
}

class CustomTabBarForFM extends StatelessWidget {
  final List<String> tabs;
  final Function(String) onTabChanged;
  final String initialTab;

  const CustomTabBarForFM({
    super.key,
    required this.tabs,
    required this.onTabChanged,
    this.initialTab = 'All',
  });

  BoxDecoration _buildContainerDecoration(
      {required BuildContext context, required bool isSelected}) {
    return BoxDecoration(
      color: isSelected ? blue3F9D : whiteFFFF,
      border: Border.all(color: isSelected ? blue3F9D : grey9B9B),
      borderRadius: BorderRadius.circular(30),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          offset: const Offset(0, 1),
          blurRadius: 3,
          spreadRadius: -0.25,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FinanaceManagerMainProvider>(
        builder: (context1, value, child) {
      return Consumer<FinanceManagerProvider>(
        builder: (context, tabProvider, child) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: tabs.map((tab) {
                bool isSelected = tabProvider.selectedTab == tab;
                return GestureDetector(
                  onTap: () async {
                    tabProvider.selectTab(tab);

                    if (tab == "All") {
                      // value.fetchSettlementReportAlgolia(regionId: tab,singleDate: value.selectedToDate,);
                      await value.setSelectedRegion( "All",  "All");
                      value.getRoutesByRegion(context,"All");
                      value.fetchCashiersByJobRole();
                    } else {
                      String? regionId;
                      String? regionName;
                      for (var region in value.regionsListForFM) {
                        if (region.regionName == tab) {
                          regionId = region.regionId;
                          regionName = region.regionName;
                          break;
                        }
                      }

                      if (regionId != null) {
                       await value.setSelectedRegion(regionId, regionName!);
                        // value.fetchSettlementReportAlgolia(regionId: regionId,singleDate: value.selectedToDate,);
                        value.getRoutesByRegion(context, regionId);
                        value.fetchCashiersByJobRole();
                      } else {
                        print("Region not found: $tab");
                        // value.fetchSettlementReportAlgolia();
                      }
                    }

                    onTabChanged(tab);
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    decoration: _buildContainerDecoration(
                        context: context, isSelected: isSelected),
                    child: Text_Widget(
                      text: tab,
                      fontSize: font14,
                      fontweight: wt400,
                      color: isSelected ? whiteFFFF : black0000,
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        },
      );
    });
  }
}



Widget FinanceSettlementReport(BuildContext context) {
  ScrollController verticalScrollCT = ScrollController();
  ScrollController verticalScrollCT2 = ScrollController();
  ScrollController horizontalScrollCT = ScrollController();
  ScrollController horizontalScrollCT2 = ScrollController();
  ScrollController horizontalScrollCT3 = ScrollController();

  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Expanded(
    child: Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15),
        child: Column(
          children: [
            Consumer<FinanaceManagerMainProvider>(
              builder: (context, provider, child) {
                // Show loading indicator
                if (provider.hasInitialDataFetch) {
                  return Container(
                    // height: height / 2,
                    width: width,
                    alignment: Alignment.center,
                    child: const CircularProgressIndicator(),
                  );
                }

                if (provider.filteredSettlementReport.isEmpty) {
                  return Container(
                    // height: height / 2,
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

                double totalSalesByCard = provider.filteredSettlementReport
                    .fold(
                        0.0,
                        (sum, item) =>
                            sum + (item.salesByCard?.toDouble() ?? 0.0));
                double totalSalesByCredit =
                    provider.filteredSettlementReport.fold(
                        0.0,
                        (sum, item) =>
                            sum + (item.salesByCredit?.toDouble() ?? 0.0));
                double totalSalesByCash = provider.filteredSettlementReport
                    .fold(
                        0.0,
                        (sum, item) =>
                            sum + (item.salesByCash?.toDouble() ?? 0.0));
                double totalCredit = provider.filteredSettlementReport
                    .fold(
                        0.0,
                        (sum, item) =>
                            sum + (item.creditAmount?.toDouble() ?? 0.0));

                return Column(
                  children: [
                    // Horizontal Scroll for Header, Table, and Footer
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      controller: horizontalScrollCT3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header Row

                           Container(
                              // padding:
                              //     const EdgeInsets.symmetric(horizontal: 10),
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
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Text(
                                        "Sl No",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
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
                                      "Total Sales Amount",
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
                                      "Total Received Amount",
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
                                      "Sales by Coupon",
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
                                      "Sales By Credit",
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
                                      "Bottle Loss",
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
                                      "Deposit Return",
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
                                      "Coupon Book Sale",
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
                                      "Shortage",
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
                                      "Credit Party",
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
                          Container(
                            height:height/1.55,
                            child: SingleChildScrollView(
                              controller: verticalScrollCT,
                              scrollDirection: Axis.vertical,
                              child: SingleChildScrollView(
                                controller: horizontalScrollCT2,
                                scrollDirection: Axis.horizontal,
                                child: Container(
                                  child: Table(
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
                                      12: FixedColumnWidth(width / 6),
                                      13: FixedColumnWidth(width / 6),
                                      14: FixedColumnWidth(width / 6),
                                      15: FixedColumnWidth(width / 6),
                                      16: FixedColumnWidth(width / 6),
                                      17: FixedColumnWidth(width / 6),
                                      18: FixedColumnWidth(width / 5.5),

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
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: (settlement
                                                                      .salesByCard ??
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
                                                  const SizedBox(width: 5),
                                                  Container(
                                                    width: width / 30,
                                                    height: height / 40,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(5),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        (settlement.salesByCardCount?.toStringAsFixed(0) ??
                                                                0)
                                                            .toString(),
                                                        style: GoogleFonts.poppins(
                                                          color: blue2C3F,
                                                          fontWeight:
                                                              FontWeight.w600,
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
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: (settlement
                                                                      .salesByCredit?.toStringAsFixed(2) ??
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
                                                  const SizedBox(width: 5),
                                                  Container(
                                                    width: width / 30,
                                                    height: height / 40,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(5),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        (settlement.salesByCreditCount?.toStringAsFixed(0) ??
                                                                0)
                                                            .toString(),
                                                        style: GoogleFonts.poppins(
                                                          color: blue2C3F,
                                                          fontWeight:
                                                              FontWeight.w600,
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
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: (settlement
                                                                      .salesByCash?.toStringAsFixed(2) ??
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
                                                  const SizedBox(width: 5),
                                                  Container(
                                                    width: width / 30,
                                                    height: height / 40,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(8),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        (settlement.salesByCashCount?.toStringAsFixed(0) ??
                                                                0)
                                                            .toString(),
                                                        style: GoogleFonts.poppins(
                                                          color: blue2C3F,
                                                          fontWeight:
                                                              FontWeight.w600,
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
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.only(left: 20),
                                                child: Text(
                                               (settlement.totalSalesAmount?? 0).toStringAsFixed(2),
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
                                                padding:
                                                    const EdgeInsets.only(left: 20),
                                                child: Text(
                                                  (settlement.cashReceived?? 0).toStringAsFixed(2),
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
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: ((settlement.salesByCouponAmount?? 0).toStringAsFixed(2)),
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
                                                  const SizedBox(width: 5),
                                                  Container(
                                                    width: width / 30,
                                                    height: height / 40,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(5),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        (settlement.salesByCouponCount?? 0).toStringAsFixed(0),
                                                        style: GoogleFonts.poppins(
                                                          color: blue2C3F,
                                                          fontWeight:
                                                          FontWeight.w600,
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
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: (settlement
                                                              .salesByCredit?? 0).toStringAsFixed(2),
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
                                                  const SizedBox(width: 5),
                                                  Container(
                                                    width: width / 30,
                                                    height: height / 40,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(5),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        (settlement.salesByCreditCount?? 0).toStringAsFixed(0),
                                                        style: GoogleFonts.poppins(
                                                          color: blue2C3F,
                                                          fontWeight:
                                                          FontWeight.w600,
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
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: (settlement
                                                              .penalty?? 0).toStringAsFixed(2),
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
                                                  const SizedBox(width: 5),
                                                  Container(
                                                    width: width / 30,
                                                    height: height / 40,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(5),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        (settlement.penaltyCount?? 0).toStringAsFixed(0),
                                                        style: GoogleFonts.poppins(
                                                          color: blue2C3F,
                                                          fontWeight:
                                                          FontWeight.w600,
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
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: (settlement
                                                              .depositReturnedAmount?? 0).toStringAsFixed(2),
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
                                                  const SizedBox(width: 5),
                                                  Container(
                                                    width: width / 30,
                                                    height: height / 40,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(5),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        (settlement.depositReturnedCount?? 0).toStringAsFixed(0),
                                                        style: GoogleFonts.poppins(
                                                          color: blue2C3F,
                                                          fontWeight:
                                                          FontWeight.w600,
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
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: (settlement
                                                              .couponBookSaleAmount?? 0).toStringAsFixed(2),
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
                                                  const SizedBox(width: 5),
                                                  Container(
                                                    width: width / 30,
                                                    height: height / 40,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(5),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        (settlement.couponBookSaleCount?? 0).toStringAsFixed(0),
                                                        style: GoogleFonts.poppins(
                                                          color: blue2C3F,
                                                          fontWeight:
                                                          FontWeight.w600,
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
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: (settlement
                                                              .shortageAmount?? 0).toStringAsFixed(2),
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
                                                  const SizedBox(width: 5),
                                                  Container(
                                                    width: width / 30,
                                                    height: height / 40,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(5),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        (settlement.shortageCount?? 0).toStringAsFixed(0),
                                                        style: GoogleFonts.poppins(
                                                          color: blue2C3F,
                                                          fontWeight:
                                                          FontWeight.w600,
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
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: (settlement
                                                              .pendingAmount?.toStringAsFixed(2) ??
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
                                                ],
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Padding(
                                                padding:
                                                const EdgeInsets.only(left: 20),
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
                                          ),

                                        ],
                                      );
                                    }),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Footer Row
                          Row(
                            children: [
                              Container(
                                width: width / 20,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 10,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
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
                                    fontSize: 12,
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
                                    fontSize: 12,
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
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 5.8,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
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
                              Container(
                                width: width / 6,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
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
                              Container(
                                width: width / 6,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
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
                                    fontSize: 12,
                                  ),
                                ),
                              ),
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
                                    fontSize: 12,
                                  ),
                                ),
                              ),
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
                                    fontSize: 12,
                                  ),
                                ),
                              ),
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
                                    fontSize: 12,
                                  ),
                                ),
                              ),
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
                                    fontSize: 12,
                                  ),
                                ),
                              ),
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
                                    fontSize: 12,
                                  ),
                                ),
                              ),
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
                                    fontSize: 12,
                                  ),
                                ),
                              ),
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
                                    fontSize: 12,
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
                              Container(
                                width: width / 5.5,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    if (provider.hasInitialDataFetch)
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    ),
  );
}
