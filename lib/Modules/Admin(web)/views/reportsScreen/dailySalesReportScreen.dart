import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';

import '../../models/daily_sales_report_model.dart';

class DailySalesReportScreen extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const DailySalesReportScreen({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<DailySalesReportScreen> createState() => _DailySalesReportScreenState();
}

class _DailySalesReportScreenState extends State<DailySalesReportScreen> {
  ReportFilterModel? appliedFilters;

  final List<String> headingsForCustomerConsumption = const [
    'Region',
    'Saled Bottles',
    'Canceled Bottles',
    'Phone Orders',
  ];

  static ReportFilterModel _getTodayDefaultFilter() {
    final now = DateTime.now();
    return ReportFilterModel(
      dateRange: DateTimeRange(
        start: DateTime(now.year, now.month, now.day),
        end: DateTime(now.year, now.month, now.day, 23, 59, 59, 999),
      ),
    );
  }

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
          (adminPro.bmRegionNames.isNotEmpty ? adminPro.bmRegionNames.first : null);
    }
    return null;
  }

  List<RegionDeliverySummary> _getFilteredSummaries(
      List<RegionDeliverySummary> summaries) {
    final reg = effectiveRegion;
    if (reg != null && reg.isNotEmpty && reg != 'All' && reg != 'All Regions') {
      return summaries
          .where((s) => s.regionName.toLowerCase() == reg.toLowerCase())
          .toList();
    }
    if (isBranchManager) {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      if (adminPro.bmRegionNames.isNotEmpty) {
        return summaries
            .where((s) => adminPro.bmRegionNames
                .any((bm) => bm.toLowerCase() == s.regionName.toLowerCase()))
            .toList();
      }
    }
    return summaries;
  }

  List<List<String>> convertDailySalesReportToRows(
      List<RegionDeliverySummary> reports) {
    return reports.map((report) {
      return [
        report.regionName,
        report.completedBottles.toString(),
        report.cancelledBottles.toString(),
        report.totalPhoneOrders.toString(),
      ];
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    appliedFilters = _getTodayDefaultFilter();
    if (isBranchManager &&
        widget.branchRegion != null &&
        widget.branchRegion!.isNotEmpty) {
      appliedFilters = appliedFilters?.copyWith(region: widget.branchRegion) ??
          ReportFilterModel(region: widget.branchRegion);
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
                appliedFilters = (appliedFilters ?? _getTodayDefaultFilter())
                    .copyWith(region: defaultReg);
              });
            }
          }
        }
      }
      if (adminPro.regionListForRepost.length <= 1) {
        adminPro.fetchRegionsFromFirestore();
      }
      _fetchData();
    });
  }

  void _fetchData() {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);
    final targetDate =
        appliedFilters?.dateRange?.start ?? adminPro.selectedDailySalesReportDate;
    adminPro.selectDailySalesReportDate = targetDate;
    final bmRegions = isBranchManager
        ? (adminPro.bmRegionNames.isNotEmpty
            ? adminPro.bmRegionNames
            : (widget.branchRegion != null ? [widget.branchRegion!] : null))
        : null;
    adminPro.fetchAllRegionsDeliveriesCount(
      targetDate,
      targetRegionNames: bmRegions,
    );
  }

  Future<void> _openFilterDialog() async {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    if (adminPro.regionListForRepost.length <= 1) {
      await adminPro.fetchRegionsFromFirestore();
    }
    if (!mounted) return;

    final ReportFilterModel? result = await showDialog<ReportFilterModel>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      builder: (context) {
        return ReportFilterDialog(
          initialFilter: isBranchManager
              ? (appliedFilters ??
                  (effectiveRegion != null
                      ? ReportFilterModel(region: effectiveRegion)
                      : null))
              : appliedFilters,
          showDate: true,
          showRegion: true,
          showRoute: false,
          showShiftedRoute: false,
          showShiftedRegion: false,
          showCustomerCategory: false,
          showCustomerType: false,
          showStaffType: false,
          showStaff: false,
          showServiceDay: false,
          showProduct: false,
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
          regions: isBranchManager
              ? adminPro.bmRegionNames
              : adminPro.regionListForRepost,
        );
      },
    );

    if (result != null) {
      setState(() {
        appliedFilters = result;
      });
      _fetchData();
    }
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: SingleChildScrollView(
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: Consumer<AdminProvider>(
            builder: (context1, adminPro, child) {
              final filteredSummaries =
                  _getFilteredSummaries(adminPro.allRegionDeliverySummaries);

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    alignment: Alignment.centerLeft,
                    padding:
                        const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: cl000000.withValues(alpha: 0.12),
                          spreadRadius: 0,
                          blurRadius: 15,
                          offset: const Offset(1, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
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
                                      )),
                                ),
                              )
                            : const SizedBox(),
                        sizedBoxWT16,
                        Text_Widget(
                          text: "Daily Sales Report",
                          fontSize: 18,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                  ),
                  sizedBoxHT10,
                  Container(
                    color: clFFFFFF,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ReportFilterButton(
                              onTap: _openFilterDialog,
                              hasActiveFilters: isBranchManager
                                  ? (appliedFilters != null &&
                                      ((appliedFilters!.region != null &&
                                              appliedFilters!.region !=
                                                  (widget.branchRegion ??
                                                      (adminPro.bmRegionNames.isNotEmpty
                                                          ? adminPro.bmRegionNames.first
                                                          : null))) ||
                                          (appliedFilters!.dateRange != null &&
                                              !DateUtils.isSameDay(
                                                  appliedFilters!.dateRange!.start,
                                                  _getTodayDefaultFilter().dateRange!.start))))
                                  : (appliedFilters != null &&
                                      (appliedFilters!.region != null ||
                                          (appliedFilters!.dateRange != null &&
                                              !DateUtils.isSameDay(
                                                  appliedFilters!.dateRange!.start,
                                                  _getTodayDefaultFilter().dateRange!.start)))),
                            ),
                            Row(
                              children: [
                                RefreshButton(
                                  onTap: () {
                                    final defaultRegion = isBranchManager
                                        ? (widget.branchRegion ??
                                            (adminPro.bmRegionNames.isNotEmpty
                                                ? adminPro.bmRegionNames.first
                                                : null))
                                        : null;
                                    setState(() {
                                      appliedFilters = _getTodayDefaultFilter();
                                      if (defaultRegion != null) {
                                        appliedFilters = appliedFilters?.copyWith(
                                            region: defaultRegion);
                                      }
                                    });
                                    _fetchData();
                                  },
                                ),
                                const SizedBox(width: 10),
                                InkWell(
                                  borderRadius: BorderRadius.circular(30),
                                  onTap: () {
                                    adminPro
                                        .downloadFilteredDailySalesReportAsExcel(
                                      filteredSummaries,
                                      adminPro.selectedDailySalesReportDate,
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12, horizontal: 12),
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(color: blue3F9D),
                                    ),
                                    child: Image.asset(
                                      'assets/icons/excel.png',
                                      scale: 4,
                                      color: blue3F9D,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        ReportAppliedFiltersWidget(
                          appliedFilters: appliedFilters,
                        ),
                        sizedBoxHT16,
                        _buildDataTable(
                          headingsForCustomerConsumption,
                          convertDailySalesReportToRows(filteredSummaries),
                          context,
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {
    if (rows.isEmpty) {
      return Consumer<AdminProvider>(
        builder: (context,v,child) {
          return SizedBox(
            child: v.isLoadingRegionsDeliveries? Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                        child:const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(color: blue0DED,
                        // constraints: BoxConstraints(minHeight: 24,minWidth: 24),
                        ),
                        )),
            ):Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
                'No Data Found!',
                style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w600,fontSize: 14)
            ),
          ),
          );
        }
      );
    }
    var width = MediaQuery.of(context).size.width;
    final columnWidths = <int, TableColumnWidth>{
      0: const FixedColumnWidth(50),
      1:  FixedColumnWidth(width*0.180),
      2:  FixedColumnWidth(width*0.170),
      3:  FixedColumnWidth(width*0.170),
      4:  FixedColumnWidth(width*0.170),
    };

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Table(
        columnWidths: columnWidths,
        border: TableBorder.all(color: Colors.white, width: 1.5),
        children: [
          // Header row
          TableRow(

            decoration: BoxDecoration(color: blueF3FF),
            children: [
               Padding(
                padding:  EdgeInsets.symmetric(vertical: 20, horizontal: 8),
                child: Text('SL', style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w600,fontSize: 14)),
              ),
              ...columns.map((col) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
                child: Text(col,  style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w600,fontSize: 14)),
              )),
            ],
          ),
          // Data rows
          ...List.generate(rows.length, (rowIndex) {
            return TableRow(
              decoration: BoxDecoration(
                  color: rowIndex.isEven ? Colors.white : whiteF5F5),
              children: [
                Padding(
                  padding:  EdgeInsets.symmetric(vertical: 20, horizontal: 8), // <-- increase vertical padding
                  child: Text('${rowIndex + 1}', style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w600,fontSize: 14)),
                ),
                ...List.generate(rows[rowIndex].length, (colIndex) {
                  return Padding(
                    padding:  EdgeInsets.symmetric(vertical: 20, horizontal: 8), // <-- increase vertical padding
                    child: Text(rows[rowIndex][colIndex] ,style: GoogleFonts.inter(color: black1111, fontWeight: FontWeight.w400,fontSize: 16)),
                  );
                }),
              ],
            );
          }),
        ],
      ),
    );
  }







}
