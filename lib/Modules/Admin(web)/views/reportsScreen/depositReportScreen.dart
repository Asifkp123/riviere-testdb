import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Customer Care (Web)/modalClass/modals.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class DepositReportScreen extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const DepositReportScreen({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<DepositReportScreen> createState() => _DepositReportScreenState();
}

class _DepositReportScreenState extends State<DepositReportScreen> {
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

  final List<String> headingsForDepositReport = const [
    'Region',
    'Route',
    'Deposit Amount',
    'Quantity',
    'Customer Type',
    'Customer Name',
    'Customer ID',
    'Phone Number',
    'Service Day',
    'DSR Bottles',
    'Building Name',
    'Building Number',
    'Floor',
    'Room Number',
    'Active Date',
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
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    DateTime? fromDate = appliedFilters?.dateRange?.start;
    DateTime? toDate = appliedFilters?.dateRange?.end;

    adminPro.fetchDepositReportFromBigQuery(
      page: page,
      pageSize: rowsPerPage,
      queryText: searchController.text.trim(),
      regionQuery: effectiveRegion,
      routeQuery: appliedFilters?.route,
      customerCategoryQuery: appliedFilters?.customerCategory,
      customerTypeQuery: appliedFilters?.customerType,
      serviceDay: appliedFilters?.serviceDay,
      buildingName: appliedFilters?.buildingName,
      buildingNumber: appliedFilters?.buildingNumber,
      staffType: appliedFilters?.staffType,
      staffName: appliedFilters?.staff,
      location: appliedFilters?.location,
      fromDate: fromDate,
      toDate: toDate,
    );
  }

  void _openFilterDialog(
    BuildContext context,
    AdminProvider adminPro,
  ) async {
    final result = await showDialog<ReportFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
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
          showServiceDay: true,
          showBuildingDetails: true,
          showStaffType: true,
          showStaff: true,
          showLocation: true,
          showProduct: false,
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
          routes: adminPro.getRoutesByRegion(
              context, (appliedFilters?.region ?? effectiveRegion) ?? 'Region'),
          onGetRoutesByRegion: (region) {
            return adminPro.getRoutesByRegion(
                context, region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region');
          },
          customerCategories: const [
            'Residence Customer',
            'Corporate customer',
            'Camp Customer',
            'Watchman',
            'Shop',
          ],
          customerTypes: const [
            'Credit Customer',
          ],
          serviceDays: const [
            'Monday',
            'Tuesday',
            'Wednesday',
            'Thursday',
            'Saturday',
            'Sunday',
          ],
          staffTypes: const [
            'Sales Man',
            'Sales Executive',
            'Driver',
            'Customer Care',
          ],
          onGetStaffsByRegionAndType: (region, staffType) {
            return adminPro.getStaffsByRegionAndType(
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
              staffType,
            );
          },
          onGetStaffsByRegionRouteAndType: (region, route, staffType) {
            return adminPro.getStaffsByRegionAndType(
              region ?? (appliedFilters?.region ?? effectiveRegion) ?? 'Region',
              staffType,
              route: route,
            );
          },
          staffs: adminPro.staffList
              .map((e) => e.staffName)
              .where((name) => name.isNotEmpty)
              .toSet()
              .toList()
            ..sort(),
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
          buildingNames: adminPro.depositReportBuildingNameList,
          buildingNumbers: adminPro.depositReportBuildingNumberList,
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
      items: [10, 20, 50, 100].map((int value) {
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

    adminPro.downloadDepositReportExcelBigQuery(
      queryText: searchController.text.trim(),
      regionQuery: effectiveRegion,
      routeQuery: appliedFilters?.route,
      customerCategoryQuery: appliedFilters?.customerCategory,
      customerTypeQuery: appliedFilters?.customerType,
      serviceDay: appliedFilters?.serviceDay,
      staffType: appliedFilters?.staffType,
      staffName: appliedFilters?.staff,
      location: appliedFilters?.location,
      buildingName: appliedFilters?.buildingName,
      buildingNumber: appliedFilters?.buildingNumber,
      fromDate: fromDate,
      toDate: toDate,
    );
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Consumer<AdminProvider>(
        builder: (context, adminPro, child) {
          final currentPg = adminPro.depositReportCurrentPageIndex + 1;
          final totalPages = adminPro.depositReportTotalPages < 1
              ? 1
              : adminPro.depositReportTotalPages;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header section
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 2,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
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
                                ),
                              ),
                            ),
                          )
                        : const SizedBox(),
                    const SizedBox(width: 16),
                    Text_Widget(
                      text: "Deposit Report",
                      fontSize: 18,
                      fontweight: wt500,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // Search & Filter Box
              Container(
                color: clFFFFFF,
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CustomSearchFieldForReports(
                          controller: searchController,
                          width: 235,
                          onChanged: (value) {},
                        ),
                        const SizedBox(width: 10),
                        ReportFilterButton(
                          onTap: () => _openFilterDialog(context, adminPro),
                          hasActiveFilters: isBranchManager
                              ? (appliedFilters != null &&
                                  ((appliedFilters!.region != null &&
                                          appliedFilters!.region !=
                                              (widget.branchRegion ??
                                                  (adminPro.bmRegionNames.isNotEmpty
                                                      ? adminPro.bmRegionNames.first
                                                      : null))) ||
                                      appliedFilters!.route != null ||
                                      appliedFilters!.customerCategory != null ||
                                      appliedFilters!.customerType != null ||
                                      appliedFilters!.serviceDay != null ||
                                      appliedFilters!.buildingName != null ||
                                      appliedFilters!.buildingNumber != null ||
                                      appliedFilters!.staffType != null ||
                                      appliedFilters!.staff != null ||
                                      appliedFilters!.location != null ||
                                      (appliedFilters!.dateRange != null &&
                                          (appliedFilters!.dateRange!.start !=
                                                  _getTodayDefaultFilter().dateRange!.start ||
                                              appliedFilters!.dateRange!.end !=
                                                  _getTodayDefaultFilter().dateRange!.end))))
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
                            adminPro.clearDepositReportModelReports();
                            _fetchData(page: 0);
                          },
                        ),
                        const SizedBox(width: 10),
                        ExcelDownloadButton(
                          isLoading: adminPro.isDownlodeDepositExcel,
                          onTap: _exportExcel,
                        ),
                      ],
                    ),
                    ReportAppliedFiltersWidget(
                      appliedFilters: appliedFilters,
                    ),
                  ],
                ),
              ),

              // Data Table
              Expanded(
                child: Container(
                  color: clFFFFFF,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _buildDataTable(
                    headingsForDepositReport,
                    adminPro.filterDepositReportList,
                    adminPro.isLoadingDepositReport,
                    adminPro.depositReportErrorMessage,
                  ),
                ),
              ),

              // Pagination Row
              Container(
                color: clFFFFFF,
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Center(
                  child: ReportPaginationWidget(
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
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildDataTable(
    List<String> columns,
    List<DepositReportModel> rows,
    bool isLoading,
    String? errorMessage,
  ) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
      );
    }

    if (errorMessage != null && errorMessage.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.cloud_off_rounded, size: 48, color: Colors.redAccent),
            const SizedBox(height: 12),
            Text(
              errorMessage,
              style: const TextStyle(
                color: Colors.red,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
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

    final List<String> allColumns = ['SL', ...columns];
    final List<double> colWidths = [];
    for (var col in allColumns) {
      if (col == 'SL') {
        colWidths.add(60);
      } else if (col == 'Region') {
        colWidths.add(120);
      } else if (col == 'Route') {
        colWidths.add(100);
      } else if (col == 'Deposit Amount') {
        colWidths.add(150);
      } else if (col == 'Quantity') {
        colWidths.add(100);
      } else if (col == 'Customer Type') {
        colWidths.add(150);
      } else if (col == 'Customer Name') {
        colWidths.add(200);
      } else if (col == 'Customer ID') {
        colWidths.add(120);
      } else if (col == 'Phone Number') {
        colWidths.add(150);
      } else if (col == 'Service Day') {
        colWidths.add(120);
      } else if (col == 'DSR Bottles') {
        colWidths.add(100);
      } else if (col == 'Building Name') {
        colWidths.add(200);
      } else if (col == 'Building Number') {
        colWidths.add(150);
      } else if (col == 'Floor') {
        colWidths.add(100);
      } else if (col == 'Room Number') {
        colWidths.add(120);
      } else if (col == 'Active Date') {
        colWidths.add(150);
      } else {
        colWidths.add(150);
      }
    }

    double totalWidth =
        colWidths.fold(0.0, (a, b) => a + b) + (allColumns.length * 20);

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
                  color: blueF3FF,
                  border: Border(
                    top: BorderSide(color: Colors.white, width: 1.5),
                    bottom: BorderSide(color: Colors.white, width: 1.5),
                  ),
                ),
                child: Row(
                  children: List.generate(allColumns.length, (index) {
                    return Container(
                      width: colWidths[index] + 20,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 16),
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
                        allColumns[index],
                        style: const TextStyle(
                          color: black1111,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: rows.length,
                  itemExtent: 52,
                  itemBuilder: (context, index) {
                    final model = rows[index];
                    int safeInt(dynamic value) {
                      if (value == null) return 0;
                      if (value is int) return value;
                      if (value is double) return value.toInt();
                      if (value is String) return int.tryParse(value) ?? 0;
                      return 0;
                    }

                    int depositQty =
                        safeInt(model.fiveGallonBottle?["DEPOSIT"] ??
                            model.fiveGallonBottle?["deposit"]);
                    int depositPrice =
                        safeInt(model.fiveGallonBottle?["DEPOSIT_PRICE"] ??
                            model.fiveGallonBottle?["depositPrice"]);
                    int totalDepositAmount = depositQty * depositPrice;

                    final rowColor = index.isEven ? Colors.white : whiteF5F5;

                    final List<String> cellValues = [
                      model.serialNumber?.toString() ?? (index + 1).toString(),
                      model.region,
                      model.route,
                      '$totalDepositAmount AED',
                      depositQty.toString(),
                      model.customerType,
                      model.customerName,
                      model.customerID,
                      model.customerPhone,
                      model.serviceDay,
                      model.dsrBottles.toString(),
                      model.buildingName,
                      model.buildingNumber,
                      model.floor,
                      model.roomNumber,
                      model.activeDate != null
                          ? DateFormat('dd/MM/yyyy').format(model.activeDate!)
                          : '-',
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
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: black1111,
                                fontSize: 13,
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
