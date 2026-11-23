import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Modules/Admin(web)/models/performance_report_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';

class PerformanceReportScreen extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const PerformanceReportScreen({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<PerformanceReportScreen> createState() =>
      _PerformanceReportScreenState();
}

class _PerformanceReportScreenState extends State<PerformanceReportScreen> {
  final TextEditingController searchController = TextEditingController();

  ReportFilterModel? appliedFilters;

  int currentPage = 1;
  int rowsPerPage = 50;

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
          (adminPro.bmRegionNames.isNotEmpty
              ? adminPro.bmRegionNames.first
              : null);
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    appliedFilters = _getTodayDefaultFilter();
    if (isBranchManager &&
        widget.branchRegion != null &&
        widget.branchRegion!.isNotEmpty) {
      appliedFilters =
          _getTodayDefaultFilter().copyWith(region: widget.branchRegion);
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
                appliedFilters =
                    (appliedFilters ?? _getTodayDefaultFilter())
                        .copyWith(region: defaultReg);
              });
            }
          }
        }
      }
      if (adminPro.regionListForRepost.length <= 1) {
        adminPro.fetchRegionsFromFirestore();
      }
      _fetchData(page: 0);
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _fetchData({int page = 0}) {
    final reportsPro = Provider.of<ReportsProvider>(context, listen: false);

    DateTime? fromDate = appliedFilters?.dateRange?.start;
    DateTime? toDate = appliedFilters?.dateRange?.end;

    reportsPro.searchPerformanceReport(
      page: page,
      hitsPerPage: rowsPerPage,
      queryText: searchController.text.trim(),
      regionQuery: effectiveRegion,
      routeNumber: appliedFilters?.route,
      staff: appliedFilters?.staff,
      staffType: appliedFilters?.staffType,
      fromDate: fromDate,
      toDate: toDate,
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
                      ? _getTodayDefaultFilter().copyWith(region: effectiveRegion)
                      : _getTodayDefaultFilter()))
              : appliedFilters,
          showDate: true,
          showRegion: true,
          showRoute: true,
          showStaffType: true,
          showStaff: true,
          // Disabled unused filters
          showCustomerType: false,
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
          // Dynamic data options
          regions: isBranchManager
              ? adminPro.bmRegionNames
              : adminPro.regionListForRepost,
          // List route only when region is applied
          routes: (effectiveRegion != null &&
                  effectiveRegion!.trim().isNotEmpty &&
                  effectiveRegion != 'Region' &&
                  effectiveRegion != 'All')
              ? adminPro.getRoutesByRegion(context, effectiveRegion!.trim())
              : [],
          onGetRoutesByRegion: (region) {
            final reg = isBranchManager
                ? (region ?? effectiveRegion ?? 'Region')
                : (region ?? 'Region');
            if (reg.isEmpty || reg == 'Region' || reg == 'All') {
              return [];
            }
            return adminPro.getRoutesByRegion(context, reg.trim());
          },
          staffTypes: const [
            'Salesman',
            'Sales Executive',
            'Driver',
            'Customer Care',
          ],
          onGetStaffsByRegionRouteAndType: (region, route, staffType) {
            final reg = isBranchManager
                ? (region ?? effectiveRegion ?? 'Region')
                : (region ?? 'Region');
            return adminPro.getStaffsByRegionAndType(
              reg,
              staffType,
              route: route,
            );
          },
          onGetStaffsByRegionAndType: (region, staffType) {
            final reg = isBranchManager
                ? (region ?? effectiveRegion ?? 'Region')
                : (region ?? 'Region');
            return adminPro.getStaffsByRegionAndType(
              reg,
              staffType,
            );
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
          details.globalPosition.dx, details.globalPosition.dy - 160, 0, 0),
      Offset.zero & overlay.size,
    );

    showMenu<int>(
      context: context,
      position: position,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Colors.white,
      elevation: 4,
      items: [20, 50, 100, 200].map((int value) {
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
    ).then((int? newValue) {
      if (newValue != null && newValue != rowsPerPage) {
        setState(() {
          rowsPerPage = newValue;
          currentPage = 1;
        });
        _fetchData(page: 0);
      }
    });
  }

  void _exportExcel() {
    final reportsPro = Provider.of<ReportsProvider>(context, listen: false);

    DateTime? fromDate = appliedFilters?.dateRange?.start;
    DateTime? toDate = appliedFilters?.dateRange?.end;

    reportsPro.exportAllPerformanceReportExcelApi(
      queryText: searchController.text.trim(),
      regionQuery: effectiveRegion,
      routeNumber: appliedFilters?.route,
      staff: appliedFilters?.staff,
      staffType: appliedFilters?.staffType,
      fromDate: fromDate,
      toDate: toDate,
    );
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    final reportsPro = Provider.of<ReportsProvider>(context);
    final adminPro = Provider.of<AdminProvider>(context);

    final totalPages = reportsPro.performanceReportTotalPages > 0
        ? reportsPro.performanceReportTotalPages
        : 1;
    final currentPg = (reportsPro.performanceReportCurrentPageIndex + 1)
        .clamp(1, totalPages);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Row(
        children: [
          Expanded(
            child: Container(
              color: Colors.white,
              child: Column(
                children: [
                  // HEADER
                  ReportHeaderWidget(
                    title: 'Performance Report',
                    isSidebarVisible: sidebarProvider.isReportSidebarVisible,
                    onToggleSidebar: () {
                      sidebarProvider.toggleReportSidebarVisibility();
                    },
                  ),

                  // MAIN REPORT CONTENT
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 18, 12, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // SEARCH + FILTER + ACTION BUTTONS
                          Row(
                            children: [
                              CustomSearchFieldForReports(
                                controller: searchController,
                                width: 235,
                                hintText: 'Search Staff Name / Number...',
                                onChanged: (value) {
                                  if (value.isEmpty) {
                                    setState(() {
                                      currentPage = 1;
                                    });
                                    _fetchData(page: 0);
                                  }
                                },
                              ),
                              const SizedBox(width: 10),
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
                                            appliedFilters!.route != null ||
                                            appliedFilters!.staff != null ||
                                            appliedFilters!.staffType != null ||
                                            appliedFilters!.dateRange != null))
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
                              // REFRESH BUTTON
                              RefreshButton(
                                onTap: () {
                                  final defaultRegion = isBranchManager
                                      ? (widget.branchRegion ??
                                          (adminPro.bmRegionNames.isNotEmpty
                                              ? adminPro.bmRegionNames.first
                                              : null))
                                      : null;
                                  setState(() {
                                    appliedFilters = defaultRegion != null
                                        ? _getTodayDefaultFilter()
                                            .copyWith(region: defaultRegion)
                                        : _getTodayDefaultFilter();
                                    searchController.clear();
                                    currentPage = 1;
                                  });
                                  _fetchData(page: 0);
                                },
                              ),
                              const SizedBox(width: 10),
                              // EXCEL BUTTON
                              Consumer<ReportsProvider>(
                                builder: (context, reportsProvider, _) {
                                  return ExcelDownloadButton(
                                    isLoading: reportsProvider
                                        .isDownloadingPerformanceExcel,
                                    onTap: _exportExcel,
                                  );
                                },
                              ),
                            ],
                          ),

                          // APPLIED FILTER PILLS
                          ReportAppliedFiltersWidget(
                            appliedFilters: appliedFilters,
                          ),

                          const SizedBox(height: 12),

                          // DATA TABLE
                          Expanded(
                            child: _buildPerformanceDataTable(
                              reportsPro.filteredPerformanceReportList,
                              reportsPro.isLoadingPerformanceReport,
                            ),
                          ),

                          const SizedBox(height: 10),

                          // PAGINATION
                          _buildPaginationRow(currentPg, totalPages),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaginationRow(int currentPg, int totalPages) {
    return ReportPaginationWidget(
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
    );
  }

  Widget _buildPerformanceDataTable(
    List<PerformanceReportModel> rows,
    bool isLoading,
  ) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
      );
    }

    if (rows.isEmpty) {
      return Center(                                                                                
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox_outlined, size: 48, color: Colors.grey.shade400),
            const SizedBox(height: 12),
            Text(
              'No data available',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),
          ],
        ),
      );
    }

    final columns = [
      'SL',
      'Date',
      'Region',
      'Route',
      'Staff Type',
      'Staff Name',
      'Added by Staff or Reference',
      'Total New Customer Count',
      'Coupon Customer Count',
    ];

    final List<double> colWidths = [
      60, // SL
      120, // Date
      130, // Region
      110, // Route
      140, // Staff Type
      170, // Staff Name
      210, // Added by Staff or Reference
      190, // Total New Customer Count
      180, // Coupon Customer Count
    ];

    final double totalWidth =
        colWidths.fold(0.0, (a, b) => a + b) + (columns.length * 20);

    const tableTextStyle = TextStyle(
      color: Color(0xFF545454),
      fontSize: 13,
      fontWeight: FontWeight.w500,
    );

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: SingleChildScrollView( 
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: totalWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TABLE HEADER
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFFE8F6FC),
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
                          horizontal: 12, vertical: 12),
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
                      child: Text(
                        columns[index],
                        style: const TextStyle(
                          color: Color(0xFF111111),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }),
                ),
              ),

              // TABLE ROWS
              Expanded(
                child: ListView.builder(
                  itemCount: rows.length,
                  itemBuilder: (context, index) {
                    final model = rows[index];
                    final rowColor =
                        index.isEven ? Colors.white : const Color(0xFFF9F9F9);

                    final dateStr = model.date != null
                        ? DateFormat('dd/MM/yyyy').format(model.date!)
                        : '-';

                    final slNumber = model.serialNumber?.toString() ??
                        '${((currentPage - 1) * rowsPerPage) + index + 1}';

                    final List<String> cellValues = [
                      slNumber,
                      dateStr,
                      model.region.isNotEmpty ? model.region : '-',
                      model.route.isNotEmpty ? model.route : '-',
                      model.staffType.isNotEmpty ? model.staffType : '-',
                      model.staffName.isNotEmpty ? model.staffName : '-',
                      model.addedByStaffOrReference.isNotEmpty
                          ? model.addedByStaffOrReference
                          : '-',
                      NumberFormat('#,###').format(model.totalNewCustomerCount),
                      NumberFormat('#,###').format(model.couponCustomerCount),
                    ];

                    return IntrinsicHeight(
                      child: Container(
                        decoration: BoxDecoration(
                          color: rowColor,
                          border: Border(
                            bottom: BorderSide(
                                color: Colors.grey.shade200, width: 1),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: List.generate(cellValues.length, (colIndex) {
                            return _buildCell(
                              colWidths[colIndex],
                              colIndex,
                              Text(
                                cellValues[colIndex],
                                style: tableTextStyle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            );
                          }),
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

  Widget _buildCell(double width, int index, Widget child) {
    return Container(
      width: width + 20,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
}
