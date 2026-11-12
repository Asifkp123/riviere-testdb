import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/models/shifted_customers_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';

class ShiftedCustomersReportScreen extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const ShiftedCustomersReportScreen({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<ShiftedCustomersReportScreen> createState() =>
      _ShiftedCustomersReportScreenState();
}

class _ShiftedCustomersReportScreenState
    extends State<ShiftedCustomersReportScreen> {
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
          (adminPro.bmRegionNames.isNotEmpty ? adminPro.bmRegionNames.first : null);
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
      _fetchData(page: 0);
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _fetchData({int page = 0}) {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    DateTime? fromDate = appliedFilters?.dateRange?.start;
    DateTime? toDate = appliedFilters?.dateRange?.end;

    adminPro.fetchShiftedCustomersFromBigQuery(
      page: page,
      pageSize: rowsPerPage,
      queryText: searchController.text.trim(),
      regionQuery: effectiveRegion,
      shiftedRegionQuery: appliedFilters?.shiftedRegion,
      routeNumber: appliedFilters?.route,
      shiftedRouteNumber: appliedFilters?.shiftedRoute,
      customerTypeQuery: appliedFilters?.customerType,
      staffType: appliedFilters?.staffType,
      staffName: appliedFilters?.staff,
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
                      ? ReportFilterModel(region: effectiveRegion)
                      : null))
              : appliedFilters,
          showDate: true,
          showRegion: true,
          showShiftedRegion: true,
          showRoute: true,
          showShiftedRoute: true,
          showCustomerType: true,
          showStaffType: true,
          showStaff: true,
          // Disabled unused filters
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
          shiftedRegions: adminPro.regionListForRepost,
          routes: adminPro.getRoutesByRegion(
              context, (appliedFilters?.region ?? effectiveRegion) ?? 'Region'),
          onGetRoutesByRegion: (region) {
            return adminPro.getRoutesByRegion(
              context,
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
            );
          },
          shiftedRoutes: adminPro.getRoutesByRegion(
              context, appliedFilters?.shiftedRegion ?? 'Region'),
          onGetShiftedRoutesByRegion: (region) {
            return adminPro.getRoutesByRegion(context, region ?? 'Region');
          },
          onGetStaffsByRegionRouteAndType: (region, route, staffType) {
            return adminPro.getStaffsByRegionAndType(
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
              staffType,
              route: route,
            );
          },
          customerTypes: const [
            'Residence Customer',
            'Residence',
            'Corporate customer',
            'Watch Man',
            'Shop',
          ],
          staffTypes: const [
            'Sales Man',
            'Sales Executive',
            'Driver',
            'Customer Care',
          ],
        );
      },
    );

    if (result != null) {
      setState(() {
        appliedFilters = result;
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
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    DateTime? fromDate = appliedFilters?.dateRange?.start;
    DateTime? toDate = appliedFilters?.dateRange?.end;

    adminPro.downloadShiftedCustomersReportBigQueryAsExcel(
      queryText: searchController.text.trim(),
      regionQuery: effectiveRegion,
      shiftedRegionQuery: appliedFilters?.shiftedRegion,
      routeNumber: appliedFilters?.route,
      shiftedRouteNumber: appliedFilters?.shiftedRoute,
      customerTypeQuery: appliedFilters?.customerType,
      staffType: appliedFilters?.staffType,
      staffName: appliedFilters?.staff,
      fromDate: fromDate,
      toDate: toDate,
    );
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    final adminPro = Provider.of<AdminProvider>(context);

    final totalPages = adminPro.shiftedCustomerTotalPages > 0
        ? adminPro.shiftedCustomerTotalPages
        : 1;
    final currentPg =
        (adminPro.shiftedCustomerCurrentPageIndex + 1).clamp(1, totalPages);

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
                    title: 'Shifted Customers Report',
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
                                width: 240,
                                hintText: 'Search id, name, number...',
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
                                            appliedFilters!.shiftedRoute !=
                                                null ||
                                            appliedFilters!.shiftedRegion !=
                                                null ||
                                            appliedFilters!.customerType !=
                                                null ||
                                            appliedFilters!.staffType != null ||
                                            appliedFilters!.staff != null ||
                                            (appliedFilters!.dateRange != null &&
                                                !DateUtils.isSameDay(
                                                    appliedFilters!.dateRange!.start,
                                                    _getTodayDefaultFilter().dateRange!.start))))
                                    : appliedFilters != null,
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
                                    appliedFilters = _getTodayDefaultFilter();
                                    if (defaultRegion != null) {
                                      appliedFilters = appliedFilters?.copyWith(
                                          region: defaultRegion);
                                    }
                                    searchController.clear();
                                    currentPage = 1;
                                  });
                                  _fetchData(page: 0);
                                },
                              ),
                              const SizedBox(width: 10),
                              // EXCEL BUTTON
                              Consumer<AdminProvider>(
                                builder: (context, adminProvider, _) {
                                  return ExcelDownloadButton(
                                    isLoading: adminProvider
                                        .isDownloadShiftCustomerExcel,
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
                            child: _buildDataTable(
                              adminPro.filterShiftedCustomerReportList,
                              adminPro.isLoadingShiftedCustomer,
                            ),
                          ),

                          const SizedBox(height: 10),

                          // PAGINATION ROW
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

  Widget _buildDataTable(
    List<ShiftedCustomerReportModel> rows,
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
      'Previous Region',
      'Previous Route',
      'Date&Time',
      'Staff Type',
      'Staff Name',
      'Previous Customer Type',
      'Customer Name',
      'Customer Code/ID',
      'Phone Number',
      'Service Day',
      'DSR Bottles',
      'Building Name',
      'Floor',
      'Room Number',
      'Shifted Region',
      'Shifted Route',
      'Shifted Address',
      'Shifted Building Name',
      'Shifted Building Number',
      'Shifted Floor',
      'Shifted Room Number',
    ];

    final List<double> colWidths = [
      60, // SL
      140, // Previous Region
      120, // Previous Route
      180, // Date&Time
      140, // Staff Type
      180, // Staff Name
      160, // Previous Customer Type
      180, // Customer Name
      140, // Customer ID
      140, // Phone Number
      130, // Service Day
      100, // DSR Bottles
      180, // Building Name
      100, // Floor
      110, // Room Number
      140, // Shifted Region
      120, // Shifted Route
      200, // Shifted Address
      180, // Shifted Building Name
      140, // Shifted Building Number
      100, // Shifted Floor
      120, // Shifted Room Number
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
                    final code = model.customerCode.trim();
                    final id = model.customerId.trim();
                    final hasCode = code.isNotEmpty && code != '-';
                    final hasId = id.isNotEmpty && id != '-';
                    final String displayCode =
                        hasCode ? code : (hasId ? id : '-');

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
                          children: [
                            _buildCell(
                                colWidths[0],
                                0,
                                Text(model.serialNo?.toString() ?? '',
                                    style: tableTextStyle)),
                            _buildCell(colWidths[1], 1,
                                Text(model.region, style: tableTextStyle)),
                            _buildCell(colWidths[2], 2,
                                Text(model.route, style: tableTextStyle)),
                            _buildCell(
                                colWidths[3],
                                3,
                                Text(
                                    DateFormat('dd-MM-yyyy hh:mm a')
                                        .format(model.dateTime),
                                    style: tableTextStyle)),
                            _buildCell(colWidths[4], 4,
                                Text(model.staff, style: tableTextStyle)),
                            _buildCell(
                                colWidths[5],
                                5,
                                Text(model.salesExecutive,
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[6],
                                6,
                                Text(model.customerType,
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[7],
                                7,
                                Text(model.customerName,
                                    style: tableTextStyle)),
                            _buildCell(colWidths[8], 8,
                                Text(displayCode, style: tableTextStyle)),
                            _buildCell(colWidths[9], 9,
                                Text(model.phoneNumber, style: tableTextStyle)),
                            _buildCell(
                                colWidths[10],
                                10,
                                Text(
                                    model.serviceDay.isNotEmpty
                                        ? model.serviceDay.join(', ')
                                        : '-',
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[11],
                                11,
                                Text(model.dsrBottles.toString(),
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[12],
                                12,
                                Text(model.buildingName,
                                    style: tableTextStyle)),
                            _buildCell(colWidths[13], 13,
                                Text(model.floor, style: tableTextStyle)),
                            _buildCell(colWidths[14], 14,
                                Text(model.roomNumber, style: tableTextStyle)),
                            _buildCell(
                                colWidths[15],
                                15,
                                Text(model.shiftedRegion,
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[16],
                                16,
                                Text(model.shiftedRoute,
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[17],
                                17,
                                Text(model.shiftedAddress,
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[18],
                                18,
                                Text(model.shiftedBuildingName,
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[19],
                                19,
                                Text(model.shiftedBuildingNumber,
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[20],
                                20,
                                Text(model.shiftedFloor,
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[21],
                                21,
                                Text(model.shiftedRoomNumber,
                                    style: tableTextStyle)),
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
