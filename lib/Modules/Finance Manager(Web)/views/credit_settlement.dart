import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../Controllers/financeManagerMainProvider.dart';
import '../Controllers/finance_manager_controllers.dart';
import '../model/modelClass.dart';
import 'Corporate Customers/widgets/custom_tabs_for_FM.dart';

class CreditSettlement extends StatelessWidget {
  CreditSettlement({super.key});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<FinanaceManagerMainProvider>(
        builder: (context2, value2, child) {
          return Consumer<FinanceManagerProvider>(builder: (context, value, child) {
            String selectedCategory = value.selectedTab;
            // WidgetsBinding.instance.addPostFrameCallback((_) {
            //   if (!value2.hasInitialDataFetchCredit &&
            //       value2.filteredCreditReport.isEmpty &&
            //       !value2.isLoading) {
            //     print("Initial load - fetching all Credit settlement data");
            //     value2.fetchCreditSettlementReport();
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
                          value2.creditSettlementReportPDF(context, value2);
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
                          value2. creditSettlementReportExcel(context, value2);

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
                sizedBoxHT15,
                Row(
                  children: [
                    Container(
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
                            text: "Credit Amount (AED)",
                            fontSize: 10,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: NumberFormat("#,##0.00")
                                .format(value2.totalCreditAmount),
                            fontSize: 14,
                            fontweight: wt700,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),
                    sizedBoxWT10,
                    Container(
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
                            text: "Amount Paid (AED)",
                            fontSize: 10,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: NumberFormat("#,##0.00")
                                .format(value2.totalReceivedAmount),
                            fontSize: 14,
                            fontweight: wt700,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),
                    sizedBoxWT10,
                    Container(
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
                            text: "Credit Balance",
                            fontSize: 10,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: NumberFormat("#,##0.00")
                                .format(value2.totalPendingAmount),
                            fontSize: 14,
                            fontweight: wt700,
                            color: blue3F9D,
                          ),
                        ],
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
      return CreditSettlementReport(context);
    }

    bool regionExists = regionsList.any((region) => region.regionName == category);

    if (regionExists) {
      if (provider.filteredCreditReport.isNotEmpty) {
        return CreditSettlementReport(context);
      } else if (provider.hasInitialDataFetchCredit) {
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
                      onTap: () async{
                        value.clearCreditSettlementReportSearch();
                        value.clearCreditSettlementDateFilter();
                        tabProvider.selectTab(tab);

                        if (tab == "All") {
                          await value.setSelectedRegion( "All",  "All");
                          value.getRoutesByRegion(context,"All");
                          value.fetchCashiersByJobRole();
                          // value.fetchCreditSettlementReport();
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
                            // value.fetchCreditSettlementReport(regionId: regionId);
                          } else {
                            print("Region not found: $tab");
                            // value.fetchCreditSettlementReport();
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

Widget CreditSettlementReport(BuildContext context) {
  ScrollController verticalScrollCT = ScrollController();
  ScrollController horizontalScrollCT = ScrollController();
  ScrollController horizontalScrollCT2 = ScrollController();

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
              child: Consumer<FinanaceManagerMainProvider>(
                builder: (context, provider, child) {
                  // Show loading indicator
                  if (provider.hasInitialDataFetchCredit) {
                    return Container(
                      height: height / 2,
                      width: width,
                      alignment: Alignment.center,
                      child: const CircularProgressIndicator(),
                    );
                  }

                  if (provider.creditSettlementReportList.isEmpty) {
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
                  return SingleChildScrollView(
                    controller: horizontalScrollCT,
                    scrollDirection: Axis.horizontal,
                    child: Column(
                      children: [
                        // Horizontal Scroll for Header, Table, and Footer
                        Column(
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
                            Consumer<FinanaceManagerMainProvider>(
                              builder: (context2,value2,child) {
                                return value2.filteredCreditReport.isEmpty?
                                Text(
                                  "No data available",
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.grey[600],
                                  ),
                                ):
                                  Container(
                                    height: height/1.7,
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.vertical,
                                      controller: verticalScrollCT,
                                      child: Table(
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
                                            provider.filteredCreditReport.length,
                                                (index) {
                                              Color colorRow =
                                              index.isEven ? Colors.white : whiteF4F4;
                                              final settlement =
                                              provider.filteredCreditReport[index];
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
                                                        const EdgeInsets.only(left: 2),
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
                                                                  settlement.addedByDate != null
                                                                      ? value100
                                                                      .outputDateFormat
                                                                      .format(settlement
                                                                      .addedByDate!)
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
                                                  // Time
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding: const EdgeInsets.only(left: 5),
                                                        child: Text(
                                                          settlement.addedByDate != null
                                                              ? DateFormat.jm().format(settlement.addedByDate!)
                                                              : '',
                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  // Cashier
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding: const EdgeInsets.symmetric(horizontal: 8),
                                                        child: Text(
                                                          settlement.addedByName ?? '',
                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  // Route
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding: const EdgeInsets.symmetric(horizontal: 15),
                                                        child: Text(
                                                          settlement.staffRoute
                                                            ??
                                                              '',
                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  // Staff
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding: const EdgeInsets.symmetric(horizontal: 9),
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
                                                  ),
                                                  // Credit Amount
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding: const EdgeInsets.symmetric(horizontal: 14),
                                                        child: RichText(
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text: (settlement
                                                                    .totalCredit?.toStringAsFixed(2)??
                                                                    0)
                                                                    .toString(),
                                                                style: GoogleFonts.poppins(
                                                                  color: black1111,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                              TextSpan(
                                                                text: ' AED',
                                                                style: GoogleFonts.poppins(
                                                                  color: black1111,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  // Amount Paid
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding: const EdgeInsets.symmetric(horizontal: 12),
                                                        child: RichText(
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text: (settlement
                                                                    .receivedAmount ??
                                                                    0)
                                                                    .toString(),
                                                                style: GoogleFonts.poppins(
                                                                  color: black1111,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                              TextSpan(
                                                                text: ' AED',
                                                                style: GoogleFonts.poppins(
                                                                  color: black1111,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  // Credit Balance
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding: const EdgeInsets.symmetric(horizontal: 12),
                                                        child: RichText(
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text: (settlement
                                                                    .pendingAmount?.toStringAsFixed(2) ??
                                                                    0)
                                                                    .toString(),
                                                                style: GoogleFonts.poppins(
                                                                  color: black1111,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                              TextSpan(
                                                                text: ' AED',
                                                                style: GoogleFonts.poppins(
                                                                  color: black1111,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: 12,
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
                                    ),
                                  );
                              }
                            ),
                            // Footer Row

                          ],
                        ),
                        if (provider.hasInitialDataFetchCredit)
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Center(child: CircularProgressIndicator()),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    ),
  );
}