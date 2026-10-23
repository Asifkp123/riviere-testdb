import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Modules/Admin(web)/models/lost_adjustment_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';

class LostAdjustmentReportScreen extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const LostAdjustmentReportScreen({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<LostAdjustmentReportScreen> createState() =>
      _LostAdjustmentReportScreenState();
}

class _LostAdjustmentReportScreenState
    extends State<LostAdjustmentReportScreen> {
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
    final reportsPro = Provider.of<ReportsProvider>(context, listen: false);
    reportsPro.isLoadingLostAdjustment = true;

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
      if (adminPro.fiveGallonList.isEmpty ||
          adminPro.existingCustomersProductList.isEmpty) {
        adminPro.getAllProducts();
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

    reportsPro.searchLostAdjustment(
      page: page,
      hitsPerPage: rowsPerPage,
      queryText: searchController.text.trim(),
      regionQuery: effectiveRegion,
      routeNumber: appliedFilters?.route,
      deliveryDay: appliedFilters?.serviceDay,
      customerTypeQuery: appliedFilters?.customerType,
      staff: appliedFilters?.staff,
      staffType: appliedFilters?.staffType,
      product: appliedFilters?.product,
      fromDate: fromDate,
      toDate: toDate,
    ).then((results) {
      reportsPro.assignLostSerialNumbers(results,
          start: (page * rowsPerPage) + 1);
      reportsPro.processFetchedDataForLostAdjustment(results);
    });
  }

  Future<void> _openFilterDialog() async {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    if (adminPro.regionListForRepost.length <= 1) {
      await adminPro.fetchRegionsFromFirestore();
    }
    if (adminPro.fiveGallonList.isEmpty ||
        adminPro.existingCustomersProductList.isEmpty) {
      await adminPro.getAllProducts();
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
          showServiceDay: true,
          showCustomerType: true,
          showStaffType: true,
          showStaff: true,
          showProduct: true,
          // Disabled unused filters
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
              return adminPro.routeDetailsList
                  .map((e) => e.routeNo)
                  .where((no) => no.isNotEmpty)
                  .toSet()
                  .toList()
                ..sort();
            }
            return adminPro.getRoutesByRegion(context, reg);
          },
          serviceDays: const [
            'Sunday',
            'Monday',
            'Tuesday',
            'Wednesday',
            'Thursday',
            'Friday',
            'Saturday',
          ],
          products: adminPro.existingCustomersProductList,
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
      color: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      items: [50, 100, 150, 200, 500].map((int value) {
        return PopupMenuItem<int>(
          value: value,
          height: 36,
          child: Text(
            value.toString(),
            style: TextStyle(
              color: rowsPerPage == value
                  ? const Color(0xFF3F9DFF)
                  : const Color(0xFF2C2C2C),
              fontWeight:
                  rowsPerPage == value ? FontWeight.bold : FontWeight.normal,
              fontSize: 13,
            ),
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
        Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Consumer2<ReportsProvider, AdminProvider>(
        builder: (context, reportsPro, adminPro, _) {
          final totalPages =
              (reportsPro.lostAdjustmentTotalPages <= 0) ? 1 : reportsPro.lostAdjustmentTotalPages;
          final currentPg = currentPage.clamp(1, totalPages);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Header Bar
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.1),
                      spreadRadius: 1,
                      blurRadius: 2,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    if (!sidebarProvider.isReportSidebarVisible)
                      Container(
                        height: 20,
                        width: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF4F5F7),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: InkWell(
                            onTap:
                                sidebarProvider.toggleReportSidebarVisibility,
                            child: Image.asset(
                              'assets/web/arrow-right-double.png',
                              scale: 4,
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(width: 16),
                    const Text(
                      "Lost Adjustment Report",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2C2C2C),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // Content Area
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Action Bar: Search, Filters, Refresh, Export
                        Row(
                          children: [
                            CustomSearchFieldForReports(
                              controller: searchController,
                              width: 235,
                              onChanged: (value) {},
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
                                          appliedFilters!.serviceDay != null ||
                                          appliedFilters!.customerType != null ||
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
                              onTap: () {
                                final defaultRegion = isBranchManager
                                    ? (widget.branchRegion ??
                                        (adminPro.bmRegionNames.isNotEmpty
                                            ? adminPro.bmRegionNames.first
                                            : null))
                                    : null;
                                searchController.clear();
                                setState(() {
                                  appliedFilters = defaultRegion != null
                                      ? _getTodayDefaultFilter()
                                          .copyWith(region: defaultRegion)
                                      : _getTodayDefaultFilter();
                                  currentPage = 1;
                                });
                                reportsPro.refreshLostAdjustmentReport(adminPro);
                                _fetchData(page: 0);
                              },
                            ),
                            const SizedBox(width: 10),
                            Consumer<ReportsProvider>(
                              builder: (context, reportsProvider, _) {
                                return ExcelDownloadButton(
                                  isLoading: reportsProvider
                                      .isDownloadingLostAdjustmentExcel,
                                  onTap: () {
                                    DateTime? fromDate =
                                        appliedFilters?.dateRange?.start;
                                    DateTime? toDate =
                                        appliedFilters?.dateRange?.end;

                                    reportsProvider.exportAllLostAdjustmentExcelApi(
                                      queryText: searchController.text.trim(),
                                      regionQuery: effectiveRegion,
                                      routeNumber: appliedFilters?.route,
                                      deliveryDay: appliedFilters?.serviceDay,
                                      customerTypeQuery:
                                          appliedFilters?.customerType,
                                      staff: appliedFilters?.staff,
                                      staffType: appliedFilters?.staffType,
                                      product: appliedFilters?.product,
                                      fromDate: fromDate,
                                      toDate: toDate,
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ),

                        // Applied Filter Pills
                        ReportAppliedFiltersWidget(
                          appliedFilters: appliedFilters,
                        ),

                        const SizedBox(height: 12),

                        // Data Table
                        Expanded(
                          child: _buildDataTable(
                            reportsPro.filteredLostAdjustmentReportList,
                            reportsPro.isLoadingLostAdjustment,
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Pagination Row
                        _buildPaginationRow(currentPg, totalPages),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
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
    List<LostAdjustmentCustomerReportModel> rows,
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
      'Date & Time',
      'Region',
      'Route',
      'Staff Type',
      'Staff Name',
      'Customer Type',
      'Customer Name',
      'Customer Code/ID',
      'Phone Number',
      'Service Day',
      'Product',
      'Quantity',
    ];

    final List<double> colWidths = [
      60, // SL
      180, // Date & Time
      140, // Region
      120, // Route
      140, // Staff Type
      180, // Staff Name
      160, // Customer Type
      180, // Customer Name
      150, // Customer Code/ID
      140, // Phone Number
      130, // Service Day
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
                    final String displayCode = model.customerCodeOrId;
                    final serviceDayStr = model.serviceDay.isNotEmpty
                        ? model.serviceDay.join(', ')
                        : '-';
                    final dateFormatted =
                        DateFormat('dd-MM-yyyy hh:mm a').format(model.dateTime);

                    final products = model.lostProducts;

                    if (products.isEmpty) {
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
                              _buildCell(colWidths[0], 0,
                                  Text(model.serialNo?.toString() ?? '', style: tableTextStyle)),
                              _buildCell(colWidths[1], 1,
                                  Text(dateFormatted, style: tableTextStyle)),
                              _buildCell(colWidths[2], 2,
                                  Text(model.region, style: tableTextStyle)),
                              _buildCell(colWidths[3], 3,
                                  Text(model.route, style: tableTextStyle)),
                              _buildCell(colWidths[4], 4,
                                  Text(model.staff, style: tableTextStyle)),
                              _buildCell(colWidths[5], 5,
                                  Text(model.salesExecutive, style: tableTextStyle)),
                              _buildCell(colWidths[6], 6,
                                  Text(model.customerType, style: tableTextStyle)),
                              _buildCell(colWidths[7], 7,
                                  Text(model.customerName, style: tableTextStyle)),
                              _buildCell(colWidths[8], 8,
                                  Text(displayCode, style: tableTextStyle)),
                              _buildCell(colWidths[9], 9,
                                  Text(model.phoneNumber, style: tableTextStyle)),
                              _buildCell(colWidths[10], 10,
                                  Text(serviceDayStr, style: tableTextStyle)),
                              _buildCell(colWidths[11], 11,
                                  const Text('-', style: tableTextStyle)),
                              _buildCell(colWidths[12], 12,
                                  const Text('-', style: tableTextStyle)),
                            ],
                          ),
                        ),
                      );
                    }

                    return Container(
                      decoration: BoxDecoration(
                        color: rowColor,
                        border: Border(
                          bottom: BorderSide(
                              color: Colors.grey.shade200, width: 1),
                        ),
                      ),
                      child: Column(
                        children: List.generate(products.length, (pIdx) {
                          final product = products[pIdx];
                          return IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _buildCell(
                                    colWidths[0],
                                    0,
                                    Text(
                                        pIdx == 0
                                            ? (model.serialNo?.toString() ?? '')
                                            : '',
                                        style: tableTextStyle)),
                                _buildCell(
                                    colWidths[1],
                                    1,
                                    Text(pIdx == 0 ? dateFormatted : '',
                                        style: tableTextStyle)),
                                _buildCell(
                                    colWidths[2],
                                    2,
                                    Text(pIdx == 0 ? model.region : '',
                                        style: tableTextStyle)),
                                _buildCell(
                                    colWidths[3],
                                    3,
                                    Text(pIdx == 0 ? model.route : '',
                                        style: tableTextStyle)),
                                _buildCell(
                                    colWidths[4],
                                    4,
                                    Text(pIdx == 0 ? model.staff : '',
                                        style: tableTextStyle)),
                                _buildCell(
                                    colWidths[5],
                                    5,
                                    Text(pIdx == 0 ? model.salesExecutive : '',
                                        style: tableTextStyle)),
                                _buildCell(
                                    colWidths[6],
                                    6,
                                    Text(pIdx == 0 ? model.customerType : '',
                                        style: tableTextStyle)),
                                _buildCell(
                                    colWidths[7],
                                    7,
                                    Text(pIdx == 0 ? model.customerName : '',
                                        style: tableTextStyle)),
                                _buildCell(
                                    colWidths[8],
                                    8,
                                    Text(pIdx == 0 ? displayCode : '',
                                        style: tableTextStyle)),
                                _buildCell(
                                    colWidths[9],
                                    9,
                                    Text(pIdx == 0 ? model.phoneNumber : '',
                                        style: tableTextStyle)),
                                _buildCell(
                                    colWidths[10],
                                    10,
                                    Text(pIdx == 0 ? serviceDayStr : '',
                                        style: tableTextStyle)),
                                _buildCell(
                                    colWidths[11],
                                    11,
                                    Text(product.productName,
                                        style: tableTextStyle)),
                                _buildCell(
                                    colWidths[12],
                                    12,
                                    Text(product.quantity.toString(),
                                        style: tableTextStyle)),
                              ],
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
