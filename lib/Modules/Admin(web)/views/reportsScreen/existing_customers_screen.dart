import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';

class ExistingCustomersScreen extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const ExistingCustomersScreen({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<ExistingCustomersScreen> createState() =>
      _ExistingCustomersScreenState();
}

class _ExistingCustomersScreenState extends State<ExistingCustomersScreen> {
  ReportFilterModel? appliedFilters;
  bool _isOpeningFilter = false;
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

  static ReportFilterModel _getTodayDefaultFilter() {
    final now = DateTime.now();
    return ReportFilterModel(
      dateRange: DateTimeRange(
        start: DateTime(now.year, now.month, now.day),
        end: DateTime(now.year, now.month, now.day, 23, 59, 59, 999),
      ),
    );
  }

  final List<String> headingsForCustomerConsumption = const [
    'SL',
    'Date',
    'Region',
    'Route',
    'Customer Code',
    'Customer Name',
    'Phone Number',
    'Location',
    'Building Name',
    'Building Number',
    'Floor',
    'Room',
    'Service Day',
    'Added By Staff Name',
    'Added By Staff Type',
    'Inhand Products',
  ];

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

      _fetchData(page: 0);
    });
  }

  void _fetchData({int? page}) {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);
    final targetPage = page ?? (currentPage - 1);

    adminPro.fetchExistingCustomersFromBigQuery(
      page: targetPage,
      pageSize: rowsPerPage,
      queryText: adminPro.searchControllerforCustomerReport.text,
      regionQuery: effectiveRegion,
      routeQuery: appliedFilters?.route,
      customerCategoryQuery: appliedFilters?.customerCategory,
      customerTypeQuery: appliedFilters?.customerType,
      serviceDayQuery: appliedFilters?.serviceDay,
      statusQuery: appliedFilters?.status ?? adminPro.selectedCustomerStatus,
      staffTypeQuery: appliedFilters?.staff != null &&
              appliedFilters!.staff!.trim().isNotEmpty
          ? null
          : appliedFilters?.staffType,
      staffNameQuery: appliedFilters?.staff,
      dsrBottlesQuery: appliedFilters?.dsrBottles,
      location: appliedFilters?.location,
      buildingName: appliedFilters?.buildingName,
      buildingNumber: appliedFilters?.buildingNumber,
      fromPetBottle: appliedFilters?.customerType == 'Pet Bottle Customer' ||
              appliedFilters?.isPetBottleCustomer == true
          ? "Yes"
          : null,
      fromPetBottleFoc: appliedFilters?.isPetBottleFoc == true
          ? (appliedFilters?.petBottleFocQty ?? "All")
          : null,
      petBottleFocQty: appliedFilters?.petBottleFocQty,
      foc: appliedFilters?.isFoc == true
          ? (appliedFilters?.focQty ?? "FOC")
          : null,
      focQty: appliedFilters?.focQty,
      mFoc: appliedFilters?.isMfoc == true
          ? (appliedFilters?.mfocQty ?? "MFOC")
          : null,
      mFocQty: appliedFilters?.mfocQty,
      productQuery: appliedFilters?.product,
      fromDate: appliedFilters?.dateRange?.start ?? appliedFilters?.createdDateRange?.start,
      toDate: appliedFilters?.dateRange?.end ?? appliedFilters?.createdDateRange?.end,
    );
  }

  void _showRowsPerPageMenu(BuildContext context, TapDownDetails details) {
    final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromLTWH(details.globalPosition.dx, details.globalPosition.dy - 160, 0, 0),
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
  Future<void> _openFilterDialog() async {
    if (_isOpeningFilter) return;
    _isOpeningFilter = true;

    try {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      final activeRegion = appliedFilters?.region ?? effectiveRegion;
      final bool hasSelectedRegion = activeRegion != null &&
          activeRegion.isNotEmpty &&
          activeRegion != 'All' &&
          activeRegion != 'Region';

      if (adminPro.regionListForRepost.length <= 1) {
        await adminPro.fetchRegionsFromFirestore();
      }
      if (hasSelectedRegion && adminPro.phoneOrderStaffList.isEmpty) {
        await adminPro.fetchStaffForPhoneOrderFilter(
          regionId: activeRegion,
        );
      }
      if (!mounted) return;

      final allStaffs = hasSelectedRegion
          ? ({
              ...adminPro.phoneOrderStaffList.map((e) => e.staffName.trim()),
              ...adminPro.salesManNames
                  .where((n) => n != 'Salesman' && n != 'All'),
              ...adminPro.salesExecutiveNames
                  .where((n) => n != 'Sales Executive' && n != 'All'),
            }.where((name) => name.isNotEmpty).toList()
              ..sort())
          : <String>[];

    final bldgNames = adminPro.filterCustomersReportList
        .map((e) => e.buildingName.trim())
        .where((name) => name.isNotEmpty)
        .toSet()
        .toList()
      ..sort();

    final bldgNumbers = adminPro.filterCustomersReportList
        .map((e) => e.buildingNumber.trim())
        .where((no) => no.isNotEmpty)
        .toSet()
        .toList()
      ..sort();

    final ReportFilterModel? result = await showDialog<ReportFilterModel>(
      context: context,
      builder: (context) {
        return ReportFilterDialog(
          initialFilter: isBranchManager
              ? (appliedFilters ??
                  (effectiveRegion != null
                      ? ReportFilterModel(region: effectiveRegion)
                      : null))
              : appliedFilters,
          showRegion: true,
          showLocation: true,
          dateHeading: 'Added Date',
          showProduct: true,
          showCreatedDate: false,
          showPurchaseDate: false,
          onLoadRoutesByRegion: (region) {
            return adminPro.fetchRoutesByRegionFromFirestore(
                region ?? (appliedFilters?.region ?? effectiveRegion));
          },
          onGetStaffsByRegionRouteAndType: (region, route, staffType) {
            return adminPro.getStaffsByRegionAndType(
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
              staffType,
              route: route,
            );
          },
          onGetStaffsByRegionAndType: (region, staffType) {
            return adminPro.getStaffsByRegionAndType(
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
              staffType,
            );
          },
          onGetLocationsByRegionAndRoute: (region, route) {
            return adminPro.getLocationsByRegionAndRoute(
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
              route,
            );
          },
          onGetBuildingNamesByRegionAndRoute: (region, route) {
            return adminPro.getBuildingNamesByRegionAndRoute(
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
              route,
            );
          },
          onGetBuildingNumbersByRegionAndRoute: (region, route) {
            return adminPro.getBuildingNumbersByRegionAndRoute(
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
              route,
            );
          },
          showCustomerCategory: true,
          showCustomerType: true,
          showPetBottleCustomer: false,
          serviceDays: const [
            'Sunday',
            'Monday',
            'Tuesday',
            'Wednesday',
            'Thursday',
            'Friday',
            'Saturday',
          ],
          regions: isBranchManager
              ? adminPro.bmRegionNames
              : adminPro.regionListForRepost,
          customerCategories: const [
            'Residence Customer',
            'Corporate customer',
            'Camp Customer',
            'Watchman',
            'Shop',
          ],
          customerTypes: const [
            'Pet Bottle Customer',
            'Credit Customer',
            'One - time Customer',
          ],
          staffTypes: const [
            'SALES MAN',
            'SALES EXECUTIVE',
            'DRIVER',
            'CUSTOMER CARE',
          ],
          staffHeading: 'Select added by staff',
          staffHintText: 'Select added by staff',
          staffs: allStaffs,
          buildingNames: bldgNames,
          buildingNumbers: bldgNumbers,
          products: adminPro.existingCustomersProductList,
          onLoadProducts: () => adminPro.loadExistingCustomersProducts(),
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
    } finally {
      _isOpeningFilter = false;
    }
  }

  void _onSearch() {
    setState(() {
      currentPage = 1;
    });
    _fetchData(page: 0);
  }

  void _onRefresh() {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);
    setState(() {
      final defaultRegion = isBranchManager
          ? (widget.branchRegion ??
              (adminPro.bmRegionNames.isNotEmpty
                  ? adminPro.bmRegionNames.first
                  : null))
          : null;
      appliedFilters = _getTodayDefaultFilter();
      if (defaultRegion != null) {
        appliedFilters = appliedFilters?.copyWith(region: defaultRegion);
      }
      currentPage = 1;
      adminPro.searchControllerforCustomerReport.clear();
    });
    _fetchData(page: 0);
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);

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
                    title: 'Existing Customers Report',
                    isSidebarVisible: sidebarProvider.isReportSidebarVisible,
                    onToggleSidebar: () {
                      sidebarProvider.toggleReportSidebarVisibility();
                    },
                  ),

                  // MAIN CONTENT
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 18, 12, 16),
                      child: Consumer<AdminProvider>(
                        builder: (context, adminPro, child) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // SEARCH + FILTER + ACTION BUTTONS
                              Row(
                              children: [
                                  CustomSearchFieldForReports(
                                    controller: adminPro
                                        .searchControllerforCustomerReport,
                                    width: 250,
                                    onChanged: (value) {
                                      // Search trigger
                                    },
                                    onSubmitted: (value) {
                                      _onSearch();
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
                                                appliedFilters!.serviceDay != null ||
                                                appliedFilters!.staff != null ||
                                                appliedFilters!.customerCategory != null ||
                                                appliedFilters!.customerType != null ||
                                                appliedFilters!.status != null ||
                                                appliedFilters!.staffType != null ||
                                                appliedFilters!.location != null ||
                                                appliedFilters!.buildingName != null ||
                                                appliedFilters!.buildingNumber != null ||
                                                appliedFilters!.product != null ||
                                                appliedFilters!.isFoc ||
                                                appliedFilters!.isMfoc ||
                                                appliedFilters!.isPetBottleCustomer ||
                                                appliedFilters!.isPetBottleFoc ||
                                                appliedFilters!.dsrBottles != null))
                                        : appliedFilters != null,
                                  ),
                                  const SizedBox(width: 10),
                                  
                                  ReportSearchButton(
                                    onTap: _onSearch,
                                  ),
                                  const Spacer(),
                                  RefreshButton(
                                    onTap: _onRefresh,
                                  ),
                                  const SizedBox(width: 10),
                                  ExcelDownloadButton(
                                    isLoading: adminPro.isDownloadingExcel,
                                    onTap: () => adminPro
                                        .downloadExistingCustomersBigQueryAsExcel(
                                      queryText: adminPro.searchControllerforCustomerReport.text,
                                      regionQuery: effectiveRegion,
                                      routeQuery: appliedFilters?.route,
                                      customerCategoryQuery: appliedFilters?.customerCategory,
                                      customerTypeQuery: appliedFilters?.customerType,
                                      serviceDayQuery: appliedFilters?.serviceDay,
                                          statusQuery: appliedFilters?.status ?? adminPro.selectedCustomerStatus,
                                      staffTypeQuery: appliedFilters?.staff != null &&
                                              appliedFilters!.staff!.trim().isNotEmpty
                                          ? null
                                          : appliedFilters?.staffType,
                                      staffNameQuery: appliedFilters?.staff,
                                      dsrBottlesQuery: appliedFilters?.dsrBottles,
                                      location: appliedFilters?.location,
                                      buildingName: appliedFilters?.buildingName,
                                      buildingNumber: appliedFilters?.buildingNumber,
                                      fromPetBottle: appliedFilters?.customerType == 'Pet Bottle Customer' ||
                                              appliedFilters?.isPetBottleCustomer == true
                                          ? "Yes"
                                          : null,
                                      fromPetBottleFoc: appliedFilters?.isPetBottleFoc == true
                                          ? (appliedFilters?.petBottleFocQty ?? "All")
                                          : null,
                                      petBottleFocQty: appliedFilters?.petBottleFocQty,
                                      foc: appliedFilters?.isFoc == true
                                          ? (appliedFilters?.focQty ?? "FOC")
                                          : null,
                                      focQty: appliedFilters?.focQty,
                                      mFoc: appliedFilters?.isMfoc == true
                                          ? (appliedFilters?.mfocQty ?? "MFOC")
                                          : null,
                                      mFocQty: appliedFilters?.mfocQty,
                                      productQuery: appliedFilters?.product,
                                      fromDate: appliedFilters?.dateRange?.start ?? appliedFilters?.createdDateRange?.start,
                                      toDate: appliedFilters?.dateRange?.end ?? appliedFilters?.createdDateRange?.end,
                                    ),
                                  ),
                                ],
                              ),

                              // APPLIED FILTER PILLS
                              ReportAppliedFiltersWidget(
                                appliedFilters: appliedFilters,
                                staffLabel: 'Added By',
                                dateLabel: 'Added Date',
                              ),

                              const SizedBox(height: 12),

                              // TABLE
                              Expanded(
                                child: _buildDataTable(
                                  headingsForCustomerConsumption,
                                  convertCustomerReportToRows(
                                    adminPro.selectedCustomerNameForReport
                                            .isEmpty
                                        ? adminPro.filterCustomersReportList
                                        : adminPro.filterCustomersReportList
                                            .where((customer) =>
                                                customer.customerName ==
                                                adminPro
                                                    .selectedCustomerNameForReport)
                                            .toList(),
                                  ),
                                  context,
                                  adminPro.isLoadingCustomers,
                                ),
                              ),

                              const SizedBox(height: 10),

                              // PAGINATION
                              ReportPaginationWidget(
                                currentPage: currentPage,
                                totalPages: adminPro.customersTotalPages > 0
                                    ? adminPro.customersTotalPages
                                    : 1,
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
        ],
      ),
    );
  }

  Widget _buildDataTable(
    List<String> columns,
    List<List<String>> rows,
    BuildContext context,
    bool isLoading,
  ) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: Color(0xFF3F9DFF),
        ),
      );
    }

    if (rows.isEmpty) {
      return SizedBox(
        width: double.infinity,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              'No Data Found!',
              style: GoogleFonts.poppins(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
      );
    }

    final List<double> colWidths = [
      50, // SL
      120, // Date
      120, // Region
      100, // Route
      150, // Customer Code
      200, // Customer Name
      130, // Phone Number
      220, // Location
      150, // Building Name
      130, // Building Number
      80, // Floor
      100, // Room
      120, // Service Day
      160, // Added By Staff Name
      150, // Added By Staff Type
      250, // Inhand Products
    ];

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
                  color: Color(0xFFF3F8FF),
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
                        horizontal: 12,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        border: Border(
                          right: const BorderSide(
                            color: Colors.white,
                            width: 1.5,
                          ),
                          left: index == 0
                              ? const BorderSide(
                                  color: Colors.white,
                                  width: 1.5,
                                )
                              : BorderSide.none,
                        ),
                      ),
                      alignment: Alignment.centerLeft,
                      child: Text(
                        columns[index],
                        style: GoogleFonts.poppins(
                          color: Colors.black87,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    );
                  }),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: rows.length,
                  itemExtent: 70,
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        color: index.isEven
                            ? Colors.white
                            : const Color(0xFFF7F9FC),
                        border: const Border(
                          bottom: BorderSide(color: Colors.white, width: 1.5),
                        ),
                      ),
                      child: Row(
                        children: List.generate(columns.length, (colIndex) {
                          return Container(
                            width: colWidths[colIndex] + 20,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              border: Border(
                                right: const BorderSide(
                                  color: Colors.white,
                                  width: 1.5,
                                ),
                                left: colIndex == 0
                                    ? const BorderSide(
                                        color: Colors.white,
                                        width: 1.5,
                                      )
                                    : BorderSide.none,
                              ),
                            ),
                            alignment: Alignment.centerLeft,
                            child: SingleChildScrollView(
                              child: Text(
                                rows[index][colIndex],
                                style: GoogleFonts.poppins(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                ),
                              ),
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
}

List<List<String>> convertCustomerReportToRows(
  List<CustomerReportModel> reports,
) {
  String formatServiceDays(dynamic days) {
    if (days == null) return '-';
    if (days is List) {
      if (days.isEmpty) return '-';
      return days
          .map((d) => d.toString().trim())
          .where((d) => d.isNotEmpty)
          .map((d) => d.length <= 3 ? d : d.substring(0, 3))
          .join(', ');
    }
    final str = days.toString().trim();
    if (str.isEmpty) return '-';
    return str
        .split(',')
        .map((d) => d.trim())
        .where((d) => d.isNotEmpty)
        .map((d) => d.length <= 3 ? d : d.substring(0, 3))
        .join(', ');
  }

  return reports.map((report) {
    final DateTime? displayDate = report.addedDate ?? report.joinedDate;
    return [
      report.serialNo?.toString() ?? '-',
      displayDate != null
          ? DateFormat('dd-MM-yyyy').format(displayDate.toLocal())
          : '-',
      report.region.trim().isNotEmpty ? report.region.trim() : '-',
      report.route.trim().isNotEmpty ? report.route.trim() : '-',
      report.customerCode.trim().isNotEmpty
          ? report.customerCode.trim()
          : (report.customerId.trim().isNotEmpty
              ? report.customerId.trim()
              : '-'),
      report.customerName.trim().isNotEmpty ? report.customerName.trim() : '-',
      report.customerPhone.trim().isNotEmpty
          ? report.customerPhone.trim()
          : '-',
      report.location.trim().isNotEmpty ? report.location.trim() : '-',
      report.buildingName.trim().isNotEmpty ? report.buildingName.trim() : '-',
      report.buildingNumber.trim().isNotEmpty
          ? report.buildingNumber.trim()
          : '-',
      report.floor.trim().isNotEmpty ? report.floor.trim() : '-',
      report.roomNumber.trim().isNotEmpty ? report.roomNumber.trim() : '-',
      formatServiceDays(report.serviceDay),
      report.addedByName.trim().isNotEmpty ? report.addedByName.trim() : '-',
      report.addedType.trim().isNotEmpty ? report.addedType.trim() : '-',
      CustomerReportModel.formatProductsAndCoupons(report),
    ];
  }).toList();
}

class PaginationCustomerWidget extends StatelessWidget {
  final ReportFilterModel? appliedFilters;
  final String? regionQuery;
  const PaginationCustomerWidget({super.key, this.appliedFilters, this.regionQuery});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.customersDocCount,
          pageSize: provider.customersPageSize,
          currentPageIndex: provider.customersCurrentPageIndex,
          isLoading: provider.isLoadingCustomers,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchCustomersReportAtPage(
              pageIndex,
              fromWhere: "Existing",
              fromPetBottle:
                  appliedFilters?.isPetBottleCustomer == true ? "Yes" : null,
              fromPetBottleFoc: appliedFilters?.isPetBottleFoc == true
                  ? (appliedFilters?.petBottleFocQty ?? "All")
                  : null,
              foc: appliedFilters?.isFoc == true
                  ? (appliedFilters?.focQty ?? "FOC")
                  : null,
              mFoc: appliedFilters?.isMfoc == true
                  ? (appliedFilters?.mfocQty ?? "MFOC")
                  : null,
              routeNumber: appliedFilters?.route,
              serviceDayQuery: appliedFilters?.serviceDay,
              regionQuery: regionQuery ?? appliedFilters?.region,
              dsrBottlesQuery: appliedFilters?.dsrBottles,
              queryText: provider.searchControllerforCustomerReport.text,
              fromDate: appliedFilters?.dateRange?.start,
              toDate: appliedFilters?.dateRange?.end,
              statusQuery: provider.selectedCustomerStatus,
              customerTypeQuery: appliedFilters?.customerType,
              salesExecutiveQuery: appliedFilters?.staff,
              productQuery: appliedFilters?.product,
              staffTypeQuery: appliedFilters?.staffType,
            );
          },
          onPreviousPage: () {
            provider.fetchCustomersReportAtPage(
              provider.customersCurrentPageIndex - 1,
              fromWhere: "Existing",
              fromPetBottle:
                  appliedFilters?.isPetBottleCustomer == true ? "Yes" : null,
              fromPetBottleFoc: appliedFilters?.isPetBottleFoc == true
                  ? (appliedFilters?.petBottleFocQty ?? "All")
                  : null,
              foc: appliedFilters?.isFoc == true
                  ? (appliedFilters?.focQty ?? "FOC")
                  : null,
              mFoc: appliedFilters?.isMfoc == true
                  ? (appliedFilters?.mfocQty ?? "MFOC")
                  : null,
              routeNumber: appliedFilters?.route,
              serviceDayQuery: appliedFilters?.serviceDay,
              regionQuery: regionQuery ?? appliedFilters?.region,
              dsrBottlesQuery: appliedFilters?.dsrBottles,
              queryText: provider.searchControllerforCustomerReport.text,
              fromDate: appliedFilters?.dateRange?.start,
              toDate: appliedFilters?.dateRange?.end,
              statusQuery: provider.selectedCustomerStatus,
              customerTypeQuery: appliedFilters?.customerType,
              salesExecutiveQuery: appliedFilters?.staff,
              productQuery: appliedFilters?.product,
              staffTypeQuery: appliedFilters?.staffType,
            );
          },
          onNextPage: (callType) {
            provider.fetchCustomersReportAtPage(
              provider.customersCurrentPageIndex + 1,
              fromWhere: "Existing",
              fromPetBottle:
                  appliedFilters?.isPetBottleCustomer == true ? "Yes" : null,
              fromPetBottleFoc: appliedFilters?.isPetBottleFoc == true
                  ? (appliedFilters?.petBottleFocQty ?? "All")
                  : null,
              foc: appliedFilters?.isFoc == true
                  ? (appliedFilters?.focQty ?? "FOC")
                  : null,
              mFoc: appliedFilters?.isMfoc == true
                  ? (appliedFilters?.mfocQty ?? "MFOC")
                  : null,
              routeNumber: appliedFilters?.route,
              serviceDayQuery: appliedFilters?.serviceDay,
              regionQuery: regionQuery ?? appliedFilters?.region,
              dsrBottlesQuery: appliedFilters?.dsrBottles,
              queryText: provider.searchControllerforCustomerReport.text,
              fromDate: appliedFilters?.dateRange?.start,
              toDate: appliedFilters?.dateRange?.end,
              statusQuery: provider.selectedCustomerStatus,
              customerTypeQuery: appliedFilters?.customerType,
              salesExecutiveQuery: appliedFilters?.staff,
              productQuery: appliedFilters?.product,
              staffTypeQuery: appliedFilters?.staffType,
            );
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
