import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Customer Care (Web)/modalClass/modals.dart';

class ServiceReportScreen extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const ServiceReportScreen({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<ServiceReportScreen> createState() => _ServiceReportScreenState();
}

class _ServiceReportScreenState extends State<ServiceReportScreen> {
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

    adminPro.fetchServiceReportFromBigQuery(
      page: page,
      pageSize: rowsPerPage,
      queryText: searchController.text.trim(),
      regionQuery: effectiveRegion,
      routeQuery: appliedFilters?.route,
      customerTypeQuery: appliedFilters?.customerType,
      staffType: appliedFilters?.staffType,
      staffName: appliedFilters?.staff,
      technicianName: appliedFilters?.technicianName,
      complaintType: appliedFilters?.complaintType,
      serviceStatus: appliedFilters?.serviceStatus,
      coolerCategory: appliedFilters?.coolerCategory,
      standbyStatus: appliedFilters?.standbyStatus,
      productName: appliedFilters?.product,
      location: appliedFilters?.location,
      buildingName: appliedFilters?.buildingName,
      buildingNumber: appliedFilters?.buildingNumber,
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

    final staffNames = adminPro.serviceReportListBigQuery
        .map((e) => e.salesMan.trim())
        .where((name) => name.isNotEmpty)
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
          showDate: true,
          showRoute: true,
          showCustomerType: true,
          showStaffType: true,
          showStaff: true,
          showComplaintType: true,
          showServiceStatus: true,
          showCoolerCategory: true,
          showStandbyStatus: true,
          showProduct: true,
          showLocation: true,
          showBuildingDetails: true,
          showServiceDay: false,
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
          onLoadRoutesByRegion: (region) {
            return adminPro.fetchRoutesByRegionFromFirestore(
              region ?? (appliedFilters?.region ?? effectiveRegion),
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
          onGetStaffsByRegionRouteAndType: (region, route, type) {
            return adminPro.getStaffsByRegionAndType(
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
              type,
              route: route,
            );
          },
          onGetStaffsByRegionAndType: (region, type) {
            return adminPro.getStaffsByRegionAndType(
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
              type,
            );
          },
          regions: isBranchManager
              ? adminPro.bmRegionNames
              : adminPro.regionListForRepost,
          customerTypes: const [
            'Residence Customer',
            'Corporate customer',
            'Watchman',
            'Shop',
            'Credit Customer',
            'One - time Customer',
          ],
          staffTypes: const [
            'SALESMAN',
            'SALES EXECUTIVE',
            'DRIVER',
            'CUSTOMER CARE',
            'TECHNICIAN',
          ],
          complaintTypes: const [
            'Cooler Not Working',
            'Cooler Leakage',
            'Cooler Smell / Taste Issue',
            'Dispenser Cleaning',
            'Cooler Damage',
            'No Cooling',
            'No Heating',
            'Tap Broken',
            'Overheating',
            'Short Circuit',
            'Maintenance',
            'General Service',
            'Others',
          ],
          serviceStatuses: const [
            'PENDING',
            'ACCEPTED',
            'PICKED_UP',
            'SERVICE_PENDING',
            'IN_PROGRESS',
            'POSTPONED',
            'SERVICED',
            'RETURNED',
            'DAMAGE',
            'COMPLETED',
            'CANCELLED',
            'Rescheduled',
          ],
          coolerCategories: const [
            'Hot & Cold Dispenser',
            'Table Top Dispenser',
            'Bottom Loading Dispenser',
            'Manual Pump',
            'Electric Pump',
            'Accessories',
            'Water Cooler',
            'Dispenser',
          ],
          standbyStatuses: const [
            'Standby Provided',
            'RETURN_PRODUCT_STANDBY',
            'Standby Returned',
            'No Standby',
          ],
          staffs: staffNames,
          products: adminPro.existingCustomersProductList,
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

  void _exportExcel() {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    DateTime? fromDate = appliedFilters?.dateRange?.start;
    DateTime? toDate = appliedFilters?.dateRange?.end;

    adminPro.downloadServiceReportBigQueryAsExcel(
      queryText: searchController.text.trim(),
      regionQuery: effectiveRegion,
      routeQuery: appliedFilters?.route,
      customerTypeQuery: appliedFilters?.customerType,
      staffType: appliedFilters?.staffType,
      staffName: appliedFilters?.staff,
      technicianName: appliedFilters?.technicianName,
      complaintType: appliedFilters?.complaintType,
      serviceStatus: appliedFilters?.serviceStatus,
      coolerCategory: appliedFilters?.coolerCategory,
      standbyStatus: appliedFilters?.standbyStatus,
      productName: appliedFilters?.product,
      location: appliedFilters?.location,
      buildingName: appliedFilters?.buildingName,
      buildingNumber: appliedFilters?.buildingNumber,
      fromDate: fromDate,
      toDate: toDate,
    );
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<DashboardScreenProviderForAdmin>(context);
    final adminPro = Provider.of<AdminProvider>(context);

    final totalPages = adminPro.serviceRequestTotalPages > 0
        ? adminPro.serviceRequestTotalPages
        : 1;
    final currentPg = (adminPro.serviceRequestCurrentPageIndex + 1).clamp(1, totalPages);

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
                    title: 'Service Report',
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
                                hintText: 'Search here...',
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
                                            (appliedFilters!.dateRange != null &&
                                                !DateUtils.isSameDay(
                                                    appliedFilters!.dateRange!.start,
                                                    _getTodayDefaultFilter().dateRange!.start)) ||
                                            appliedFilters!.route != null ||
                                            appliedFilters!.location != null ||
                                            appliedFilters!.staff != null ||
                                            appliedFilters!.product != null ||
                                            appliedFilters!.customerType != null ||
                                            appliedFilters!.staffType != null ||
                                            appliedFilters!.complaintType != null ||
                                            appliedFilters!.serviceStatus != null ||
                                            appliedFilters!.coolerCategory != null ||
                                            appliedFilters!.standbyStatus != null ||
                                            appliedFilters!.buildingName != null ||
                                            appliedFilters!.buildingNumber != null))
                                    : (appliedFilters != null &&
                                        (appliedFilters!.region != null ||
                                            (appliedFilters!.dateRange != null &&
                                                !DateUtils.isSameDay(
                                                    appliedFilters!.dateRange!.start,
                                                    _getTodayDefaultFilter().dateRange!.start)) ||
                                            appliedFilters!.route != null ||
                                            appliedFilters!.location != null ||
                                            appliedFilters!.staff != null ||
                                            appliedFilters!.product != null ||
                                            appliedFilters!.customerType != null ||
                                            appliedFilters!.staffType != null ||
                                            appliedFilters!.complaintType != null ||
                                            appliedFilters!.serviceStatus != null ||
                                            appliedFilters!.coolerCategory != null ||
                                            appliedFilters!.standbyStatus != null ||
                                            appliedFilters!.buildingName != null ||
                                            appliedFilters!.buildingNumber != null)),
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
                                    isLoading: adminProvider.isDownloadingServiceReport,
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

                          // SERVICE REPORT DATA TABLE
                          Expanded(
                            child: _buildServiceDataTable(
                              adminPro.serviceReportListBigQuery,
                              adminPro.isLoadingServiceRequest,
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

  Widget _buildServiceDataTable(
    List<ServiceRequestModel> rows,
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

    final DateFormat fmt = DateFormat('dd/MM/yyyy');

    final columns = [
      'SL',
      'Product',
      'Serial No',
      'Product Type',
      'Complaint',
      'Complaint Brief',
      'Customer Name',
      'Customer ID',
      'Region',
      'Route',
      'Salesman',
      'Technician',
      'Pickup Date',
      'Pending Date',
      'Postponed Date',
      'Returned Date',
      'Serviced Date',
      'Damage Date',
      'Damage Reason',
      'Spare Parts',
      'Service Amount',
    ];

    final List<double> colWidths = [
      60,  // SL
      180, // Product
      120, // Serial No
      140, // Product Type
      160, // Complaint
      200, // Complaint Brief
      180, // Customer Name
      140, // Customer ID
      120, // Region
      100, // Route
      150, // Salesman
      150, // Technician
      120, // Pickup Date
      120, // Pending Date
      120, // Postponed Date
      120, // Returned Date
      120, // Serviced Date
      120, // Damage Date
      160, // Damage Reason
      200, // Spare Parts
      130, // Service Amount
    ];

    final double totalWidth = colWidths.fold(0.0, (a, b) => a + b) + (columns.length * 20);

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
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      decoration: BoxDecoration(
                        border: Border(
                          right: const BorderSide(color: Colors.white, width: 1.5),
                          left: index == 0
                              ? const BorderSide(color: Colors.white, width: 1.5)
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
                    final req = rows[index];
                    final rowColor = index.isEven ? Colors.white : const Color(0xFFF9F9F9);

                    final spareParts = req.spareParts.isEmpty
                        ? '-'
                        : req.spareParts
                            .map((p) => '${p.productName} x${p.requestedQuantity}')
                            .join(', ');

                    final List<String> cellValues = [
                      req.serialNumber?.toString() ?? '${index + 1}',
                      req.products['PRODUCT_NAME'] ?? '',
                      req.productSerialNumber ?? req.products['SERIAL_NUMBER'] ?? '-',
                      req.products['SALE_TYPE'] ?? '',
                      req.complaint,
                      req.complaintBrief,
                      req.customerName,
                      req.customerId,
                      req.region,
                      req.route,
                      req.salesMan,
                      req.technicianName ?? '-',
                      _formatDate(req.pickupDate, fmt),
                      _formatDate(req.pendingDate, fmt),
                      _formatDate(req.postponedDate, fmt),
                      _formatDate(req.returnedDate, fmt),
                      _formatDate(req.servicedDate, fmt),
                      _formatDate(req.damageDate, fmt),
                      req.damageReason ?? '-',
                      spareParts,
                      req.serviceAmount ?? '-',
                    ];

                    return IntrinsicHeight(
                      child: Container(
                        decoration: BoxDecoration(
                          color: rowColor,
                          border: Border(
                            bottom: BorderSide(color: Colors.grey.shade200, width: 1),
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
                                maxLines: 2,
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
          left: index == 0 ? const BorderSide(color: Colors.white, width: 1.5) : BorderSide.none,
        ),
      ),
      alignment: Alignment.centerLeft,
      child: child,
    );
  }

  static String _formatDate(DateTime? date, DateFormat fmt) {
    return date != null ? fmt.format(date) : '-';
  }
}
