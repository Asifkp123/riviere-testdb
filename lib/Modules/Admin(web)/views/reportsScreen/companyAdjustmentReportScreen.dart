import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Modules/Admin(web)/models/missing_adjustment_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CompanyAdjustmentReportScreen extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const CompanyAdjustmentReportScreen({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<CompanyAdjustmentReportScreen> createState() =>
      _CompanyAdjustmentReportScreenState();
}

class _CompanyAdjustmentReportScreenState
    extends State<CompanyAdjustmentReportScreen> {
  final ValueNotifier<ReportFilterModel?> _appliedFiltersNotifier =
      ValueNotifier<ReportFilterModel?>(null);

  String? _detectedBranchRegion;
  int currentPage = 1;
  int rowsPerPage = 50;

  bool get isBranchManager =>
      widget.userRole == 'Branch Manager' ||
      (widget.branchRegion != null && widget.branchRegion!.isNotEmpty) ||
      (_detectedBranchRegion != null && _detectedBranchRegion!.isNotEmpty);

  String? get effectiveRegion {
    if (_appliedFiltersNotifier.value?.region != null &&
        _appliedFiltersNotifier.value!.region!.isNotEmpty) {
      return _appliedFiltersNotifier.value!.region;
    }
    if (isBranchManager) {
      final adminProvider = Provider.of<AdminProvider>(context, listen: false);
      return widget.branchRegion ??
          _detectedBranchRegion ??
          (adminProvider.bmRegionNames.isNotEmpty
              ? adminProvider.bmRegionNames.first
              : null);
    }
    return null;
  }

  final List<String> columnsForMissingAdjustment = const [
    'SL',
    'Region',
    'Route',
    'Date&Time',
    'Staff Name',
    'Product',
    'Quantity',
    'Amount',
    'Status',
    'Remark',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.branchRegion != null && widget.branchRegion!.isNotEmpty) {
      _appliedFiltersNotifier.value =
          ReportFilterModel(region: widget.branchRegion);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final adminProvider = Provider.of<AdminProvider>(context, listen: false);

      if (widget.branchRegion != null && widget.branchRegion!.isNotEmpty) {
        _detectedBranchRegion = widget.branchRegion;
      } else {
        final prefs = await SharedPreferences.getInstance();
        final loginType = prefs.getString('loginType');
        final staffRegion = prefs.getString('region');
        if (loginType == 'BranchManager' ||
            widget.userRole == 'Branch Manager') {
          if (staffRegion != null && staffRegion.isNotEmpty) {
            _detectedBranchRegion = staffRegion;
            if (_appliedFiltersNotifier.value?.region == null) {
              _appliedFiltersNotifier.value =
                  ReportFilterModel(region: staffRegion);
            }
            if (mounted) setState(() {});
          }
        }
      }

      if (isBranchManager) {
        final regions = await adminProvider.loadBmAssignedRegions(
          branchRegion: widget.branchRegion ?? _detectedBranchRegion,
          branchRegionId: widget.branchRegionId,
        );
        if (_appliedFiltersNotifier.value?.region == null ||
            _appliedFiltersNotifier.value!.region!.isEmpty) {
          final defaultReg = widget.branchRegion ??
              _detectedBranchRegion ??
              (regions.isNotEmpty ? regions.first : null);
          if (defaultReg != null && defaultReg.isNotEmpty) {
            _appliedFiltersNotifier.value =
                (_appliedFiltersNotifier.value ?? const ReportFilterModel())
                    .copyWith(region: defaultReg);
          }
        }
      }

      if (effectiveRegion != null && effectiveRegion!.isNotEmpty) {
        adminProvider.selectedRegionForCustomerReport = effectiveRegion!;
      }

      if (adminProvider.regionListForRepost.length <= 1) {
        adminProvider.fetchRegionsFromFirestore();
      }

      if (mounted) {
        Provider.of<ReportsProvider>(context, listen: false)
            .missingAdjustmentPageSize = rowsPerPage;
      }
    });
  }

  void _openFilterDialog(
    BuildContext context,
    ReportsProvider adminPro,
    AdminProvider adminProvider,
  ) async {
    final result = await showDialog<ReportFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return ReportFilterDialog(
          initialFilter: _appliedFiltersNotifier.value ??
              (isBranchManager && effectiveRegion != null
                  ? ReportFilterModel(region: effectiveRegion)
                  : null),
          // Enabled filters for Company Adjustment Report
          showDate: true,
          showRegion: true,
          showRoute: true,
          showProduct: true,
          showStaffType: true,
          showStaff: true,
          // Disabled unused filters
          showCustomerType: false,
          showServiceDay: false,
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
              ? adminProvider.bmRegionNames
              : adminProvider.regionListForRepost,
          onLoadRoutesByRegion: (region) {
            final activeRegion = region ??
                (_appliedFiltersNotifier.value?.region ?? effectiveRegion);
            return adminProvider.fetchRoutesByRegionFromFirestore(
              (activeRegion == null ||
                          activeRegion == 'All' ||
                          activeRegion == 'Region') &&
                      isBranchManager
                  ? effectiveRegion
                  : activeRegion,
            );
          },
          products: const [
            'Pet Bottles',
            'Five Gallon',
            'Hot & Cool Dispenser',
            'Bottle Rack',
            'Manual Pump',
            'Tissue',
            'Mini Water Dispenser'
          ],
          staffTypes: const [
            'Sales Man',
            'Sales Executive',
            'Driver',
          ],
          onGetStaffsByRegionRouteAndType: (region, route, type) {
            return adminProvider.getStaffsByRegionAndType(
              region ??
                  (_appliedFiltersNotifier.value?.region ?? effectiveRegion) ??
                  'Region',
              type,
              route: route,
            );
          },
          onGetStaffsByRegionAndType: (region, type) {
            return adminProvider.getStaffsByRegionAndType(
              region ??
                  (_appliedFiltersNotifier.value?.region ?? effectiveRegion) ??
                  'Region',
              type,
            );
          },
          staffs: adminPro.filterMissingAdjustmentList
              .map((e) => e.addedByName)
              .where((name) => name.isNotEmpty)
              .toSet()
              .toList()
            ..sort(),
        );
      },
    );

    if (result != null) {
      _appliedFiltersNotifier.value = result.hasAnyFilter ? result : null;

      if (result.dateRange != null) {
        adminPro.fromDate = result.dateRange!.start;
        adminPro.toDate = result.dateRange!.end;
      } else {
        adminPro.fromDate = null;
        adminPro.toDate = null;
      }
      adminProvider.selectedRegionForCustomerReport = result.region ??
          (isBranchManager ? (effectiveRegion ?? 'Region') : 'Region');
      adminPro.setSelectedRouteForMissingReport(result.route ?? 'Route');
      adminPro.setSelectedProduct(result.product ?? 'Product');
      adminProvider
          .setSelectedStaffTypeReport(result.staffType ?? 'Staff Type');
      adminProvider.updateSelectedValue(result.staff ?? '');

      if (mounted) {
        setState(() {
          currentPage = 1;
        });
      }
      await _fetchInitial(adminPro, adminProvider);
    }
  }

  Future<void> _fetchInitial(
    ReportsProvider adminPro,
    AdminProvider adminProvider,
  ) async {
    adminPro.missingAdjustmentPageSize = rowsPerPage;
    await adminPro.fetchInitialMissingAdjustment(
      routeQuery: adminPro.selectedRouteNoForReport,
      regionQuery: adminProvider.selectedRegionForCustomerReport,
      quantity: adminPro.quantityController.text,
      productCategory: adminPro.selectProduct,
      status: adminPro.selectedMissingAdjustFilter,
      staff: adminProvider.selectedValueforreport,
      staffType: adminProvider.selectedStaffTypeReport,
      toDate: adminPro.toDate,
      fromDate: adminPro.fromDate,
      queryText: adminPro.missingAdjustSearchController.text.trim(),
    );
  }

  Future<void> _fetchAtPage(
    ReportsProvider adminPro,
    AdminProvider adminProvider,
    int pageIndex,
  ) async {
    adminPro.missingAdjustmentPageSize = rowsPerPage;
    await adminPro.fetchMissingAdjustmentAtPage(
      pageIndex,
      routeQuery: adminPro.selectedRouteNoForReport,
      regionQuery: adminProvider.selectedRegionForCustomerReport,
      quantity: adminPro.quantityController.text,
      productCategory: adminPro.selectProduct,
      status: adminPro.selectedMissingAdjustFilter,
      staff: adminProvider.selectedValueforreport,
      staffType: adminProvider.selectedStaffTypeReport,
      toDate: adminPro.toDate,
      fromDate: adminPro.fromDate,
      queryText: adminPro.missingAdjustSearchController.text.trim(),
    );
  }

  void _showRowsPerPageMenu(BuildContext context, TapDownDetails details) {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromLTWH(
        details.globalPosition.dx,
        details.globalPosition.dy - 180,
        0,
        0,
      ),
      Offset.zero & overlay.size,
    );

    showMenu<int>(
      context: context,
      position: position,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Colors.white,
      elevation: 4,
      items: [25, 50, 100, 200].map((int value) {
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
    ).then((selected) {
      if (selected != null && selected != rowsPerPage) {
        setState(() {
          rowsPerPage = selected;
          currentPage = 1;
        });
        final adminPro = Provider.of<ReportsProvider>(context, listen: false);
        final adminProvider =
            Provider.of<AdminProvider>(context, listen: false);
        _fetchInitial(adminPro, adminProvider);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: clFFFFFF,
      body: Consumer3<ReportsProvider, DashboardScreenProviderForAdmin,
              AdminProvider>(
          builder:
              (context34, adminPro, sidebarProvider, adminProvider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Header Bar
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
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
                                sidebarProvider.toggleReportSidebarVisibility();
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
                    text: "Company Adjustment Report",
                    fontSize: 18,
                    fontweight: wt500,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // Search and Filter Bar
            Container(
              color: clFFFFFF,
              padding: const EdgeInsets.all(16.0),
              child: ValueListenableBuilder<ReportFilterModel?>(
                valueListenable: _appliedFiltersNotifier,
                builder: (context, appliedFilters, _) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CustomSearchFieldForReports(
                            controller: adminPro.missingAdjustSearchController,
                            width: 235,
                            onChanged: (value) {},
                          ),
                          const SizedBox(width: 10),
                          ReportFilterButton(
                            onTap: () => _openFilterDialog(
                                context, adminPro, adminProvider),
                            hasActiveFilters: isBranchManager
                                ? (appliedFilters != null &&
                                    ((appliedFilters.region != null &&
                                            appliedFilters.region !=
                                                (widget.branchRegion ??
                                                    _detectedBranchRegion ??
                                                    (adminProvider.bmRegionNames
                                                            .isNotEmpty
                                                        ? adminProvider
                                                            .bmRegionNames.first
                                                        : null))) ||
                                        appliedFilters.route != null ||
                                        appliedFilters.product != null ||
                                        appliedFilters.staffType != null ||
                                        appliedFilters.staff != null ||
                                        appliedFilters.dateRange != null))
                                : appliedFilters != null,
                          ),
                          const SizedBox(width: 10),
                          ReportSearchButton(
                            onTap: () {
                              setState(() {
                                currentPage = 1;
                              });
                              _fetchInitial(adminPro, adminProvider);
                            },
                          ),
                          const Spacer(),
                          RefreshButton(
                            onTap: () {
                              final defaultRegion = isBranchManager
                                  ? (widget.branchRegion ??
                                      _detectedBranchRegion ??
                                      (adminProvider.bmRegionNames.isNotEmpty
                                          ? adminProvider.bmRegionNames.first
                                          : null))
                                  : null;
                              _appliedFiltersNotifier.value =
                                  defaultRegion != null
                                      ? ReportFilterModel(region: defaultRegion)
                                      : null;
                              setState(() {
                                currentPage = 1;
                              });
                              adminPro.missingAdjustmentPageSize = rowsPerPage;
                              adminPro.refreshMissingAdjustmentReport(
                                  adminProvider);
                              if (defaultRegion != null) {
                                adminProvider.selectedRegionForCustomerReport =
                                    defaultRegion;
                              }
                            },
                          ),
                          const SizedBox(width: 10),
                          ExcelDownloadButton(
                            isLoading: false,
                            onTap: () {
                              adminPro
                                  .downloadFilteredMissingAdjustmentAsExcelWebApi(
                                regionQuery: adminProvider
                                    .selectedRegionForCustomerReport,
                                fromDate: adminPro.fromDate,
                                toDate: adminPro.toDate,
                                routeQuery: adminPro.selectedRouteNoForReport,
                                quantity: adminPro.quantityController.text,
                                productCategory: adminPro.selectProduct,
                                status: adminPro.selectedMissingAdjustFilter,
                                staff: adminProvider.selectedValueforreport,
                                staffType:
                                    adminProvider.selectedStaffTypeReport,
                                queryText: adminPro
                                    .missingAdjustSearchController.text
                                    .trim(),
                              );
                            },
                          ),
                        ],
                      ),
                      ReportAppliedFiltersWidget(
                        appliedFilters: appliedFilters,
                      ),
                      const SizedBox(height: 12),

                      // Status Tabs (Approved, Rejected)
                      Row(
                        children: ['Approved', 'Rejected'].map((filter) {
                          final isSelected =
                              adminPro.selectedMissingAdjustFilter == filter;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  currentPage = 1;
                                });
                                adminPro.setSelectedMissingAdjustFilter(filter);
                                _fetchInitial(adminPro, adminProvider);
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                height: 40,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 8),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? const Color(0xFF3F9DE0)
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.15),
                                      blurRadius: 5,
                                      spreadRadius: -0.25,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Text(
                                    filter,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  );
                },
              ),
            ),

            // Data Table Area
            Expanded(
              child: Container(
                color: clFFFFFF,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: adminPro.isLoadingMissingAdjustment
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: blue0DED,
                        ),
                      )
                    : _buildDataTable(
                        columnsForMissingAdjustment,
                        convertMissingAdjustmentReportToRows(
                          adminPro,
                          adminPro.filterMissingAdjustmentList,
                          currentPageIndex:
                              adminPro.missingAdjustmentCurrentPageIndex,
                        ),
                        context,
                      ),
              ),
            ),

            // Pagination
            Builder(
              builder: (context) {
                final totalCount = adminPro.missingAdjustmentDocCount;
                final totalPages =
                    totalCount == 0 ? 1 : (totalCount / rowsPerPage).ceil();
                final currentPg = currentPage.clamp(1, totalPages);

                return Container(
                  color: clFFFFFF,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ReportPaginationWidget(
                    currentPage: currentPg,
                    totalPages: totalPages,
                    rowsPerPage: rowsPerPage,
                    onPageChanged: (page) {
                      setState(() {
                        currentPage = page;
                      });
                      _fetchAtPage(adminPro, adminProvider, page - 1);
                    },
                    onRowsPerPageTap: (details) {
                      _showRowsPerPageMenu(context, details);
                    },
                  ),
                );
              },
            ),
          ],
        );
      }),
    );
  }

  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {
    if (rows.isEmpty) {
      return SizedBox(
        width: double.infinity,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              'No Data Found!',
              style: GoogleFonts.poppins(
                  color: black1111, fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ),
        ),
      );
    }

    final List<double> colWidths = [];
    for (var col in columns) {
      if (col == 'SL')
        colWidths.add(50);
      else if (col == 'Region')
        colWidths.add(120);
      else if (col == 'Route')
        colWidths.add(100);
      else if (col.contains('Date'))
        colWidths.add(160);
      else if (col == 'Staff Name')
        colWidths.add(160);
      else if (col == 'Product')
        colWidths.add(200);
      else if (col == 'Quantity')
        colWidths.add(100);
      else if (col == 'Amount')
        colWidths.add(120);
      else if (col == 'Status')
        colWidths.add(120);
      else if (col == 'Remark')
        colWidths.add(200);
      else
        colWidths.add(150);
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
              Container(
                decoration: const BoxDecoration(
                  color: blueF3FF,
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
                        style: GoogleFonts.poppins(
                            color: black1111,
                            fontWeight: FontWeight.w600,
                            fontSize: 14),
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
                    final serialNo =
                        rows[index].isNotEmpty ? rows[index][0].trim() : '';

                    // For alternate colors based on grouping, calculate color up to this index
                    // A simple optimization is tracking alternate color by counting unique serials up to this index
                    bool useAlternateColor = false;
                    String? lastSerial;
                    for (int i = 0; i <= index; i++) {
                      final s = rows[i].isNotEmpty ? rows[i][0].trim() : '';
                      if (s.isNotEmpty && s != lastSerial) {
                        useAlternateColor = !useAlternateColor;
                        lastSerial = s;
                      }
                    }

                    final rowColor = useAlternateColor ? clFFFFFF : whiteF7F7;

                    return Container(
                      decoration: BoxDecoration(
                        color: rowColor,
                        border: const Border(
                          bottom: BorderSide(color: Colors.white, width: 1.5),
                        ),
                      ),
                      child: Row(
                        children: List.generate(rows[index].length, (colIndex) {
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
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Text(
                                rows[index][colIndex],
                                style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15),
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

  List<List<String>> convertMissingAdjustmentReportToRows(
    ReportsProvider value,
    List<MissingAdjustmentModel> reports, {
    required int currentPageIndex,
  }) {
    List<List<String>> rows = [];

    for (var report in reports) {
      final routeNumbers = report.routeNumbers.join(', ');
      final dateTime = DateFormat('dd-MM-yyyy HH:mm').format(report.addedDate);

      bool isFirstRow = true;

      if (report.otherProducts.isEmpty) {
        rows.add([
          report.serialNo.toString(),
          report.regionName,
          routeNumbers,
          dateTime,
          report.addedByName,
          '-',
          '-',
          '-',
          report.status,
          report.remark,
        ]);
        continue;
      }

      for (var product in report.otherProducts) {
        rows.add([
          isFirstRow ? report.serialNo.toString() : "",
          isFirstRow ? report.regionName : "",
          isFirstRow ? routeNumbers : "",
          isFirstRow ? dateTime : "",
          isFirstRow ? report.addedByName : "",
          product.productName,
          product.quantity.toString(),
          (product.price * product.quantity).toStringAsFixed(2),
          isFirstRow ? report.status : "",
          isFirstRow ? report.remark : "",
        ]);

        isFirstRow = false;
      }
    }

    return rows;
  }
}

class PaginationMissingWidget extends StatelessWidget {
  const PaginationMissingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<AdminProvider, ReportsProvider>(
      builder: (context345, provider, reportsPro, child) {
        return Center(
            child: FirestorePaginationWidget(
          totalDocCount: reportsPro.missingAdjustmentDocCount,
          pageSize: reportsPro.missingAdjustmentPageSize,
          currentPageIndex: reportsPro.missingAdjustmentCurrentPageIndex,
          isLoading: reportsPro.isLoadingMissingAdjustment,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            reportsPro.fetchMissingAdjustmentAtPage(
              pageIndex,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: reportsPro.missingAdjustSearchController.text,
              fromDate: reportsPro.fromDate,
              toDate: reportsPro.toDate,
              routeQuery: reportsPro.selectedRouteNoForReport,
              quantity: reportsPro.quantityController.text,
              productCategory: reportsPro.selectProduct,
              status: reportsPro.selectedMissingAdjustFilter,
              staff: provider.selectedValueforreport,
              staffType: provider.selectedStaffTypeReport,
            );
          },
          onPreviousPage: () {
            reportsPro.fetchMissingAdjustmentAtPage(
              reportsPro.missingAdjustmentCurrentPageIndex - 1,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: reportsPro.missingAdjustSearchController.text,
              fromDate: reportsPro.fromDate,
              toDate: reportsPro.toDate,
              routeQuery: reportsPro.selectedRouteNoForReport,
              quantity: reportsPro.quantityController.text,
              productCategory: reportsPro.selectProduct,
              status: reportsPro.selectedMissingAdjustFilter,
              staff: provider.selectedValueforreport,
              staffType: provider.selectedStaffTypeReport,
            );
          },
          onNextPage: (callType) {
            reportsPro.fetchMissingAdjustmentAtPage(
              reportsPro.missingAdjustmentCurrentPageIndex + 1,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: reportsPro.missingAdjustSearchController.text,
              fromDate: reportsPro.fromDate,
              toDate: reportsPro.toDate,
              routeQuery: reportsPro.selectedRouteNoForReport,
              quantity: reportsPro.quantityController.text,
              productCategory: reportsPro.selectProduct,
              status: reportsPro.selectedMissingAdjustFilter,
              staff: provider.selectedValueforreport,
              staffType: provider.selectedStaffTypeReport,
            );
          },
          selectedColor: const Color(0xFF3F9DFF),
          unselectedColor: Colors.white,
          borderColor: const Color(0xFF9B9B9B),
          textColor: const Color(0xFF111111),
          selectedTextColor: Colors.white,
        ));
      },
    );
  }
}
