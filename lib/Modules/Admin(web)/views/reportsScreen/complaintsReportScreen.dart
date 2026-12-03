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

class ComplaintsReportScreen extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const ComplaintsReportScreen({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<ComplaintsReportScreen> createState() => _ComplaintsReportScreenState();
}

class _ComplaintsReportScreenState extends State<ComplaintsReportScreen> {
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

    adminPro.fetchComplaintReportFromBigQuery(
      page: page,
      pageSize: rowsPerPage,
      queryText: searchController.text.trim(),
      regionQuery: effectiveRegion,
      routeQuery: appliedFilters?.route,
      customerTypeQuery: appliedFilters?.customerType,
      staffType: appliedFilters?.staffType,
      staffName: appliedFilters?.staff,
      complaintType: appliedFilters?.complaintType,
      serviceStatus: appliedFilters?.serviceStatus,
      location: appliedFilters?.location,
      buildingName: appliedFilters?.buildingName,
      buildingNumber: appliedFilters?.buildingNumber,
      serviceDay: appliedFilters?.serviceDay,
      price: appliedFilters?.price,
      foc: (appliedFilters?.isFoc ?? false)
          ? (appliedFilters?.focQty?.isNotEmpty == true
              ? appliedFilters!.focQty
              : "FOC")
          : null,
      mFoc: (appliedFilters?.isMfoc ?? false)
          ? (appliedFilters?.mfocQty?.isNotEmpty == true
              ? appliedFilters!.mfocQty
              : "MFOC")
          : null,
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

    final staffNames = adminPro.complaintReportListBigQuery
        .expand((e) => e.assignedToStaffName)
        .where((name) => name.trim().isNotEmpty)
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
          showLocation: true,
          showBuildingDetails: true,
          showServiceDay: true,
          showPrice: true,
          showFoc: true,
          showMfoc: true,
          showCoolerCategory: false,
          showStandbyStatus: false,
          showProduct: false,
          showCreatedDate: false,
          showPurchaseDate: false,
          showPetBottleCustomer: false,
          showPetBottleFoc: false,
          showConsumptionBottle: false,
          showDsrBottles: false,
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
            'SUPERVISOR',
            'ADMIN',
          ],
          complaintTypes: const [
            'Quality',
            'Bottle Quality',
            'Water Quality',
            'Service Issue',
            'Salesman Behavior',
            'Rude Behavior',
            'Support Agent',
            'Delivery Problems',
            'Subscription Issues',
            'Issue Not Resolved',
            'Ignored Complaint',
            'Leakage',
            'Overheating',
            'Replacement',
            'Cooler Damage',
            'Dispenser Cleaning',
            'Cooler Not Working',
            'Cooler Leakage',
            'Cooler Smell / Taste Issue',
            'No Cooling',
            'No Heating',
            'Tap Broken',
            'TICKET',
            'MAINTENANCE',
            'General Service',
            'Other',
          ],
          serviceStatuses: const [
            'PENDING',
            'COMPLETED',
            'CANCELLED',
            'RESCHEDULED',
            'ATTENDING',
            'APPROVED',
            'REQUESTED',
            'ACCEPTED',
            'IN_PROGRESS',
            'RESOLVED',
            'CLOSED',
            'REJECTED',
          ],
          staffs: (staffNames.isNotEmpty
              ? staffNames
              : (adminPro.salesExecutiveNames.isNotEmpty
                  ? adminPro.salesExecutiveNames
                  : <String>[]))
            ..sort(),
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

  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<DashboardScreenProviderForAdmin>(context);
    final adminPro = Provider.of<AdminProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Container(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            ReportHeaderWidget(
              title: "Complaints Report",
              isSidebarVisible: sidebarProvider.isReportSidebarVisible,
              onToggleSidebar: () => sidebarProvider.toggleReportSidebarVisibility(),
            ),
            const SizedBox(height: 10),

            // Filter & Search Box
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CustomSearchFieldForReports(
                        controller: searchController,
                        width: 235,
                        hintText: "Search ID, Name, Phone...",
                        onSubmitted: (value) {
                          setState(() => currentPage = 1);
                          _fetchData(page: 0);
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
                                    appliedFilters!.customerType != null ||
                                    appliedFilters!.staffType != null ||
                                    appliedFilters!.staff != null ||
                                    appliedFilters!.complaintType != null ||
                                    appliedFilters!.serviceStatus != null ||
                                    appliedFilters!.location != null ||
                                    appliedFilters!.buildingName != null ||
                                    appliedFilters!.buildingNumber != null ||
                                    appliedFilters!.serviceDay != null ||
                                    appliedFilters!.price != null ||
                                    appliedFilters!.isFoc == true ||
                                    appliedFilters!.isMfoc == true))
                            : (appliedFilters != null &&
                                (appliedFilters!.region != null ||
                                    (appliedFilters!.dateRange != null &&
                                        !DateUtils.isSameDay(
                                            appliedFilters!.dateRange!.start,
                                            _getTodayDefaultFilter().dateRange!.start)) ||
                                    appliedFilters!.route != null ||
                                    appliedFilters!.customerType != null ||
                                    appliedFilters!.staffType != null ||
                                    appliedFilters!.staff != null ||
                                    appliedFilters!.complaintType != null ||
                                    appliedFilters!.serviceStatus != null ||
                                    appliedFilters!.location != null ||
                                    appliedFilters!.buildingName != null ||
                                    appliedFilters!.buildingNumber != null ||
                                    appliedFilters!.serviceDay != null ||
                                    appliedFilters!.price != null ||
                                    appliedFilters!.isFoc == true ||
                                    appliedFilters!.isMfoc == true)),
                      ),
                      const SizedBox(width: 10),
                      ReportSearchButton(
                        onTap: () {
                          setState(() => currentPage = 1);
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
                          setState(() {
                            searchController.clear();
                            appliedFilters = _getTodayDefaultFilter();
                            if (defaultRegion != null) {
                              appliedFilters = appliedFilters?.copyWith(
                                  region: defaultRegion);
                            }
                            currentPage = 1;
                          });
                          _fetchData(page: 0);
                        },
                      ),
                      const SizedBox(width: 10),
                      ExcelDownloadButton(
                        onTap: () {
                          DateTime? fromDate = appliedFilters?.dateRange?.start;
                          DateTime? toDate = appliedFilters?.dateRange?.end;

                          adminPro.downloadComplaintReportBigQueryAsExcel(
                            queryText: searchController.text.trim(),
                            regionQuery: effectiveRegion,
                            routeQuery: appliedFilters?.route,
                            customerTypeQuery: appliedFilters?.customerType,
                            staffType: appliedFilters?.staffType,
                            staffName: appliedFilters?.staff,
                            complaintType: appliedFilters?.complaintType,
                            serviceStatus: appliedFilters?.serviceStatus,
                            location: appliedFilters?.location,
                            buildingName: appliedFilters?.buildingName,
                            buildingNumber: appliedFilters?.buildingNumber,
                            serviceDay: appliedFilters?.serviceDay,
                            price: appliedFilters?.price,
                            foc: (appliedFilters?.isFoc ?? false)
                                ? (appliedFilters?.focQty?.isNotEmpty == true
                                    ? appliedFilters!.focQty
                                    : "FOC")
                                : null,
                            mFoc: (appliedFilters?.isMfoc ?? false)
                                ? (appliedFilters?.mfocQty?.isNotEmpty == true
                                    ? appliedFilters!.mfocQty
                                    : "MFOC")
                                : null,
                            fromDate: fromDate,
                            toDate: toDate,
                          );
                        },
                      ),
                    ],
                  ),
                  ReportAppliedFiltersWidget(
                    appliedFilters: appliedFilters,
                  ),
                ],
              ),
            ),

            // Table Content
            Expanded(
              child: ComplaintsReportTable(
                list: adminPro.complaintReportListBigQuery,
                isLoading: adminPro.isLoadingComplaintReport,
                currentPage: currentPage,
                rowsPerPage: rowsPerPage,
              ),
            ),

            // Bottom Pagination Bar
            ReportPaginationWidget(
              currentPage: currentPage,
              totalPages: adminPro.complaintReportTotalPages,
              rowsPerPage: rowsPerPage,
              onPageChanged: (newPage) {
                setState(() => currentPage = newPage);
                _fetchData(page: newPage - 1);
              },
              onRowsPerPageTap: (details) => _showRowsPerPageMenu(context, details),
            ),
          ],
        ),
      ),
    );
  }
}

