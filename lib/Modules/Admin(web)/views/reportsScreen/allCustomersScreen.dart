import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';

class AllCustomersScreen extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const AllCustomersScreen({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });
  @override
  State<AllCustomersScreen> createState() => _AllCustomersScreenState();
}

class _AllCustomersScreenState extends State<AllCustomersScreen> {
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
          (adminPro.bmRegionNames.isNotEmpty ? adminPro.bmRegionNames.first : null);
    }
    return null;
  }

  int currentPage = 1;
  int rowsPerPage = 50;

  final List<String> headingsForCustomerConsumption = const [
    'SL NO',
    'Joining Date',
    'Region',
    'Route',
    'Customer Category',
    'Customer Type',
    'Customer Code',
    'Customer Name',
    'Phone Number',
    'Location',
    'Building Name',
    'Building Number',
    'Floor',
    'Room',
    'Customer Price',
    'Service Day',
    'DSR Bottle',
    'MFOC',
    'FOC',
    'Added By Staff Type',
    'Added By Staff',
    'Customer Status',
    'Customer Inhand Products',
  ];

  @override
  void initState() {
    super.initState();
    if (isBranchManager && widget.branchRegion != null && widget.branchRegion!.isNotEmpty) {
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
      adminPro.getRouteDetails();
      if (adminPro.regionListForRepost.length <= 1) {
        adminPro.fetchRegionsFromFirestore();
      }
      adminPro.customersReportList.clear();
      adminPro.filterCustomersReportList.clear();
      adminPro.customersDocCount = 0;
      adminPro.customersTotalPages = 0;
      adminPro.customersCurrentPageIndex = 0;
      adminPro.isLoadingCustomers = false;
    });
  }

  void _fetchData(AdminProvider adminPro, {int page = 0}) {
    adminPro.fetchCustomersReportViaSearchAtPage(
      page: page,
      pageSize: rowsPerPage,
      fromPetBottle: (appliedFilters?.customerType != null &&
                  appliedFilters!.customerType!.toLowerCase().contains('pet')) ||
              appliedFilters?.isPetBottleCustomer == true
          ? "Yes"
          : null,
      fromPetBottleFoc: appliedFilters?.isPetBottleFoc == true
          ? (appliedFilters?.petBottleFocQty ?? "All")
          : null,
      foc: appliedFilters?.isFoc == true
          ? (appliedFilters?.focQty ?? "All")
          : null,
      mFoc: appliedFilters?.isMfoc == true
          ? (appliedFilters?.mfocQty ?? "All")
          : null,
      statusQuery: appliedFilters?.status ?? adminPro.selectedCustomerStatus,
      salesExecutiveQuery: appliedFilters?.addedByStaff,
      routeNumber: appliedFilters?.route,
      customerCategoryQuery: appliedFilters?.customerCategory,
      customerTypeQuery: appliedFilters?.customerType,
      serviceDayQuery: appliedFilters?.serviceDay,
      regionQuery: effectiveRegion,
      queryText: adminPro.searchControllerforCustomerReport.text,
      fromDate: appliedFilters?.dateRange?.start,
      toDate: appliedFilters?.dateRange?.end,
      dsrBottlesQuery: appliedFilters?.dsrBottles,
      staffTypeQuery: appliedFilters?.addedByStaffType,
    );
  }

  Future<void> _openFilterDialog() async {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    if (adminPro.phoneOrderStaffList.isEmpty) {
      await adminPro.fetchStaffForPhoneOrderFilter();
    }
    if (!mounted) return;

    final addedByStaffNames = {
      ...adminPro.phoneOrderStaffList.map((e) => e.staffName.trim()),
      ...adminPro.salesManNames.where((n) => n != 'Salesman' && n != 'All'),
      ...adminPro.salesExecutiveNames
          .where((n) => n != 'Sales Executive' && n != 'All'),
    }.where((name) => name.isNotEmpty).toList()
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
          showDate: true,
          showRegion: true,
          showRoute: true,
          showCustomerCategory: true,
          showCustomerType: true,
          showStatus: true,
          showStaffType: false,
          showStaff: false,
          showAddedByStaffType: true,
          showAddedByStaff: true,
          showServiceDay: true,
          showProduct: false,
          showBuildingDetails: false,
          showCreatedDate: false,
          showPurchaseDate: false,
          showOthers: true,
          showFoc: true,
          showMfoc: true,
          showConsumptionBottle: false,
          showDsrBottles: true,
          showPrice: false,
          showPetBottleCustomer: true,
          showPetBottleFoc: true,
          regions: isBranchManager
              ? adminPro.bmRegionNames
              : adminPro.regionListForRepost,
          routes: adminPro.getRoutesByRegion(context, (appliedFilters?.region ?? effectiveRegion) ?? 'Region'),
          onGetRoutesByRegion: (region) {
            return adminPro.getRoutesByRegion(
                context, region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region');
          },
          onGetAddedByStaffsByRegionRouteAndType: (region, route, type) {
            return adminPro.getStaffsByRegionAndType(
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
              type,
              route: route,
            );
          },
          onGetAddedByStaffsByRegionAndType: (region, type) {
            return adminPro.getStaffsByRegionAndType(
                region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region', type);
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
          customerCategories: const [
            'Residence Customer',
            'Corporate Customer',
            'Camp Customer',
            'Watchman',
            'Shop',
          ],
          customerTypes: const [
            'One Time',
            'Credit Customer',
            'Pet Bottle Customer',
          ],
          statuses: const [
            'On Vacation',
            'Active',
            'Inactive',
            'Cancelled',
          ],
          addedByStaffTypes: const [
            'Sales Man',
            'Sales Executive',
            'Driver',
            'Customer Care',
          ],
          addedByStaffs: addedByStaffNames,
          addedByStaffHeading: 'Added By Staff',
          addedByStaffHintText: 'Select Added By Staff',
        );
      },
    );

    if (result != null) {
      setState(() {
        appliedFilters = result;
        currentPage = 1;
      });
      _fetchData(adminPro, page: 0);
    }
  }

  void _onSearch() {
    setState(() {
      currentPage = 1;
    });
    final adminPro = Provider.of<AdminProvider>(context, listen: false);
    _fetchData(adminPro, page: 0);
  }

  void _onRefresh() {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);
    setState(() {
      final defaultRegion = isBranchManager
          ? (widget.branchRegion ??
              (adminPro.bmRegionNames.isNotEmpty ? adminPro.bmRegionNames.first : null))
          : null;
      appliedFilters = defaultRegion != null
          ? ReportFilterModel(region: defaultRegion)
          : null;
      currentPage = 1;
      adminPro.searchControllerforCustomerReport.clear();
    });
    adminPro.refreshCustomerReport();
    _fetchData(adminPro, page: 0);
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
      if (!mounted) return;
      if (newValue != null && newValue != rowsPerPage) {
        setState(() {
          rowsPerPage = newValue;
          currentPage = 1;
        });
        final adminPro = Provider.of<AdminProvider>(this.context, listen: false);
        _fetchData(adminPro, page: 0);
      }
    });
  }

  Widget _buildPaginationRow(AdminProvider adminPro) {
    final int totalPages = adminPro.customersTotalPages > 0
        ? adminPro.customersTotalPages
        : (adminPro.customersDocCount / rowsPerPage).ceil().clamp(1, 1 << 31);
    final int currentPg =
        (adminPro.customersCurrentPageIndex + 1).clamp(1, totalPages);

    return ReportPaginationWidget(
      currentPage: currentPg,
      totalPages: totalPages,
      rowsPerPage: rowsPerPage,
      onPageChanged: (page) {
        setState(() {
          currentPage = page;
        });
        _fetchData(adminPro, page: page - 1);
      },
      onRowsPerPageTap: (details) {
        _showRowsPerPageMenu(context, details);
      },
    );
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
                  // HEADERm
                  ReportHeaderWidget(
                    title: 'All Customers Report',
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
                                                appliedFilters!.addedByStaff != null ||
                                                appliedFilters!.customerCategory != null ||
                                                appliedFilters!.customerType != null ||
                                                appliedFilters!.status != null ||
                                                appliedFilters!.addedByStaffType != null ||
                                                appliedFilters!.dateRange != null ||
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
                                         .downloadAllCustomersReportBigQueryAsExcel(
                                       fromPetBottle: (appliedFilters?.customerType != null &&
                                                   appliedFilters!.customerType!.toLowerCase().contains('pet')) ||
                                               appliedFilters?.isPetBottleCustomer == true
                                           ? "Yes"
                                           : null,
                                       fromPetBottleFoc:
                                           appliedFilters?.isPetBottleFoc == true
                                               ? (appliedFilters
                                                       ?.petBottleFocQty ??
                                                   "All")
                                               : null,
                                       foc: appliedFilters?.isFoc == true
                                           ? (appliedFilters?.focQty ?? "All")
                                           : null,
                                       mFoc: appliedFilters?.isMfoc == true
                                           ? (appliedFilters?.mfocQty ?? "All")
                                           : null,
                                       statusQuery: appliedFilters?.status ??
                                            adminPro.selectedCustomerStatus,
                                       salesExecutiveQuery:
                                           appliedFilters?.addedByStaff,
                                       routeNumber: appliedFilters?.route,
                                       customerCategoryQuery:
                                           appliedFilters?.customerCategory,
                                       customerTypeQuery:
                                           appliedFilters?.customerType,
                                       serviceDayQuery:
                                           appliedFilters?.serviceDay,
                                       regionQuery: effectiveRegion,
                                       queryText: adminPro
                                           .searchControllerforCustomerReport
                                           .text,
                                      fromDate:
                                          appliedFilters?.dateRange?.start,
                                      toDate: appliedFilters?.dateRange?.end,
                                      dsrBottlesQuery:
                                          appliedFilters?.dsrBottles,
                                      staffTypeQuery:
                                          appliedFilters?.addedByStaffType,
                                    ),
                                  ),
                                ],
                              ),

                              // APPLIED FILTER PILLS
                              ReportAppliedFiltersWidget(
                                appliedFilters: appliedFilters,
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
                                ),
                              ),

                              const SizedBox(height: 10),

                              // PAGINATION
                              _buildPaginationRow(adminPro),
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
  ) {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    if (adminPro.isLoadingCustomers) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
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
      60, // SL NO
      120, // Joining Date
      120, // Region
      100, // Route
      150, // Customer Category
      140, // Customer Type
      130, // Customer Code
      200, // Customer Name
      130, // Phone Number
      220, // Location
      150, // Building Name
      130, // Building Number
      80, // Floor
      100, // Room
      120, // Customer Price
      120, // Service Day
      100, // DSR Bottle
      80, // MFOC
      80, // FOC
      150, // Added By Staff Type
      160, // Added By Staff
      130, // Customer Status
      250, // Customer Inhand Products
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

String formatProductsAndCoupons(CustomerReportModel report) {
  return CustomerReportModel.formatProductsAndCoupons(report);
}



String getCustomerStatusDisplay(CustomerReportModel report) {
  final status = report.customerStatus.trim();
  final upper = status.toUpperCase();
  if (upper == 'CANCEL' || upper == 'CANCELLED') return 'Cancelled';

  final vac = report.vacationStatus.trim().toUpperCase();
  if (upper == 'VACATION' ||
      vac == 'YES' ||
      vac == 'ON VACATION' ||
      vac == 'ON_VACATION' ||
      vac == 'VACATION') {
    return 'On Vacation';
  }

  if (upper == 'INACTIVE') return 'Inactive';
  if (upper == 'ACTIVE') return 'Active';
  if (status.isEmpty) return 'Active';
  return status;
}

String getCustomerTypeDisplay(CustomerReportModel report) {
  List<String> types = [];
  if (report.oneTimeCustomer.trim().toUpperCase() == 'YES') {
    types.add('One Time');
  }
  if (report.creditCustomer.trim().toUpperCase() == 'YES') {
    types.add('Credit');
  }
  if (report.petBottleCustomer.trim().toUpperCase() == 'YES') {
    types.add('PET Bottle');
  }
  if (types.isNotEmpty) {
    return types.join(', ');
  }
  final cat = report.customerCategory.trim();
  final catLower = cat.toLowerCase();
  if (catLower.contains('one time') || catLower.contains('one - time')) return 'One Time';
  if (catLower.contains('credit')) return 'Credit';
  if (catLower.contains('pet')) return 'PET Bottle';

  return '-';
}

List<List<String>> convertCustomerReportToRows(
  List<CustomerReportModel> reports,
) {
  return reports.map((report) {
    return [
      report.serialNo?.toString() ?? '-',
      report.joinedDate != null
          ? DateFormat('dd-MM-yyyy').format(report.joinedDate!.toLocal())
          : '-',
      report.region,
      report.route,
      report.customerCategory.isNotEmpty ? report.customerCategory : '-',
      getCustomerTypeDisplay(report),
      report.customerCode.trim().isNotEmpty
          ? report.customerCode.trim()
          : report.customerId,
      report.customerName,
      report.customerPhone,
      report.location,
      report.buildingName,
      report.buildingNumber,
      report.floor,
      report.roomNumber,
      report.customerPrice > 0 ? report.customerPrice.toStringAsFixed(2) : '0',
      report.serviceDay.join(', '),
      report.dsrBottles.toString(),
      report.mFoc.toString(),
      report.foc.toString(),
      report.addedType.trim().isNotEmpty ? report.addedType.trim() : '-',
      report.addedByName.isNotEmpty ? report.addedByName : '-',
      getCustomerStatusDisplay(report),
      formatProductsAndCoupons(report),
    ];
  }).toList();
}



class CustomAutocompleteStaffReport extends StatefulWidget {
  final String initialValue;
  final List<String> options;
  final ValueChanged<String>? onChanged;

  const CustomAutocompleteStaffReport({
    super.key,
    required this.initialValue,
    required this.options,
    this.onChanged,
  });

  @override
  State<CustomAutocompleteStaffReport> createState() =>
      _CustomAutocompleteStaffReportState();
}

class _CustomAutocompleteStaffReportState
    extends State<CustomAutocompleteStaffReport> {
  TextEditingController? _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void didUpdateWidget(covariant CustomAutocompleteStaffReport oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      _controller?.text = widget.initialValue;
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    _controller = null;
    super.dispose();
  }

  String _getValidDropdownValue(
      List<String> list, String value, String fallback) {
    return list.contains(value) ? value : fallback;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, dropdownProvider, child) {
        final options = widget.options;

        final validInitialValue = _getValidDropdownValue(
          options,
          dropdownProvider.selectedValueforreport,
          widget.initialValue,
        );

        return Autocomplete<String>(
          optionsMaxHeight: 200,
          initialValue: TextEditingValue(text: validInitialValue),
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (textEditingValue.text.isEmpty) {
              return options;
            }
            return options.where((String option) {
              return option
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase());
            });
          },
          onSelected: (String selection) {
            setState(() {
              _controller?.text = selection;
            });
            dropdownProvider.updateSelectedValue(selection);
            if (widget.onChanged != null) widget.onChanged!(selection);
          },
          fieldViewBuilder:
              (context, controller, focusNode, onEditingComplete) {
            controller.text = _controller?.text ?? '';

            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25.79),
                color: clFFFFFF,
                border: Border.all(
                  width: 0.86,
                  color: const Color(0xff9b9b9b),
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xff0C0C0D).withValues(alpha: 0.05),
                    spreadRadius: -1,
                    blurRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                  BoxShadow(
                    color: const Color(0xff0C0C0D).withValues(alpha: 0.10),
                    spreadRadius: -1,
                    blurRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                onChanged: widget.onChanged,
                style: GoogleFonts.poppins(
                  fontSize: 12.04,
                  fontWeight: FontWeight.w400,
                  color: black1111,
                ),
                decoration: InputDecoration(
                  suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
                  suffixIconConstraints:
                      const BoxConstraints(minWidth: 30, minHeight: 24),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  hintText: 'Select Staff',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 12.04,
                    fontWeight: FontWeight.w400,
                    color: black1111,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none),
                ),
              ),
            );
          },
          optionsViewBuilder: (context, onSelected, options) => Align(
            alignment: Alignment.topLeft,
            child: Material(
              borderRadius: BorderRadius.circular(25.79),
              elevation: 3,
              child: Container(
                width: 220,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25.79),
                ),
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  itemCount: options.length,
                  itemBuilder: (BuildContext context, int index) {
                    final String option = options.elementAt(index);
                    return InkWell(
                      onTap: () => onSelected(option),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 12.0),
                        child: Text(
                          option,
                          style: GoogleFonts.poppins(
                            fontSize: 12.04,
                            fontWeight: FontWeight.w400,
                            color: black1111,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class CustomAutocompleteCustomerReport extends StatefulWidget {
  final String initialValue;
  final List<String> options;
  final ValueChanged<String>? onChanged;

  const CustomAutocompleteCustomerReport({
    super.key,
    required this.initialValue,
    required this.options,
    this.onChanged,
  });

  @override
  State<CustomAutocompleteCustomerReport> createState() =>
      _CustomAutocompleteCustomerReportState();
}

class _CustomAutocompleteCustomerReportState
    extends State<CustomAutocompleteCustomerReport> {
  TextEditingController? _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void didUpdateWidget(covariant CustomAutocompleteCustomerReport oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      _controller?.text = widget.initialValue;
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    _controller = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, dropdownProvider, child) {
        final options = widget.options;

        return Autocomplete<String>(
          optionsMaxHeight: 200,
          initialValue: TextEditingValue(text: widget.initialValue),
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (textEditingValue.text.isEmpty) {
              return options;
            }
            return options.where((String option) {
              return option
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase());
            });
          },
          onSelected: (String selection) {
            setState(() {
              _controller?.text = selection;
            });
            if (widget.onChanged != null) widget.onChanged!(selection);
          },
          fieldViewBuilder:
              (context, controller, focusNode, onEditingComplete) {
            controller.text = _controller?.text ?? '';

            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25.79),
                color: clFFFFFF,
                border: Border.all(
                  width: 0.86,
                  color: const Color(0xff9b9b9b),
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xff0C0C0D).withValues(alpha: 0.05),
                    spreadRadius: -1,
                    blurRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                  BoxShadow(
                    color: const Color(0xff0C0C0D).withValues(alpha: 0.10),
                    spreadRadius: -1,
                    blurRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                style: GoogleFonts.poppins(
                  fontSize: 12.04,
                  fontWeight: FontWeight.w400,
                  color: black1111,
                ),
                decoration: InputDecoration(
                  suffixIcon: _controller?.text.isNotEmpty == true
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () {
                            setState(() {
                              _controller?.clear();
                              controller.clear();
                            });
                            if (widget.onChanged != null) widget.onChanged!('');
                          },
                        )
                      : const Icon(Icons.keyboard_arrow_down_rounded),
                  suffixIconConstraints:
                      const BoxConstraints(minWidth: 30, minHeight: 24),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  hintText: 'Select staff',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 12.04,
                    fontWeight: FontWeight.w400,
                    color: black1111,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none),
                ),
              ),
            );
          },
          optionsViewBuilder: (context, onSelected, options) => Align(
            alignment: Alignment.topLeft,
            child: Material(
              borderRadius: BorderRadius.circular(25.79),
              elevation: 3,
              child: Container(
                width: 220,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25.79),
                ),
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  itemCount: options.length,
                  itemBuilder: (BuildContext context, int index) {
                    final String option = options.elementAt(index);
                    return InkWell(
                      onTap: () => onSelected(option),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 12.0),
                        child: Text(
                          option,
                          style: GoogleFonts.poppins(
                            fontSize: 12.04,
                            fontWeight: FontWeight.w400,
                            color: black1111,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
