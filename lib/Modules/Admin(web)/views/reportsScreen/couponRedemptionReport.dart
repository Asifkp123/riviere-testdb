import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Modules/Admin(web)/models/coupon_redemption_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CouponRedemptionReport extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const CouponRedemptionReport({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<CouponRedemptionReport> createState() => _CouponRedemptionReportState();
}

class _CouponRedemptionReportState extends State<CouponRedemptionReport> {
  ReportFilterModel? appliedFilters;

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

  Future<void> _fetchData({int page = 0}) async {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);
    final repPro = Provider.of<ReportsProvider>(context, listen: false);

    final reg = effectiveRegion;
    adminPro.selectedRegionForCustomerReport =
        (reg != null && reg.isNotEmpty) ? reg : 'Region';

    final route = appliedFilters?.route;
    adminPro.setSelectedRouteForCustomerReport(
        (route != null && route.isNotEmpty) ? route : 'Route');

    final custType = appliedFilters?.customerType;
    adminPro.setSelecteedCustomerTypeForCustomerReport(
        (custType != null && custType.isNotEmpty)
            ? custType
            : 'Customer Type');

    final staffT = appliedFilters?.staffType;
    adminPro.setSelectedStaffTypeReport(
        (staffT != null && staffT.isNotEmpty) ? staffT : 'Staff Type');

    final staffVal = appliedFilters?.staff;
    adminPro.updateSelectedValue(
        (staffVal != null && staffVal.isNotEmpty) ? staffVal : '');

    if (appliedFilters?.dateRange != null) {
      adminPro.fromEnquiryReportDate = appliedFilters!.dateRange!.start;
      adminPro.toEnquiryReportDate = appliedFilters!.dateRange!.end;
    } else {
      adminPro.fromEnquiryReportDate = null;
      adminPro.toEnquiryReportDate = null;
    }

    final query = repPro.couponRedemptionReportSearchQuery.text.trim();

    if (page == 0) {
      await repPro.fetchInitialCouponRedemptionReport(
        routeQuery: adminPro.selectedRouteNoForReport,
        customerCategory: adminPro.selectedCustomerTypeForReport,
        regionQuery: adminPro.selectedRegionForCustomerReport,
        queryText: query,
        fromDate: adminPro.fromEnquiryReportDate,
        toDate: adminPro.toEnquiryReportDate,
        staffType: adminPro.selectedStaffTypeReport,
        customerName: adminPro.selectedValueforreport,
      );
    } else {
      await repPro.fetchCouponRedemptionReportAtPage(
        page,
        routeQuery: adminPro.selectedRouteNoForReport,
        customerCategory: adminPro.selectedCustomerTypeForReport,
        regionQuery: adminPro.selectedRegionForCustomerReport,
        queryText: query,
        fromDate: adminPro.fromEnquiryReportDate,
        toDate: adminPro.toEnquiryReportDate,
        staffType: adminPro.selectedStaffTypeReport,
        customerName: adminPro.selectedValueforreport,
      );
    }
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
      await _fetchData(page: 0);
    });
  }

  final List<String> headingsForCustomerConsumption = const [
    'Sl',
    'Added Date',
    'Region',
    'Route',
    'Customer Type',
    'Customer Name',
    'Customer ID',
    'Customer Phone',
    'Coupon Name',
    'Redeemed Leaf Count',
    'Redeemed Leaf Number',
  ];

  void _openFilterDialog(
    BuildContext context,
    AdminProvider adminPro,
    ReportsProvider repPro,
  ) async {
    if (!isBranchManager && adminPro.regionListForRepost.length <= 1) {
      await adminPro.fetchRegionsFromFirestore();
    }

    final initialReg = appliedFilters?.region ?? effectiveRegion;

    final result = await showDialog<ReportFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return ReportFilterDialog(
          initialFilter: isBranchManager
              ? (appliedFilters ??
                  (effectiveRegion != null
                      ? ReportFilterModel(region: effectiveRegion)
                      : null))
              : appliedFilters,
          // Enabled filters for Coupon Redemption Report
          showDate: true,
          showRegion: true,
          showRoute: true,
          showCustomerType: true,
          showStaffType: true,
          showStaff: true,
          staffHeading: 'Customer Name',
          staffHintText: 'Select Customer',
          // Disabled unused filters
          showLocation: false,
          showProduct: false,
          showServiceDay: false,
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
          onLoadRoutesByRegion: (region) {
            return adminPro.fetchRoutesByRegionFromFirestore(
              region ?? initialReg,
            );
          },
          customerTypes: const [
            'Residence Customer',
            'Residence',
            'Corporate customer',
            'Watchman',
            'Shop',
          ],
          staffTypes: const [
            'SALES MAN',
            'SALES EXECUTIVE',
            'DRIVER',
          ],
          onGetStaffsByRegionRouteAndType: (region, route, type) {
            return repPro.getCouponRedemptionCustomerNames(
              region: region ?? initialReg,
              route: route,
              staffType: type,
            );
          },
          onGetStaffsByRegionAndType: (region, type) {
            return repPro.getCouponRedemptionCustomerNames(
              region: region ?? initialReg,
              staffType: type,
            );
          },
          staffs: (repPro.couponRedemptionReportList
                  .map((e) => e.customerName)
                  .where((name) => name.isNotEmpty)
                  .toSet()
                  .toList())
              ..sort(),
        );
      },
    );

    if (result != null) {
      setState(() {
        appliedFilters = result.hasAnyFilter ? result : null;
      });
      await _fetchData(page: 0);
    }
  }

  Widget _buildDataTable(
    List<String> columns,
    List<CouponRedemptionReportModel> rows,
    BuildContext context,
  ) {
    final adminPro = Provider.of<ReportsProvider>(context);

    const tableTextStyle = TextStyle(
      color: Color(0xFF545454),
      fontSize: 14,
      fontWeight: FontWeight.w600,
    );
    if (adminPro.isLoadingCouponRedemptionReport) {
      return const Padding(
        padding: EdgeInsets.all(32),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
        ),
      );
    }

    if (adminPro.filterCouponRedemptionReportList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
      );
    }

    final List<double> colWidths = [];
    for (var col in columns) {
      if (col == 'Sl')
        colWidths.add(60);
      else if (col == 'Customer Name')
        colWidths.add(200);
      else if (col == 'Redeemed Leaf Number')
        colWidths.add(180);
      else if (col == 'Customer Type' ||
          col == 'Customer Phone' ||
          col == 'Coupon Name' ||
          col == 'Redeemed Leaf Count' ||
          col == 'Redeemed Coupons')
        colWidths.add(160);
      else
        colWidths.add(140);
    }

    double totalWidth =
        colWidths.fold(0.0, (a, b) => a + b) + (columns.length * 20);

    return Container(
      width: double.infinity,
      color: Colors.white,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: totalWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: blueF3FF,
                  border: Border(
                    top: BorderSide(color: Colors.white, width: 1.5),
                    bottom: BorderSide(color: Colors.white, width: 1.5),
                  ),
                ),
                child: Row(
                  children: List.generate(columns.length, (index) {
                    return Container(
                      width: colWidths[index] + 20,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 16),
                      decoration: BoxDecoration(
                        border: Border(
                          right:
                              const BorderSide(color: Colors.white, width: 1.5),
                          left: index == 0
                              ? const BorderSide(
                                  color: Colors.white, width: 1.5)
                              : BorderSide.none,
                        ),
                      ),
                      alignment: Alignment.centerLeft,
                      child: Text(columns[index],
                          style: GoogleFonts.poppins(
                              color: black1111,
                              fontWeight: FontWeight.w600,
                              fontSize: 14)),
                    );
                  }),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: rows.length,
                  itemBuilder: (context, index) {
                    final model = rows[index];
                    final rowColor = index.isEven ? clFFFFFF : whiteF5F5;

                    return IntrinsicHeight(
                      child: Container(
                        decoration: BoxDecoration(
                          color: rowColor,
                          border: const Border(
                            bottom: BorderSide(color: Colors.white, width: 1.5),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildCellContainer(
                                colWidths[0] + 20,
                                0,
                                SelectableText(model.serialNumber.toString(),
                                    style: tableTextStyle)),
                            _buildCellContainer(
                                colWidths[1] + 20,
                                1,
                                SelectableText(
                                    model.saleDate != null
                                        ? DateFormat('dd-MM-yyyy')
                                            .format(model.saleDate!)
                                        : '-',
                                    style: tableTextStyle)),
                            _buildCellContainer(
                                colWidths[2] + 20,
                                2,
                                SelectableText(model.region,
                                    style: tableTextStyle)),
                            _buildCellContainer(
                                colWidths[3] + 20,
                                3,
                                SelectableText(model.route,
                                    style: tableTextStyle)),
                            _buildCellContainer(
                                colWidths[4] + 20,
                                4,
                                SelectableText(model.customerCategory,
                                    style: tableTextStyle)),
                            _buildCellContainer(
                                colWidths[5] + 20,
                                5,
                                SelectableText(model.customerName,
                                    style: tableTextStyle)),
                            _buildCellContainer(
                                colWidths[6] + 20,
                                6,
                                SelectableText(model.customerId,
                                    style: tableTextStyle)),
                            _buildCellContainer(
                                colWidths[7] + 20,
                                7,
                                SelectableText(model.customerPhone,
                                    style: tableTextStyle)),
                            _buildCellContainer(
                                colWidths[8] + 20,
                                8,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: model.coupons.map((c) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4),
                                      child: SelectableText(
                                        c.couponName,
                                        style: tableTextStyle,
                                      ),
                                    );
                                  }).toList(),
                                )),
                            _buildCellContainer(
                                colWidths[9] + 20,
                                9,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: model.coupons.map((c) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4),
                                      child: SelectableText(
                                        c.redeemedCount.toString(),
                                        style: tableTextStyle,
                                      ),
                                    );
                                  }).toList(),
                                )),
                            _buildCellContainer(
                                colWidths[10] + 20,
                                10,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: model.coupons.map((c) {
                                    final cLeaf = c.redeemedLeafNumber.trim();
                                    final mLeaf = model.redeemedLeafNumber.trim();
                                    final leafDisplay = (cLeaf.isNotEmpty && cLeaf != '-')
                                        ? cLeaf
                                        : ((mLeaf.isNotEmpty && mLeaf != '-')
                                            ? mLeaf
                                            : '-');
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4),
                                      child: SelectableText(
                                        leafDisplay,
                                        style: tableTextStyle,
                                      ),
                                    );
                                  }).toList(),
                                )),
                          ],
                        ),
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

  Widget _buildCellContainer(double width, int index, Widget child) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          right: const BorderSide(color: Colors.white, width: 1.5),
          left: index == 0
              ? const BorderSide(color: Colors.white, width: 1.5)
              : BorderSide.none,
        ),
      ),
      alignment: Alignment.centerLeft,
      child: child,
    );
  }

  String getCouponShortName(String name) {
    if (name.isEmpty) return "";

    String trimmed = name.trim();

    if (RegExp(r'^[0-9]').hasMatch(trimmed)) {
      // starts with number → take last letter
      return trimmed[trimmed.length - 1].toUpperCase();
    } else {
      // starts with alphabet → take first letter
      return trimmed[0].toUpperCase();
    }
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Consumer2<ReportsProvider, AdminProvider>(
        builder: (context, repPro, adminPro, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                decoration: BoxDecoration(
                  color: whiteFFFF,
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
                      text: "Coupon Redemption Reports",
                      fontSize: 18,
                      fontweight: wt500,
                    ),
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
                              repPro.couponRedemptionReportSearchQuery,
                          width: 235,
                          onChanged: (value) {},
                          onSubmitted: (value) => _fetchData(page: 0),
                        ),
                        const SizedBox(width: 10),
                        ReportFilterButton(
                          onTap: () =>
                              _openFilterDialog(context, adminPro, repPro),
                          hasActiveFilters: isBranchManager
                              ? (appliedFilters != null &&
                                  ((appliedFilters!.region != null &&
                                          appliedFilters!.region !=
                                              (widget.branchRegion ??
                                                  (adminPro.bmRegionNames.isNotEmpty
                                                      ? adminPro.bmRegionNames.first
                                                      : null))) ||
                                      appliedFilters!.dateRange != null ||
                                      appliedFilters!.route != null ||
                                      appliedFilters!.customerType != null ||
                                      appliedFilters!.staffType != null ||
                                      appliedFilters!.staff != null))
                              : (appliedFilters != null &&
                                  appliedFilters!.hasAnyFilter),
                        ),
                        const SizedBox(width: 10),
                        ReportSearchButton(
                          onTap: () => _fetchData(page: 0),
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
                            adminPro.refreshCouponRedemptionReport(repPro);
                            repPro.resetCouponRedemptionReportPaginationCursors();
                            if (defaultRegion != null) {
                              appliedFilters =
                                  ReportFilterModel(region: defaultRegion);
                            } else {
                              appliedFilters = null;
                            }
                            setState(() {});
                            await _fetchData(page: 0);
                          },
                        ),
                        const SizedBox(width: 10),
                        ExcelDownloadButton(
                          isLoading:
                              repPro.isDownloadingCouponRedemptionExcel,
                          onTap: () async {
                            final reg = effectiveRegion;
                            adminPro.selectedRegionForCustomerReport =
                                (reg != null && reg.isNotEmpty) ? reg : 'Region';
                            final route = appliedFilters?.route;
                            adminPro.setSelectedRouteForCustomerReport(
                                (route != null && route.isNotEmpty) ? route : 'Route');
                            final custType = appliedFilters?.customerType;
                            adminPro.setSelecteedCustomerTypeForCustomerReport(
                                (custType != null && custType.isNotEmpty)
                                    ? custType
                                    : 'Customer Type');
                            final staffT = appliedFilters?.staffType;
                            adminPro.setSelectedStaffTypeReport(
                                (staffT != null && staffT.isNotEmpty) ? staffT : 'Staff Type');
                            final staffVal = appliedFilters?.staff;
                            adminPro.updateSelectedValue(
                                (staffVal != null && staffVal.isNotEmpty) ? staffVal : '');
                            if (appliedFilters?.dateRange != null) {
                              adminPro.fromEnquiryReportDate = appliedFilters!.dateRange!.start;
                              adminPro.toEnquiryReportDate = appliedFilters!.dateRange!.end;
                            } else {
                              adminPro.fromEnquiryReportDate = null;
                              adminPro.toEnquiryReportDate = null;
                            }
                            await repPro.downloadCouponRedemptionReportAsExcelApi(adminPro);
                          },
                        ),
                      ],
                    ),
                    ReportAppliedFiltersWidget(
                      appliedFilters: appliedFilters,
                      staffLabel: 'Customer Name',
                    ),
                  ],
                ),
              ),

              // Data Table
              Expanded(
                child: Container(
                  color: clFFFFFF,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _buildDataTable(
                    headingsForCustomerConsumption,
                    repPro.filterCouponRedemptionReportList,
                    context,
                  ),
                ),
              ),

              Consumer<ReportsProvider>(builder: (context, va, child) {
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: va.isLoadingCouponRedemptionReport
                      ? const SizedBox(
                          width: 28,
                          height: 24,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: blue0DED,
                            ),
                          ),
                        )
                      : PaginationCrWidget(
                          onPageChanged: (page) => _fetchData(page: page),
                        ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}

class PaginationCrWidget extends StatelessWidget {
  final Function(int page) onPageChanged;
  const PaginationCrWidget({Key? key, required this.onPageChanged}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer2<AdminProvider, ReportsProvider>(
      builder: (context, provider, rp, child) {
        return FirestorePaginationWidget(
          totalDocCount: rp.couponRedemptionReportDocCount,
          pageSize: rp.couponRedemptionReportPageSize,
          currentPageIndex: rp.couponRedemptionReportCurrentPageIndex,
          isLoading: rp.isLoadingCouponRedemptionReport,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            onPageChanged(pageIndex);
          },
          onPreviousPage: () {
            onPageChanged(rp.couponRedemptionReportCurrentPageIndex - 1);
          },
          onNextPage: (callType) {
            onPageChanged(rp.couponRedemptionReportCurrentPageIndex + 1);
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
