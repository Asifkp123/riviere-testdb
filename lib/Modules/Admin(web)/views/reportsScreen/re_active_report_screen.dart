import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';

class ReActiveReportScreen extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const ReActiveReportScreen({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<ReActiveReportScreen> createState() => _ReActiveReportScreenState();
}

class _ReActiveReportScreenState extends State<ReActiveReportScreen> {
  final TextEditingController searchController = TextEditingController();

  ReportFilterModel? appliedFilters;
  int currentPage = 1;
  int rowsPerPage = 50;

  static ReportFilterModel _getTodayDefaultFilter() {
    final now = DateTime.now();
    return ReportFilterModel(
      reactiveDateRange: DateTimeRange(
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

    DateTime? inStart = appliedFilters?.inactiveDateRange?.start;
    DateTime? inEnd = appliedFilters?.inactiveDateRange?.end;
    DateTime? reStart = appliedFilters?.reactiveDateRange?.start;
    DateTime? reEnd = appliedFilters?.reactiveDateRange?.end;

    final reg = effectiveRegion;
    final rNo = appliedFilters?.route;

    reportsPro.fetchReActiveReportBigQuery(
      inactiveStartDate: inStart,
      inactiveEndDate: inEnd,
      reactiveStartDate: reStart,
      reactiveEndDate: reEnd,
      region: (reg != null && reg != 'Region' && reg != 'All') ? reg : null,
      route: (rNo != null && rNo != 'Route' && rNo != 'All') ? rNo : null,
      queryText: searchController.text.trim(),
      page: page,
      pageSize: rowsPerPage,
      context: context,
    );
  }

  void _exportExcel() {
    final reportsPro = Provider.of<ReportsProvider>(context, listen: false);

    DateTime? inStart = appliedFilters?.inactiveDateRange?.start;
    DateTime? inEnd = appliedFilters?.inactiveDateRange?.end;
    DateTime? reStart = appliedFilters?.reactiveDateRange?.start;
    DateTime? reEnd = appliedFilters?.reactiveDateRange?.end;

    final reg = effectiveRegion;
    final rNo = appliedFilters?.route;

    reportsPro.exportReActiveReportExcel(
      inactiveStartDate: inStart,
      inactiveEndDate: inEnd,
      reactiveStartDate: reStart,
      reactiveEndDate: reEnd,
      region: (reg != null && reg != 'Region' && reg != 'All') ? reg : null,
      route: (rNo != null && rNo != 'Route' && rNo != 'All') ? rNo : null,
      queryText: searchController.text.trim(),
      context: context,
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
          showDate: false,
          showReactiveDate: true,
          showInactiveDate: true,
          showRegion: true,
          showRoute: true,
          // Disabled unused filters
          showStaffType: false,
          showStaff: false,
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

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    final reportsPro = Provider.of<ReportsProvider>(context);
    final adminPro = Provider.of<AdminProvider>(context);

    final totalPages = reportsPro.reActiveReportTotalPages > 0
        ? reportsPro.reActiveReportTotalPages
        : 1;
    final currentPg = (reportsPro.reActiveReportCurrentPageIndex + 1)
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
                    title: "Re-Active Report",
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
                                hintText: 'Search Name, Phone, Code/ID...',
                                onSubmitted: (value) {
                                  setState(() {
                                    currentPage = 1;
                                  });
                                  _fetchData(page: 0);
                                },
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
                                            appliedFilters!.inactiveDateRange !=
                                                null ||
                                            appliedFilters!.reactiveDateRange !=
                                                null))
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
                                        .isDownloadingReActiveExcel,
                                    onTap: _exportExcel,
                                  );
                                },
                              ),
                            ],
                          ),

                          // APPLIED FILTER PILLS (STANDARD WIDGET)
                          ReportAppliedFiltersWidget(
                            appliedFilters: appliedFilters,
                          ),

                          const SizedBox(height: 12),

                          // DATA TABLE
                          Expanded(
                            child: _buildReActiveDataTable(
                              reportsPro.reActiveReportList,
                              reportsPro.isLoadingReActiveReport,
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

  Widget _buildReActiveDataTable(
    List<ReActiveReportModel> rows,
    bool loading,
  ) {
    if (loading) {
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
      'Region',
      'Route',
      'Customer Code / ID',
      'Customer Name',
      'Customer Phone',
      'Location',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
      'Inactive Date',
      'Re-Active Date',
    ];

    final List<double> colWidths = [
      60, // SL
      120, // Region
      90, // Route
      150, // Customer Code / ID
      180, // Customer Name
      130, // Customer Phone
      140, // Location
      170, // Building Name
      120, // Building Number
      90, // Floor
      100, // Room Number
      130, // Inactive Date
      130, // Re-Active Date
    ];

    final double totalWidth =
        colWidths.fold(0.0, (a, b) => a + b) + (columns.length * 20);

    const tableTextStyle = TextStyle(
      color: Color(0xFF545454),
      fontSize: 13,
      fontWeight: FontWeight.w500,
    );

    final df = DateFormat('dd/MM/yyyy');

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
                          right: const BorderSide(
                              color: Colors.white, width: 1.5),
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
                    final item = rows[index];
                    final rowColor =
                        index.isEven ? Colors.white : const Color(0xFFF9F9F9);

                    final inactiveStr = item.inActiveDate != null
                        ? df.format(item.inActiveDate!)
                        : '-';
                    final reactiveStr = item.reActiveDate != null
                        ? df.format(item.reActiveDate!)
                        : '-';

                    final slNumber = item.sl?.toString() ??
                        '${((currentPage - 1) * rowsPerPage) + index + 1}';

                    final List<String> cellValues = [
                      slNumber,
                      item.region.isNotEmpty ? item.region : '-',
                      item.route.isNotEmpty ? item.route : '-',
                      item.customerCodeOrId,
                      item.customerName.isNotEmpty ? item.customerName : '-',
                      item.customerPhone.isNotEmpty ? item.customerPhone : '-',
                      item.location.isNotEmpty ? item.location : '-',
                      item.buildingName.isNotEmpty ? item.buildingName : '-',
                      item.buildingNumber.isNotEmpty ? item.buildingNumber : '-',
                      item.floor.isNotEmpty ? item.floor : '-',
                      item.roomNumber.isNotEmpty ? item.roomNumber : '-',
                      inactiveStr,
                      reactiveStr,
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
