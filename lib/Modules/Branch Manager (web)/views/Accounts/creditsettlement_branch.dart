import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/report_section_widgets.dart';
import '../../../../Widgets/calendarWidgets/app_date_button.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Branch Controller/creditSettlementProviderBM.dart';

class CreditsettlementBranch extends StatefulWidget {
  final String? regionId;
  const CreditsettlementBranch({super.key, this.regionId});

  @override
  State<CreditsettlementBranch> createState() => _CreditsettlementBranchState();
}

class _CreditsettlementBranchState extends State<CreditsettlementBranch> {
  final ScrollController verticalScrollCT = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String userRegion = (widget.regionId != null && widget.regionId!.isNotEmpty)
          ? widget.regionId!
          : (prefs.getString('regionId') ?? prefs.getString('region') ?? '');
      if (!mounted) return;
      final creditProvider =
          Provider.of<CreditSettlementProviderBM>(context, listen: false);
      creditProvider.creditSearchController.removeListener(_onSearchChanged);
      creditProvider.creditSearchController.addListener(_onSearchChanged);
      await creditProvider.resetAndFetchPendingTaskProvider(userRegion: userRegion);
    });
  }

  void _onSearchChanged() {
    if (mounted) {
      Provider.of<CreditSettlementProviderBM>(context, listen: false).filterSettlements();
    }
  }

  @override
  void dispose() {
    verticalScrollCT.dispose();
    super.dispose();
  }

  Widget _buildSummaryCard({
    required String title,
    required double amount,
    required double width,
  }) {
    return Container(
      height: 60,
      width: width > 1200 ? width / 7.5 : 180,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: blueF3FF,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text_Widget(
            text: title,
            fontSize: 10,
            fontweight: wt400,
            color: grey5454,
          ),
          sizedBoxHT4,
          Text_Widget(
            text: NumberFormat("#,##0.00").format(amount),
            fontSize: 14,
            fontweight: wt700,
            color: blue3F9D,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: whiteFFFF,
          title: Text(
            "Credit Settlement Report",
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
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                width: width,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: cl000000.withValues(alpha: 0.05),
                      spreadRadius: 0,
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Consumer<CreditSettlementProviderBM>(
                  builder: (context, value, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Summary Cards Row
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              _buildSummaryCard(
                                title: "Total Credit Amount(AED)",
                                amount: value.todayCreditAmountOneDayBack,
                                width: width,
                              ),
                              const SizedBox(width: 12),
                              _buildSummaryCard(
                                title: "Today Credit(AED)",
                                amount: value.totalCreditAmount,
                                width: width,
                              ),
                              const SizedBox(width: 12),
                              _buildSummaryCard(
                                title: "Amount Paid(AED)",
                                amount: value.totalReceivedAmount,
                                width: width,
                              ),
                              const SizedBox(width: 12),
                              _buildSummaryCard(
                                title: "Total Credit Balance(AED)",
                                amount: value.totalPendingAmount,
                                width: width,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Filters Row
                        LayoutBuilder(
                          builder: (context, constraints) {
                            return Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              alignment: WrapAlignment.start,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                CustomSearchField(
                                  width: 250,
                                  controller: value.creditSearchController,
                                  hintText: 'Search Here',
                                ),
                                SizedBox(
                                  width: 240,
                                  child: AppDateButton(
                                    fromDate: value.filterStartDate,
                                    toDate: value.filterEndDate,
                                    onDateRangeSelected: (start, end) {
                                      if (start == null && end == null) {
                                        value.setFilterFromDate(null);
                                        value.setFilterToDate(null);
                                      } else {
                                        value.setFilterFromDate(start);
                                        value.setFilterToDate(end ?? start);
                                      }
                                    },
                                    onClear: () {
                                      value.setFilterFromDate(null);
                                      value.setFilterToDate(null);
                                    },
                                  ),
                                ),
                                CustomDropdownButton(
                                  options: value.routeByRegionList,
                                  initialValue: value.selectedRouteNo.isNotEmpty &&
                                          value.selectedRouteNo != "Route" &&
                                          value.selectedRouteNo != "Select Route" &&
                                          value.selectedRouteNo != "All"
                                      ? value.selectedRouteNo
                                      : null,
                                  hintText: "Route",
                                  width: 120,
                                  onSelected: (String val) {
                                    value.setSelectedRouteNo(val);
                                  },
                                  onChanged: (String val) {
                                    if (val.isEmpty) {
                                      value.setSelectedRouteNo(null);
                                    }
                                  },
                                ),
                                CustomDropdownButton(
                                  options: value.staffTypeList,
                                  initialValue: value.selectedStaffType != null &&
                                          value.selectedStaffType!.isNotEmpty &&
                                          value.selectedStaffType != "Staff Type" &&
                                          value.selectedStaffType != "Select Staff Type" &&
                                          value.selectedStaffType != "All"
                                      ? value.selectedStaffType
                                      : null,
                                  hintText: "Staff Type",
                                  width: 140,
                                  onSelected: (String val) {
                                    value.setSelectedStaffType(val, regionId: widget.regionId);
                                  },
                                  onChanged: (String val) {
                                    if (val.isEmpty) {
                                      value.setSelectedStaffType(null, regionId: widget.regionId);
                                    }
                                  },
                                ),
                                CustomDropdownButton(
                                  options: value.staffList,
                                  initialValue: value.selectedStaff,
                                  hintText: "Staff",
                                  width: 160,
                                  onSelected: (String val) {
                                    value.setSelectedStaff(val);
                                  },
                                  onChanged: (String val) {
                                    if (val.isEmpty) {
                                      value.setSelectedStaff(null);
                                    }
                                  },
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SearchButton(
                                      onTap: () {
                                        value.fetchSettlements(
                                            isRefresh: true,
                                            regionId: widget.regionId,
                                            role: 'BM');
                                      },
                                    ),
                                    sizedBoxWT12,
                                    RefreshButton(
                                      onTap: () {
                                        value.resetAndFetchPendingTaskProvider(
                                            userRegion: widget.regionId);
                                      },
                                    ),
                                    sizedBoxWT12,
                                     ExcelDownloadButton(
                                       isLoading: value
                                           .isDownloadingCreditSettlementExcel,
                                       progress:
                                           value.creditSettlementExcelProgress,
                                       onTap: () {
                                         value.downloadCreditSettlementReportExcel(
                                             context, widget.regionId);
                                       },
                                     ),
                                    // sizedBoxWT12,
                                    // InkWell(
                                    //   onTap: () {
                                    //     value.downloadFilteredSettlementsAsPDF();
                                    //   },
                                    //   child: Container(
                                    //     height: 48,
                                    //     width: 48,
                                    //     decoration: BoxDecoration(
                                    //       borderRadius: BorderRadius.circular(24),
                                    //       color: whiteFFFF,
                                    //       border: Border.all(color: grey9B9B),
                                    //       boxShadow: [
                                    //         BoxShadow(
                                    //           color: const Color(0xff0C0C0D)
                                    //               .withValues(alpha: 0.05),
                                    //           spreadRadius: -1,
                                    //           blurRadius: 4,
                                    //           offset: const Offset(0, 4),
                                    //         ),
                                    //       ],
                                    //     ),
                                    //     child: Center(
                                    //       child: Image.asset(
                                    //         "assets/icons/pdf.png",
                                    //         scale: 5,
                                    //       ),
                                    //     ),
                                    //   ),
                                    // ),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Flexible(
                fit: FlexFit.tight,
                child: Container(
                  width: width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                  ),
                  child: Consumer<CreditSettlementProviderBM>(
                    builder: (context, provider, child) {
                      if (provider.isLoadingSettlements) {
                        return const Center(
                          child: CircularProgressIndicator(color: blue3F9D),
                        );
                      }

                      if (provider.filteredSettlements.isEmpty) {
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

                      return Column(
                        children: [
                          Flexible(
                            fit: FlexFit.tight,
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: SizedBox(
                                width: width < 1200 ? 1200 : width,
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
                                            width: 60,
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
                                            width: 100,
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
                                            width: 90,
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
                                            width: 130,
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
                                            width: 90,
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
                                            width: 140,
                                            child: Text(
                                              "Staff Name",
                                              style: GoogleFonts.poppins(
                                                color: black1111,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 110,
                                            child: Text(
                                              "Staff Type",
                                              style: GoogleFonts.poppins(
                                                color: black1111,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 130,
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
                                            width: 130,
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
                                            width: 130,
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
                                    Flexible(
                                      fit: FlexFit.tight,
                                      child: ListView.builder(
                                        controller: verticalScrollCT,
                                        itemCount: provider.paginatedSettlements.length,
                                        itemBuilder: (context, index) {
                                          final settlement =
                                              provider.paginatedSettlements[index];
                                          final actualIndex =
                                              ((provider.currentPage - 1) *
                                                      provider.itemsPerPage) +
                                                  index +
                                                  1;
                                          bool isEven = index.isEven;

                                          return Container(
                                            height: 48,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10),
                                            decoration: BoxDecoration(
                                              color: isEven ? Colors.white : whiteF4F4,
                                            ),
                                            child: Row(
                                              children: [
                                                SizedBox(
                                                  width: 60,
                                                  child: Text(
                                                    "$actualIndex",
                                                    style: GoogleFonts.poppins(
                                                      color: black1111,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 100,
                                                  child: Text(
                                                    DateFormat('dd/MM/yyyy')
                                                        .format(settlement.settlementDate),
                                                    style: GoogleFonts.poppins(
                                                      color: black1111,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 90,
                                                  child: Text(
                                                    DateFormat('hh:mm a')
                                                        .format(settlement.settlementDate),
                                                    style: GoogleFonts.poppins(
                                                      color: black1111,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 130,
                                                  child: Text(
                                                    settlement.addedByName,
                                                    style: GoogleFonts.poppins(
                                                      color: black1111,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 12,
                                                    ),
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 90,
                                                  child: Text(
                                                    settlement.salesmanRoute,
                                                    style: GoogleFonts.poppins(
                                                      color: black1111,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 12,
                                                    ),
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 140,
                                                  child: Text(
                                                    settlement.salesmanName,
                                                    style: GoogleFonts.poppins(
                                                      color: black1111,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 12,
                                                    ),
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 110,
                                                  child: Text(
                                                    settlement.staffType,
                                                    style: GoogleFonts.poppins(
                                                      color: black1111,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 12,
                                                    ),
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 130,
                                                  child: Text(
                                                    "${settlement.totalCredit.toStringAsFixed(2)} AED",
                                                    style: GoogleFonts.poppins(
                                                      color: black1111,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 130,
                                                  child: Text(
                                                    "${settlement.receivedAmount.toStringAsFixed(2)} AED",
                                                    style: GoogleFonts.poppins(
                                                      color: black1111,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 130,
                                                  child: Text(
                                                    "${settlement.pendingAmount.toStringAsFixed(2)} AED",
                                                    style: GoogleFonts.poppins(
                                                      color: black1111,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 12,
                                                    ),
                                                  ),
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
                          ),
                          _buildPagination(provider),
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

  Widget _buildPagination(CreditSettlementProviderBM provider) {
    if (provider.totalDocs == 0 && provider.filteredSettlements.isEmpty) {
      return const SizedBox.shrink();
    }

    final totalPages = provider.totalPages;
    final currentPage = provider.currentPage;

    List<int> pageNumbers = [];
    pageNumbers.add(1);

    for (int i = currentPage - 1; i <= currentPage + 1; i++) {
      if (i > 1 && i < totalPages) {
        pageNumbers.add(i);
      }
    }

    if (totalPages > 1) {
      pageNumbers.add(totalPages);
    }
    pageNumbers = pageNumbers.toSet().toList()..sort();

    List<Widget> paginationItems = [];

    // Previous Button
    final bool canGoPrev = currentPage > 1 && !provider.isLoadingSettlements;
    paginationItems.add(
      InkWell(
        onTap: canGoPrev
            ? () => provider.prevPage(regionId: widget.regionId)
            : null,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.chevron_left,
              color: canGoPrev ? blue3F9D : grey9B9B,
              size: 20,
            ),
            const SizedBox(width: 4),
            Text(
              "Previous",
              style: GoogleFonts.poppins(
                color: canGoPrev ? blue3F9D : grey9B9B,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );

    paginationItems.add(const SizedBox(width: 8));

    int? lastPage;
    for (int pageNum in pageNumbers) {
      if (lastPage != null && pageNum > lastPage + 1) {
        paginationItems.add(
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: Text(
              "...",
              style: GoogleFonts.poppins(
                color: grey5454,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        );
      }

      bool isSelected = pageNum == currentPage;
      paginationItems.add(
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: InkWell(
            onTap: (!isSelected && !provider.isLoadingSettlements)
                ? () => provider.setPage(pageNum, regionId: widget.regionId)
                : null,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: isSelected ? Colors.grey[300]: Colors.transparent,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                pageNum.toString(),
                style: GoogleFonts.poppins(
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: black1111,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ),
      );

      lastPage = pageNum;
    }

    paginationItems.add(const SizedBox(width: 8));

    // Next Button
    final bool canGoNext = currentPage < totalPages && !provider.isLoadingSettlements;
    paginationItems.add(
      InkWell(
        onTap: canGoNext
            ? () => provider.nextPage(regionId: widget.regionId)
            : null,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Next",
              style: GoogleFonts.poppins(
                color: canGoNext ? blue3F9D : grey9B9B,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.chevron_right,
              color: canGoNext ? blue3F9D : grey9B9B,
              size: 20,
            ),
          ],
        ),
      ),
    );

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: paginationItems,
      ),
    );
  }
}
