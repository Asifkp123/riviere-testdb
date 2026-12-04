import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/models/coupon_redemption_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CouponIssueReport extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const CouponIssueReport({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<CouponIssueReport> createState() => _CouponIssueReportState();
}

class _CouponIssueReportState extends State<CouponIssueReport> {
  ReportFilterModel? appliedFilters;
  int currentPage = 1;
  int rowsPerPage = 50;

  bool get isBranchManager =>
      widget.userRole == 'Branch Manager' ||
      (widget.branchRegion != null && widget.branchRegion!.isNotEmpty);

  String? get effectiveRegion {
    if (appliedFilters?.region != null && appliedFilters!.region!.isNotEmpty) {
      return appliedFilters!.region;
    }
    if (isBranchManager) {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      return widget.branchRegion ??
          (adminPro.bmRegionNames.isNotEmpty
              ? adminPro.bmRegionNames.first
              : null);
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    if (isBranchManager &&
        widget.branchRegion != null &&
        widget.branchRegion!.isNotEmpty) {
      appliedFilters = ReportFilterModel(region: widget.branchRegion);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      if (isBranchManager) {
        final regions = await adminPro.loadBmAssignedRegions(
          branchRegion: widget.branchRegion,
          branchRegionId: widget.branchRegionId,
        );
        if (mounted) {
          if (appliedFilters?.region == null ||
              appliedFilters!.region!.isEmpty) {
            final defaultReg = widget.branchRegion ??
                (regions.isNotEmpty ? regions.first : null);
            if (defaultReg != null && defaultReg.isNotEmpty) {
              setState(() {
                appliedFilters = (appliedFilters ?? const ReportFilterModel())
                    .copyWith(region: defaultReg);
              });
            }
          }
        }
      }
      if (adminPro.regionListForRepost.length <= 1) {
        adminPro.fetchRegionsFromFirestore();
      }
      if (adminPro.allCouponsListForReport.isEmpty) {
        adminPro.fetchCouponNamesForReport();
      }
      if (adminPro.phoneOrderStaffList.isEmpty) {
        adminPro.fetchStaffForPhoneOrderFilter();
      }
      _fetchData(page: 0);
    });
  }

  Future<void> _fetchData({int page = 0}) async {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    final region = appliedFilters?.region ?? effectiveRegion ?? 'Region';
    final staffType = appliedFilters?.staffType ?? 'Staff Type';
    final staffQuery = appliedFilters?.staff ?? '';
    final product = appliedFilters?.product ?? 'Coupon Name';
    final queryText = adminPro.couponIssueReportSearchQuery.text.trim();

    DateTime? fromDate;
    DateTime? toDate;
    if (appliedFilters?.dateRange != null) {
      fromDate = DateTime(
        appliedFilters!.dateRange!.start.year,
        appliedFilters!.dateRange!.start.month,
        appliedFilters!.dateRange!.start.day,
        0,
        0,
        0,
      );
      toDate = DateTime(
        appliedFilters!.dateRange!.end.year,
        appliedFilters!.dateRange!.end.month,
        appliedFilters!.dateRange!.end.day,
        23,
        59,
        59,
        999,
      );
    } else {
      fromDate = null;
      toDate = null;
    }

    // Keep provider state in sync
    adminPro.couponIssueReportPageSize = rowsPerPage;
    adminPro.selectedRegionForCustomerReport = region;
    adminPro.setSelectedCouponNameReport(product);
    adminPro.setSelectedStaffTypeReport(staffType);
    adminPro.updateSelectedValue(staffQuery);
    adminPro.fromCustomerReportDate = fromDate;
    adminPro.toCustomerReportDate = toDate;

    if (page == 0) {
      await adminPro.fetchInitialCouponIssueReport(
        staffType: staffType,
        staffQuery: staffQuery,
        routeQuery: null,
        regionQuery: region,
        queryText: queryText,
        fromDate: fromDate,
        toDate: toDate,
      );
    } else {
      await adminPro.fetchCouponIssueReportAtPage(
        page,
        staffType: staffType,
        staffQuery: staffQuery,
        routeQuery: null,
        regionQuery: region,
        queryText: queryText,
        fromDate: fromDate,
        toDate: toDate,
      );
    }
  }

  final List<String> headingsForCustomerConsumption = const [
    'SL',
    'Added Date',
    'Region',
    'Transfer Staff Type',
    'Transfer Staff Name',
    'Accepted Staff Name',
    'Accepted Staff Type',
    'Issued Coupon Book',
    'Issued Coupon Count',
  ];

  void _openFilterDialog(
    BuildContext context,
    AdminProvider adminPro,
  ) async {
    if (adminPro.regionListForRepost.length <= 1) {
      await adminPro.fetchRegionsFromFirestore();
    }
    if (adminPro.allCouponsListForReport.isEmpty) {
      await adminPro.fetchCouponNamesForReport();
    }
    if (adminPro.phoneOrderStaffList.isEmpty) {
      await adminPro.fetchStaffForPhoneOrderFilter();
    }
    if (!mounted) return;

    final initialFilter = isBranchManager
        ? (appliedFilters ??
            (effectiveRegion != null
                ? ReportFilterModel(region: effectiveRegion)
                : null))
        : appliedFilters;

    final result = await showDialog<ReportFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return ReportFilterDialog(
          initialFilter: initialFilter,
          // Enabled filters for Coupon Issue Report
          showDate: true,
          showRegion: true,
          showStaffType: true,
          showStaff: true,
          showProduct: true,
          // Disabled unused filters
          showRoute: false,
          showCustomerType: false,
          showServiceDay: false,
          showLocation: false,
          showBuildingDetails: false,
          showCreatedDate: false,
          showPurchaseDate: false,
          showFoc: false,
          showMfoc: false,
          showPetBottleCustomer: false,
          showPetBottleFoc: false,
          showConsumptionBottle: false,
          showDsrBottles: false,
          showPrice: false,
          showOthers: false,
          // Dynamic data options
          regions: isBranchManager
              ? adminPro.bmRegionNames
              : adminPro.regionListForRepost,
          products: adminPro.uniqueCouponNamesInReport.length > 1
              ? adminPro.uniqueCouponNamesInReport
              : (adminPro.allCouponsListForReport
                  .map((c) => c['NAME']?.toString().trim() ?? '')
                  .where((name) => name.isNotEmpty)
                  .toSet()
                  .toList()),
          staffTypes: const [
            'Salesman',
            'Sales Executive',
            'Driver',
            'Cashier',
          ],
          staffs: adminPro.phoneOrderStaffList
              .map((e) => e.staffName.trim())
              .where((name) => name.isNotEmpty)
              .toSet()
              .toList()
            ..sort(),
          onGetStaffsByRegionAndType: (region, staffType) async {
            final reg = isBranchManager
                ? (region ?? effectiveRegion ?? 'Region')
                : (region ?? 'Region');
            if (reg.isEmpty || reg == 'Region' || reg == 'All') {
              if (adminPro.phoneOrderStaffList.isEmpty) {
                await adminPro.fetchStaffForPhoneOrderFilter();
              }
              var list = adminPro.phoneOrderStaffList;
              if (staffType != null &&
                  staffType.isNotEmpty &&
                  staffType != 'Staff Type' &&
                  staffType != 'All') {
                list = list
                    .where((s) =>
                        s.staffJobRole.toLowerCase() ==
                        staffType.toLowerCase())
                    .toList();
              }
              return list
                  .map((e) => e.staffName.trim())
                  .where((name) => name.isNotEmpty)
                  .toSet()
                  .toList()
                ..sort();
            }
            return adminPro.getStaffsByRegionAndType(reg, staffType);
          },
        );
      },
    );

    if (result != null) {
      setState(() {
        appliedFilters = result.hasAnyFilter ? result : null;
        currentPage = 1;
      });

      _fetchData(page: 0);
    }
  }

  void _showRowsPerPageMenu(BuildContext context, TapDownDetails details) {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromLTWH(
        details.globalPosition.dx,
        details.globalPosition.dy - 180,
        0,
        0,
      ),
      Offset.zero & overlay.size,
    );

    showMenu<int>(
      context: context,
      position: position,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Colors.white,
      elevation: 4,
      items: [25, 50, 100, 200].map((int value) {
        final isSelected = rowsPerPage == value;
        return PopupMenuItem<int>(
          value: value,
          height: 38,
          child: Row(
            children: [
              Text(
                "$value rows",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? const Color(0xFF304BA5) : Colors.black87,
                ),
              ),
              if (isSelected) ...[
                const Spacer(),
                const Icon(Icons.check, size: 16, color: Color(0xFF304BA5)),
              ],
            ],
          ),
        );
      }).toList(),
    ).then((selected) {
      if (selected != null && selected != rowsPerPage) {
        setState(() {
          rowsPerPage = selected;
          currentPage = 1;
        });
        _fetchData(page: 0);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Consumer<AdminProvider>(
        builder: (context1, adminPro, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 2,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    sidebarProvider.isReportSidebarVisible == false
                        ? Container(
                            height: 20,
                            width: 40,
                            decoration: BoxDecoration(
                              color: whiteF4F5,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: InkWell(
                                onTap: () {
                                  sidebarProvider
                                      .toggleReportSidebarVisibility();
                                },
                                child: Image.asset(
                                  'assets/web/arrow-right-double.png',
                                  scale: 4,
                                ),
                              ),
                            ),
                          )
                        : const SizedBox(),
                    const SizedBox(width: 16),
                    Text_Widget(
                      text: 'Coupon Issue Report',
                      fontSize: 18,
                      fontweight: wt500,
                    ),
                    // if (adminPro.couponIssueScannedMB != null &&
                    //     adminPro.couponIssueScannedMB!.isNotEmpty) ...[
                    //   const SizedBox(width: 12),
                    //   Container(
                    //     padding: const EdgeInsets.symmetric(
                    //         horizontal: 10, vertical: 4),
                    //     decoration: BoxDecoration(
                    //       color: const Color(0xFFE8F6FC),
                    //       borderRadius: BorderRadius.circular(6),
                    //       border: Border.all(color: const Color(0xFFBCE1F5)),
                    //     ),
                    //     child: Text(
                    //       'BigQuery Scan: ${adminPro.couponIssueScannedMB} MB',
                    //       style: GoogleFonts.poppins(
                    //         fontSize: 12,
                    //         fontWeight: FontWeight.w600,
                    //         color: const Color(0xFF0077B6),
                    //       ),
                    //     ),
                    //   ),
                    // ],
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // Search & Filter Box
              Container(
                color: clFFFFFF,
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CustomSearchFieldForReports(
                          controller:
                              adminPro.couponIssueReportSearchQuery,
                          width: 235,
                          onChanged: (value) {},
                          onSubmitted: (value) {
                            setState(() {
                              currentPage = 1;
                            });
                            _fetchData(page: 0);
                          },
                        ),
                        const SizedBox(width: 10),
                        ReportFilterButton(
                          onTap: () =>
                              _openFilterDialog(context, adminPro),
                          hasActiveFilters: isBranchManager
                              ? (appliedFilters != null &&
                                  ((appliedFilters!.region != null &&
                                          appliedFilters!.region !=
                                              (widget.branchRegion ??
                                                  (adminPro.bmRegionNames.isNotEmpty
                                                      ? adminPro.bmRegionNames.first
                                                      : null))) ||
                                      appliedFilters!.dateRange != null ||
                                      appliedFilters!.staffType != null ||
                                      appliedFilters!.staff != null ||
                                      appliedFilters!.product != null))
                              : (appliedFilters != null &&
                                  appliedFilters!.hasAnyFilter),
                        ),
                        const SizedBox(width: 10),
                        ReportSearchButton(
                          onTap: () {
                            setState(() {
                              currentPage = 1;
                            });
                            _fetchData(page: 0);
                          },
                        ),
                        const Spacer(),
                        RefreshButton(
                          onTap: () async {
                            final defaultRegion = isBranchManager
                                ? (widget.branchRegion ??
                                    (adminPro.bmRegionNames.isNotEmpty
                                        ? adminPro.bmRegionNames.first
                                        : null))
                                : null;
                            adminPro.refreshCouponIssueReport();
                            if (defaultRegion != null) {
                              adminPro.selectedRegionForCustomerReport =
                                  defaultRegion;
                              appliedFilters =
                                  ReportFilterModel(region: defaultRegion);
                            } else {
                              appliedFilters = null;
                            }
                            setState(() {
                              currentPage = 1;
                            });
                            await _fetchData(page: 0);
                          },
                        ),
                        const SizedBox(width: 10),
                        ExcelDownloadButton(
                          isLoading:
                              adminPro.isDownloadingCouponIssueExcel,
                          onTap: () async {
                            final region = appliedFilters?.region ??
                                effectiveRegion ??
                                'Region';
                            final staffType =
                                appliedFilters?.staffType ?? 'Staff Type';
                            final staffQuery =
                                appliedFilters?.staff ?? '';
                            final product =
                                appliedFilters?.product ?? 'Coupon Name';

                            DateTime? fromDate;
                            DateTime? toDate;
                            if (appliedFilters?.dateRange != null) {
                              fromDate = DateTime(
                                appliedFilters!.dateRange!.start.year,
                                appliedFilters!.dateRange!.start.month,
                                appliedFilters!.dateRange!.start.day,
                                0,
                                0,
                                0,
                              );
                              toDate = DateTime(
                                appliedFilters!.dateRange!.end.year,
                                appliedFilters!.dateRange!.end.month,
                                appliedFilters!.dateRange!.end.day,
                                23,
                                59,
                                59,
                                999,
                              );
                            }

                            adminPro.selectedRegionForCustomerReport = region;
                            adminPro.setSelectedCouponNameReport(product);
                            adminPro.setSelectedStaffTypeReport(staffType);
                            adminPro.updateSelectedValue(staffQuery);
                            adminPro.fromCustomerReportDate = fromDate;
                            adminPro.toCustomerReportDate = toDate;

                            await adminPro
                                .downloadFilteredCouponIssueReportAsExcelApi();
                          },
                        ),
                      ],
                    ),
                    ReportAppliedFiltersWidget(
                      appliedFilters: appliedFilters,
                    ),
                  ],
                ),
              ),

              // Data Table
              Expanded(
                child: Container(
                  color: clFFFFFF,
                  child: Stack(
                    children: [
                      if (adminPro.filterCouponIssueReportList.isNotEmpty ||
                          !adminPro.isLoadingCouponIssueReport)
                        _buildDataTable(
                          headingsForCustomerConsumption,
                          convertCustomerReportToRowsWithGroup(
                              adminPro.filterCouponIssueReportList),
                          context,
                        ),
                      if (adminPro.isLoadingCouponIssueReport)
                        Container(
                          color: adminPro.filterCouponIssueReportList.isEmpty
                              ? clFFFFFF
                              : clFFFFFF.withOpacity(0.65),
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: blue3F9D,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              Builder(
                builder: (context) {
                  final totalCount = adminPro.couponIssueReportDocCount;
                  final totalPages =
                      totalCount == 0 ? 1 : (totalCount / rowsPerPage).ceil();
                  final currentPg = currentPage.clamp(1, totalPages);

                  return Container(
                    color: clFFFFFF,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: ReportPaginationWidget(
                      currentPage: currentPg,
                      totalPages: totalPages,
                      rowsPerPage: rowsPerPage,
                      onPageChanged: (page) {
                        setState(() {
                          currentPage = page;
                        });
                        _fetchData(page: page - 1);
                      },
                      onRowsPerPageTap: (details) {
                        _showRowsPerPageMenu(context, details);
                      },
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildDataTable(
    List<String> columns,
    List<Map<String, dynamic>> rows,
    BuildContext context,
  ) {
    if (rows.isEmpty) {
      return SizedBox(
        width: double.infinity,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              'No Data Found!',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
      );
    }

    const double horizontalMargin = 8.0;
    const double columnSpacing = 8.0;

    // Compact base widths (total base = 890px)
    final List<double> baseColWidths = [];
    for (var col in columns) {
      if (col == 'SL') {
        baseColWidths.add(40);
      } else if (col == 'Region' || col == 'Added Date') {
        baseColWidths.add(85);
      } else if (col == 'Transfer Staff Type' || col == 'Accepted Staff Type') {
        baseColWidths.add(105);
      } else if (col == 'Transfer Staff Name' || col == 'Accepted Staff Name') {
        baseColWidths.add(115);
      } else if (col == 'Issued Coupon Book') {
        baseColWidths.add(105);
      } else if (col == 'Issued Coupon Count') {
        baseColWidths.add(135);
      } else {
        baseColWidths.add(100);
      }
    }

    final double baseColSum = baseColWidths.fold(0.0, (a, b) => a + b);
    final double spacingTotal =
        (horizontalMargin * 2) + ((columns.length - 1) * columnSpacing);
    final double minTableWidth = baseColSum + spacingTotal;

    return LayoutBuilder(
      builder: (context, constraints) {
        final double availableWidth = constraints.maxWidth;
        final bool shouldExpand = availableWidth > minTableWidth;
        final double tableWidth = shouldExpand ? availableWidth : minTableWidth;

        final double scale = shouldExpand
            ? (availableWidth - spacingTotal) / baseColSum
            : 1.0;

        final List<double> colWidths =
            baseColWidths.map((w) => w * scale).toList();

        return SizedBox(
          width: double.infinity,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: tableWidth,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    height: 46,
                    decoration: const BoxDecoration(
                      color: blueF3FF,
                      border: Border(
                        bottom: BorderSide(color: Colors.white, width: 1.5),
                        top: BorderSide(color: Colors.white, width: 1.5),
                      ),
                    ),
                    child: Row(
                      children: List.generate(columns.length, (index) {
                        double paddingLeft =
                            index == 0 ? horizontalMargin : columnSpacing / 2;
                        double paddingRight = index == columns.length - 1
                            ? horizontalMargin
                            : columnSpacing / 2;

                        return Container(
                          width: colWidths[index] + paddingLeft + paddingRight,
                          padding: EdgeInsets.only(
                              left: paddingLeft, right: paddingRight),
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            border: Border(
                              right: const BorderSide(
                                  color: Colors.white, width: 1.5),
                              left: index == 0
                                  ? const BorderSide(
                                      color: Colors.white, width: 1.5)
                                  : BorderSide.none,
                            ),
                          ),
                          child: Text(
                            columns[index],
                            style: GoogleFonts.poppins(
                              color: black1111,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: rows.length,
                      itemExtent: 52,
                      itemBuilder: (context, index) {
                        final rowData = rows[index]["row"] as List<String>;
                        final groupIndex = rows[index]["groupIndex"] as int;
                        final rowColor =
                            groupIndex.isEven ? clFFFFFF : whiteF7F7;

                        return Container(
                          decoration: BoxDecoration(
                            color: rowColor,
                            border: const Border(
                              bottom:
                                  BorderSide(color: Colors.white, width: 1.5),
                            ),
                          ),
                          child: Row(
                            children: List.generate(rowData.length, (colIndex) {
                              double paddingLeft = colIndex == 0
                                  ? horizontalMargin
                                  : columnSpacing / 2;
                              double paddingRight =
                                  colIndex == columns.length - 1
                                      ? horizontalMargin
                                      : columnSpacing / 2;

                              return Container(
                                width: colWidths[colIndex] +
                                    paddingLeft +
                                    paddingRight,
                                padding: EdgeInsets.only(
                                    left: paddingLeft, right: paddingRight),
                                alignment: Alignment.centerLeft,
                                decoration: BoxDecoration(
                                  border: Border(
                                    right: const BorderSide(
                                        color: Colors.white, width: 1.5),
                                    left: colIndex == 0
                                        ? const BorderSide(
                                            color: Colors.white, width: 1.5)
                                        : BorderSide.none,
                                  ),
                                ),
                                child: Text(
                                  rowData[colIndex].isEmpty
                                      ? ' '
                                      : rowData[colIndex],
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 13,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              );
                            }),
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
      },
    );
  }
}

List<Map<String, dynamic>> convertCustomerReportToRowsWithGroup(
  List<CouponIssueReportModel> reports,
) {
  List<Map<String, dynamic>> finalRows = [];

  for (int reportIndex = 0; reportIndex < reports.length; reportIndex++) {
    var report = reports[reportIndex];
    String formattedDate = report.transferDate != null
        ? DateFormat('dd-MM-yyyy').format(report.transferDate!)
        : '-';

    if (report.coupons.isEmpty) {
      finalRows.add({
        "groupIndex": reportIndex,
        "row": [
          report.serialNumber?.toString() ?? '-',
          formattedDate,
          report.regionName,
          report.transferStaffType,
          report.transferStaffName,
          report.staff,
          report.staffType,
          '-',
          '-',
        ]
      });
    } else {
      String couponNames = report.coupons.map((c) => c.couponName).join(', ');
      String couponCounts = report.coupons.map((c) => c.countDisplay).join(', ');

      finalRows.add({
        "groupIndex": reportIndex,
        "row": [
          report.serialNumber?.toString() ?? '-',
          formattedDate,
          report.regionName,
          report.transferStaffType,
          report.transferStaffName,
          report.staff,
          report.staffType,
          couponNames,
          couponCounts,
        ]
      });
    }
  }

  return finalRows;
}

class PaginationCiWidget extends StatelessWidget {
  final Function(int page)? onPageChanged;
  const PaginationCiWidget({super.key, this.onPageChanged});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.couponIssueReportDocCount,
          pageSize: provider.couponIssueReportPageSize,
          currentPageIndex: provider.couponIssueReportCurrentPageIndex,
          isLoading: provider.isLoadingCouponIssueReport,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            if (onPageChanged != null) {
              onPageChanged!(pageIndex);
            } else {
              provider.fetchCouponIssueReportAtPage(
                pageIndex,
                staffType: provider.selectedStaffTypeReport,
                staffQuery: provider.selectedValueforreport,
                routeQuery: null,
                regionQuery: provider.selectedRegionForCustomerReport,
                queryText: provider.couponIssueReportSearchQuery.text,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
              );
            }
          },
          onPreviousPage: () {
            final prevPage = provider.couponIssueReportCurrentPageIndex - 1;
            if (prevPage >= 0) {
              if (onPageChanged != null) {
                onPageChanged!(prevPage);
              } else {
                provider.fetchCouponIssueReportAtPage(
                  prevPage,
                  staffType: provider.selectedStaffTypeReport,
                  staffQuery: provider.selectedValueforreport,
                  routeQuery: null,
                  regionQuery: provider.selectedRegionForCustomerReport,
                  queryText: provider.couponIssueReportSearchQuery.text,
                  fromDate: provider.fromCustomerReportDate,
                  toDate: provider.toCustomerReportDate,
                );
              }
            }
          },
          onNextPage: (callType) {
            final nextPage = provider.couponIssueReportCurrentPageIndex + 1;
            if (nextPage < provider.couponIssueReportTotalPages) {
              if (onPageChanged != null) {
                onPageChanged!(nextPage);
              } else {
                provider.fetchCouponIssueReportAtPage(
                  nextPage,
                  staffType: provider.selectedStaffTypeReport,
                  staffQuery: provider.selectedValueforreport,
                  routeQuery: null,
                  regionQuery: provider.selectedRegionForCustomerReport,
                  queryText: provider.couponIssueReportSearchQuery.text,
                  fromDate: provider.fromCustomerReportDate,
                  toDate: provider.toCustomerReportDate,
                );
              }
            }
          },
          selectedColor: const Color(0xFF3F9DFF),
          unselectedColor: Colors.white,
          borderColor: const Color(0xFF9B9B9B),
          textColor: const Color(0xFF111111),
          selectedTextColor: Colors.white,
        );
      },
    );
  }
}