class ComplaintsReportTable extends StatelessWidget {
  final List<ComplaintsReportModel> list;
  final bool isLoading;
  final int currentPage;
  final int rowsPerPage;

  const ComplaintsReportTable({
    super.key,
    required this.list,
    required this.isLoading,
    required this.currentPage,
    required this.rowsPerPage,
  });

  @override
  Widget build(BuildContext context) {
    final DateFormat fmt = DateFormat('dd/MM/yyyy');

    if (isLoading) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
        ),
      );
    }

    if (list.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
      );
    }

    final List<String> columns = [
      'SL',
      'Region',
      'Route',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Mobile Number',
      'Ticket Raised Date',
      'Complaint Category',
      'Assigned Staff',
      'Staff Name',
      'Complaint Brief',
      'Status',
    ];

    final List<double> colWidths = [];
    for (var col in columns) {
      if (col == 'SL') {
        colWidths.add(60);
      } else if (col == 'Customer Name' || col == 'Complaint Brief') {
        colWidths.add(200);
      } else if (col == 'Complaint Category' || col == 'Staff Name') {
        colWidths.add(180);
      } else if (col == 'Customer Type' ||
          col == 'Mobile Number' ||
          col == 'Assigned Staff') {
        colWidths.add(150);
      } else {
        colWidths.add(120);
      }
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
              // Header Row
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
                          horizontal: 12, vertical: 16),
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
                        style: _headerStyle,
                      ),
                    );
                  }),
                ),
              ),

              // Data Rows
              Expanded(
                child: ListView.builder(
                  itemCount: list.length,
                  itemExtent: 52,
                  itemBuilder: (context, index) {
                    final req = list[index];
                    final rowColor =
                        index.isEven ? Colors.white : const Color(0xFFF5F5F5);

                    final slNumber =
                        req.serialNumber != 0 ? '${req.serialNumber}' : '${((currentPage - 1) * rowsPerPage) + index + 1}';

                    final List<String> cellValues = [
                      slNumber,
                      req.region,
                      req.routeNumber,
                      req.customerType,
                      req.customerName,
                      req.customerId,
                      req.customerPhone,
                      _formatDate(req.ticketRaisedDate, fmt),
                      req.complaintCategory,
                      req.assignedStaff,
                      req.assignedToStaffName.join(', '),
                      req.complaintBrief,
                      req.status,
                    ];

                    return Container(
                      decoration: BoxDecoration(
                        color: rowColor,
                        border: const Border(
                          bottom: BorderSide(color: Colors.white, width: 1.5),
                        ),
                      ),
                      child: Row(
                        children: List.generate(cellValues.length, (colIndex) {
                          return Container(
                            width: colWidths[colIndex] + 20,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              border: Border(
                                right: const BorderSide(
                                    color: Colors.white, width: 1.5),
                                left: colIndex == 0
                                    ? const BorderSide(
                                        color: Colors.white, width: 1.5)
                                    : BorderSide.none,
                              ),
                            ),
                            alignment: Alignment.centerLeft,
                            child: Text(
                              cellValues[colIndex],
                              style: _cellStyle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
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

  static const TextStyle _headerStyle = TextStyle(
    color: Color(0xFF111111),
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle _cellStyle = TextStyle(
    color: Color(0xFF545454),
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  static String _formatDate(DateTime? date, DateFormat fmt) {
    return date != null ? fmt.format(date) : '';
  }
}
