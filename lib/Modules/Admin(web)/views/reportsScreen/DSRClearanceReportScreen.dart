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

class DSRClearanceReportScreen extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const DSRClearanceReportScreen({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<DSRClearanceReportScreen> createState() =>
      _DSRClearanceReportScreenState();
}

class _DSRClearanceReportScreenState extends State<DSRClearanceReportScreen> {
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
      if (adminPro.phoneOrderStaffList.isEmpty) {
        adminPro.fetchStaffForPhoneOrderFilter();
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
    final rp = Provider.of<ReportsProvider>(context, listen: false);

    DateTime? fromDate = appliedFilters?.dateRange?.start;
    DateTime? toDate = appliedFilters?.dateRange?.end;

    rp.fetchDsrClearanceFromBigQuery(
      page: page,
      pageSize: rowsPerPage,
      queryText: searchController.text.trim(),
      regionQuery: effectiveRegion,
      route: appliedFilters?.route,
      selectedStaff: appliedFilters?.staff,
      customerTypeQuery: appliedFilters?.customerType,
      statusQuery: 'DSR_CLEARED',
      fromDate: fromDate,
      toDate: toDate,
    );
  }

  Future<void> _openFilterDialog() async {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    if (adminPro.regionListForRepost.length <= 1) {
      await adminPro.fetchRegionsFromFirestore();
    }
    if (adminPro.phoneOrderStaffList.isEmpty) {
      await adminPro.fetchStaffForPhoneOrderFilter();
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
          showStaff: true,
          // Disabled unused filters
          showCustomerType: false,
          showServiceDay: false,
          showStaffType: false,
          showProduct: false,
          showLocation: false,
          showCustomerName: false,
          showStatus: false,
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
                  effectiveRegion!.isNotEmpty &&
                  effectiveRegion != 'Region' &&
                  effectiveRegion != 'All')
              ? adminPro.getRoutesByRegion(context, effectiveRegion!)
              : [],
          onGetRoutesByRegion: (region) {
            final reg = isBranchManager
                ? (region ?? effectiveRegion ?? 'Region')
                : (region ?? 'Region');
            if (reg.isEmpty || reg == 'Region' || reg == 'All') {
              return [];
            }
            return adminPro.getRoutesByRegion(context, reg);
          },
          onGetStaffsByRegionAndType: (region, staffType) async {
            final reg = isBranchManager
                ? (region ?? effectiveRegion ?? 'Region')
                : (region ?? 'Region');
            if (reg.isEmpty || reg == 'Region' || reg == 'All') {
              if (adminPro.phoneOrderStaffList.isEmpty) {
                await adminPro.fetchStaffForPhoneOrderFilter();
              }
              return adminPro.phoneOrderStaffList
                  .map((e) => e.staffName.trim())
                  .where((name) => name.isNotEmpty)
                  .toSet()
                  .toList()
                ..sort();
            }
            return adminPro.getStaffsByRegionAndType(reg, staffType);
          },
          onGetStaffsByRegionRouteAndType: (region, route, staffType) async {
            final reg = isBranchManager
                ? (region ?? effectiveRegion ?? 'Region')
                : (region ?? 'Region');
            final bool hasReg =
                reg.isNotEmpty && reg != 'Region' && reg != 'All';
            final bool hasRoute = route != null &&
                route.isNotEmpty &&
                route != 'Route' &&
                route != 'All';

            if (!hasReg && !hasRoute) {
              if (adminPro.phoneOrderStaffList.isEmpty) {
                await adminPro.fetchStaffForPhoneOrderFilter();
              }
              return adminPro.phoneOrderStaffList
                  .map((e) => e.staffName.trim())
                  .where((name) => name.isNotEmpty)
                  .toSet()
                  .toList()
                ..sort();
            }

            if (hasRoute && hasReg) {
              final byRoute = await adminPro.getStaffsByRegionAndType(
                reg,
                staffType,
                route: route,
              );
              final byRegion = await adminPro.getStaffsByRegionAndType(
                reg,
                staffType,
              );
              final combined = {...byRoute, ...byRegion}.toList()..sort();
              return combined.isNotEmpty ? combined : byRoute;
            }

            return adminPro.getStaffsByRegionAndType(
              hasReg ? reg : null,
              staffType,
              route: hasRoute ? route : null,
            );
          },
          staffs: adminPro.phoneOrderStaffList
              .map((e) => e.staffName.trim())
              .where((name) => name.isNotEmpty)
              .toSet()
              .toList()
            ..sort(),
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
    final rp = Provider.of<ReportsProvider>(context, listen: false);

    DateTime? fromDate = appliedFilters?.dateRange?.start;
    DateTime? toDate = appliedFilters?.dateRange?.end;

    rp.downloadDsrClearanceReportBigQueryAsExcel(
      queryText: searchController.text.trim(),
      regionQuery: effectiveRegion,
      route: appliedFilters?.route,
      selectedStaff: appliedFilters?.staff,
      customerTypeQuery: appliedFilters?.customerType,
      statusQuery: 'DSR_CLEARED',
      fromDate: fromDate,
      toDate: toDate,
    );
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    final rp = Provider.of<ReportsProvider>(context);
    final adminPro = Provider.of<AdminProvider>(context);

    final totalPages = rp.dsrClearanceReportTotalPages > 0
        ? rp.dsrClearanceReportTotalPages
        : 1;
    final currentPg =
        (rp.dsrClearanceReportCurrentPageIndex + 1).clamp(1, totalPages);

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
                    title: 'DSR Clearance Report',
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
                                            appliedFilters!.dateRange != null ||
                                            appliedFilters!.route != null ||
                                            appliedFilters!.staff != null))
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
                                        .isDownloadDsrClearanceExcel,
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
                              rp.filterDsrClearanceReportListAdmin,
                              rp.isLoadingDsrClearanceReport,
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

  Widget _buildCell(double width, int index, Widget child) {
    return Container(
      width: width + 20,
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

  Widget _buildDataTable(
    List<DsrClearanceRequestsModelForAdmin> reports,
    bool isLoading,
  ) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
      );
    }

    if (reports.isEmpty) {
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
      'Requested Date',
      'Region',
      'Route',
      'Sales Executive',
      'Executive Remark',
      'Sales Manager',
      'Sales Manager Remark',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Phone Number',
      'Service Day',
      'DSR Bottles',
      'Location',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
      'Cleared Date',
      'Cleared By',
      'Product',
      'Quantity',
    ];

    final List<double> colWidths = [
      60, // SL
      160, // Requested Date
      140, // Region
      100, // Route
      160, // Sales Executive
      200, // Executive Remark
      160, // Sales Manager
      200, // Sales Manager Remark
      150, // Customer Type
      180, // Customer Name
      130, // Customer ID
      140, // Phone Number
      130, // Service Day
      100, // DSR Bottles
      220, // Location
      180, // Building Name
      140, // Building Number
      100, // Floor
      110, // Room Number
      160, // Cleared Date
      160, // Cleared By
      180, // Product
      100, // Quantity
    ];

    final double totalWidth =
        colWidths.fold(0.0, (a, b) => a + b) + (columns.length * 20);

    const tableTextStyle = TextStyle(
      color: Color(0xFF545454),
      fontSize: 13,
      fontWeight: FontWeight.w500,
    );

    // Convert reports into flat table rows with multi-product expansion
    List<List<String>> rows = [];
    for (var report in reports) {
      List<List<String>> productRows = [];

      // FIVE GALLON BOTTLE
      if (report.fiveGallonBottle.isNotEmpty) {
        if ((report.fiveGallonBottle["FACILITY"] ?? 0) > 0) {
          productRows.add([
            "Five Gallon Bottle (Facility)",
            report.fiveGallonBottle["FACILITY"].toString()
          ]);
        }
        if ((report.fiveGallonBottle["DEPOSIT"] ?? 0) > 0) {
          productRows.add([
            "Five Gallon Bottle (Deposit)",
            report.fiveGallonBottle["DEPOSIT"].toString()
          ]);
        }
      }

      // FOC
      if (report.foc.isNotEmpty && report.foc != "0") {
        productRows.add(["FOC", report.foc]);
      }

      // MFOC
      if (report.mfoc.isNotEmpty && report.mfoc != "0") {
        productRows.add(["MFOC", report.mfoc]);
      }

      // PRODUCTS
      report.products.forEach((key, value) {
        if (value is Map) {
          final pName =
              (value["NAME"] ?? value["PRODUCT_NAME"] ?? '').toString();
          final pQty = (value["QUANTITY"] ?? '0').toString();
          if (pName.isNotEmpty) {
            productRows.add([pName, pQty]);
          }
        }
      });

      if (productRows.isEmpty) {
        productRows.add(["-", "0"]);
      }

      final requestedDateFormatted = report.addedDate.year > 2000
          ? DateFormat('dd-MM-yyyy hh:mm a').format(report.addedDate)
          : (report.requestAddedDate.year > 2000
              ? DateFormat('dd-MM-yyyy hh:mm a').format(report.requestAddedDate)
              : "-");

      final clearedDateFormatted =
          (report.status == "DSR_CLEARED" || report.dsrClearedDate.year > 2000)
              ? DateFormat('dd-MM-yyyy hh:mm a').format(report.dsrClearedDate)
              : "-";

      final clearedByFormatted =
          report.clearedByName.isNotEmpty ? report.clearedByName : "-";

      final address = [
        report.location,
        report.street,
        report.road,
      ].where((s) => s.isNotEmpty).join(', ');

      final fullAddress = address.isNotEmpty ? address : report.location;

      for (int i = 0; i < productRows.length; i++) {
        if (i == 0) {
          rows.add([
            report.serialNumber?.toString() ?? "",
            requestedDateFormatted,
            report.region.isNotEmpty ? report.region : "-",
            report.routeNumber.isNotEmpty ? report.routeNumber : "-",
            report.executiveName.isNotEmpty ? report.executiveName : "-",
            report.executiveRemark.isNotEmpty ? report.executiveRemark : "-",
            report.managerName.isNotEmpty ? report.managerName : "-",
            report.managerRemark.isNotEmpty ? report.managerRemark : "-",
            report.customerCategory.isNotEmpty ? report.customerCategory : "-",
            report.customerName.isNotEmpty ? report.customerName : "-",
            report.customerId.isNotEmpty
                ? report.customerId
                : (report.customerCode.isNotEmpty ? report.customerCode : "-"),
            report.customerPhone.isNotEmpty ? report.customerPhone : "-",
            report.serviceDay.isNotEmpty ? report.serviceDay.join(', ') : "-",
            report.dsrBottle.toString(),
            fullAddress.isNotEmpty ? fullAddress : "-",
            report.buildingName.isNotEmpty ? report.buildingName : "-",
            report.buildingNumber.isNotEmpty ? report.buildingNumber : "-",
            report.floor.isNotEmpty ? report.floor : "-",
            report.roomNumber.isNotEmpty ? report.roomNumber : "-",
            clearedDateFormatted,
            clearedByFormatted,
            productRows[i][0],
            productRows[i][1],
          ]);
        } else {
          rows.add([
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            productRows[i][0],
            productRows[i][1],
          ]);
        }
      }
    }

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
                    final rowData = rows[index];
                    final isMainRow = rowData[0].isNotEmpty;
                    final rowColor =
                        index.isEven ? Colors.white : const Color(0xFFF9F9F9);

                    return IntrinsicHeight(
                      child: Container(
                        decoration: BoxDecoration(
                          color: rowColor,
                          border: Border(
                            bottom: isMainRow
                                ? BorderSide(
                                    color: Colors.grey.shade200, width: 1)
                                : const BorderSide(
                                    color: Colors.transparent, width: 0.5),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children:
                              List.generate(rowData.length, (cellIndex) {
                            return _buildCell(
                              colWidths[cellIndex],
                              cellIndex,
                              Text(
                                rowData[cellIndex],
                                style: tableTextStyle,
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
}
