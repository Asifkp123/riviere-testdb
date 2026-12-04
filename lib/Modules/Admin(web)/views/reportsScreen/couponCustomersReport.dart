import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Modules/Admin(web)/models/coupon_customers_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CouponCustomersReport extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const CouponCustomersReport({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<CouponCustomersReport> createState() => _CouponCustomersReportState();
}

class _CouponCustomersReportState extends State<CouponCustomersReport> {
  ReportFilterModel? appliedFilters;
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

  @override
  void initState() {
    super.initState();
    if (isBranchManager &&
        widget.branchRegion != null &&
        widget.branchRegion!.isNotEmpty) {
      appliedFilters = ReportFilterModel(region: widget.branchRegion);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      final reportsPro = Provider.of<ReportsProvider>(context, listen: false);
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
      if (adminPro.regionListForRepost.length <= 1) {
        adminPro.fetchRegionsFromFirestore();
      }
      adminPro.selectedRegionForCustomerReport = effectiveRegion ?? 'Region';
      await _fetchInitial(adminPro, reportsPro);
    });
  }

  final List<String> headingsForCustomerConsumption = const [
    "SL",
    'Date',
    'Region',
    'Route',
    'Coupon Name',
    'Coupon Number',
    'Total Coupon Books',
    'Customer Type',
    'Customer Name',
    'Customer ID',
    'Phone Number',
    'Service Day',
    'DSR Bottles',
  ];

  void _openFilterDialog(
    BuildContext context,
    AdminProvider adminPro,
    ReportsProvider reportsPro,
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
          // Enabled filters for Coupon Customers Report
          showDate: true,
          showRegion: true,
          showRoute: true,
          showCustomerType: true,
          showServiceDay: true,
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
          onLoadRoutesByRegion: (region) {
            return adminPro.fetchRoutesByRegionFromFirestore(
              region ?? (appliedFilters?.region ?? effectiveRegion),
            );
          },
          customerTypes: const [
            'Residence Customer',
            'Residence',
            'Corporate customer',
            'Watchman',
            'Shop',
          ],
          serviceDays: const [
            'Monday',
            'Tuesday',
            'Wednesday',
            'Thursday',
            'Saturday',
            'Sunday',
          ],
          products: adminPro.uniqueCouponNamesInReport,
          staffTypes: const [
            'SALES MAN',
            'SALES EXECUTIVE',
            'DRIVER',
          ],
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
          staffs: (reportsPro.filterCouponCustomerList
                  .map((e) => e.customerName)
                  .where((name) => name.isNotEmpty)
                  .toSet()
                  .toList())
              ..sort(),
        );
      },
    );

    if (result != null) {
      setState(() {
        appliedFilters = result.hasAnyFilter ? result : null;
      });

      if (result.dateRange != null) {
        adminPro.fromCustomerReportDate = result.dateRange!.start;
        adminPro.toCustomerReportDate = result.dateRange!.end;
      } else {
        adminPro.fromCustomerReportDate = null;
        adminPro.toCustomerReportDate = null;
      }
      adminPro.selectedRegionForCustomerReport =
          result.region ?? (effectiveRegion ?? 'Region');
      reportsPro.setSelectedRouteForMissingReport(result.route ?? '');
      reportsPro.setSelecteedCouponCustomerReport(result.customerType ?? '');
      reportsPro.setSelectedCouponCustomerForReport(result.serviceDay ?? '');
      reportsPro.setSelectedCouponNameCustomerReport(result.product ?? '');
      adminPro.setSelectedStaffTypeReport(result.staffType ?? 'Staff Type');
      adminPro.updateSelectedValue(result.staff ?? '');

      if (mounted) {
        setState(() {
          currentPage = 1;
        });
      }
      await _fetchInitial(adminPro, reportsPro);
    }
  }

  Future<void> _fetchInitial(
    AdminProvider adminPro,
    ReportsProvider reportsPro,
  ) async {
    reportsPro.couponCustomerPageSize = rowsPerPage;
    await reportsPro.fetchInitialCouponCustomers(
      queryText: reportsPro.couponCustomerSearchController.text.trim(),
      fromDate: adminPro.fromCustomerReportDate,
      toDate: adminPro.toCustomerReportDate,
      customerCategoryQuery: reportsPro.selectedCouponCustomerReport,
      regionQuery: adminPro.selectedRegionForCustomerReport,
      routeQuery: reportsPro.selectedRouteNoForReport,
      serviceDayQuery: reportsPro.selectedCouponCustomerForReport,
      staffType: adminPro.selectedStaffTypeReport,
      customerName: adminPro.selectedValueforreport,
    );
  }

  Future<void> _fetchAtPage(
    AdminProvider adminPro,
    ReportsProvider reportsPro,
    int pageIndex,
  ) async {
    reportsPro.couponCustomerPageSize = rowsPerPage;
    await reportsPro.fetchCouponCustomerAtPage(
      pageIndex,
      queryText: reportsPro.couponCustomerSearchController.text,
      fromDate: adminPro.fromCustomerReportDate,
      toDate: adminPro.toCustomerReportDate,
      regionQuery: adminPro.selectedRegionForCustomerReport,
      routeQuery: reportsPro.selectedRouteNoForReport,
      customerCategoryQuery: reportsPro.selectedCouponCustomerReport,
      serviceDayQuery: reportsPro.selectedCouponCustomerForReport,
      staffType: adminPro.selectedStaffTypeReport,
      customerName: adminPro.selectedValueforreport,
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
        final adminPro = Provider.of<AdminProvider>(context, listen: false);
        final reportsPro =
            Provider.of<ReportsProvider>(context, listen: false);
        _fetchInitial(adminPro, reportsPro);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Consumer3<ReportsProvider, DashboardScreenProviderForAdmin,
              AdminProvider>(
          builder: (context345, reportsPro, sidebarProvider, adminPro, child) {
        return Column(
          children: [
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
                    text: "Coupon Customers Report",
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
                        controller:
                            reportsPro.couponCustomerSearchController,
                        width: 235,
                        onChanged: (value) {},
                        onSubmitted: (value) async {
                          setState(() {
                            currentPage = 1;
                          });
                          await _fetchInitial(adminPro, reportsPro);
                        },
                      ),
                      const SizedBox(width: 10),
                      ReportFilterButton(
                        onTap: () => _openFilterDialog(
                            context, adminPro, reportsPro),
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
                                    appliedFilters!.customerType != null ||
                                    appliedFilters!.serviceDay != null ||
                                    appliedFilters!.staffType != null ||
                                    appliedFilters!.staff != null ||
                                    appliedFilters!.product != null))
                            : (appliedFilters != null &&
                                appliedFilters!.hasAnyFilter),
                      ),
                      const SizedBox(width: 10),
                      ReportSearchButton(
                        onTap: () async {
                          setState(() {
                            currentPage = 1;
                          });
                          await _fetchInitial(adminPro, reportsPro);
                        },
                      ),
                      const Spacer(),
                      RefreshButton(
                        onTap: () async {
                          final defaultRegion = isBranchManager
                              ? (widget.branchRegion ??
                                  (adminPro.bmRegionNames.isNotEmpty
                                      ? adminPro.bmRegionNames.first
                                      : null))
                              : null;
                          reportsPro.refreshCouponCustomerReport(adminPro);
                          if (defaultRegion != null) {
                            adminPro.selectedRegionForCustomerReport =
                                defaultRegion;
                            appliedFilters =
                                ReportFilterModel(region: defaultRegion);
                          } else {
                            appliedFilters = null;
                          }
                          setState(() {
                            currentPage = 1;
                          });
                          await _fetchInitial(adminPro, reportsPro);
                        },
                      ),
                      const SizedBox(width: 10),
                      ExcelDownloadButton(
                        isLoading: reportsPro.isDownloadingCustomerCsv,
                        onTap: () async {
                          await reportsPro
                              .downloadFilteredCustomerConsumptionAsCsvWebApi(
                            regionQuery:
                                adminPro.selectedRegionForCustomerReport,
                            fromDate: adminPro.fromCustomerReportDate,
                            toDate: adminPro.toCustomerReportDate,
                            staffType: adminPro.selectedStaffTypeReport,
                            customerName: adminPro.selectedValueforreport,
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
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: clFFFFFF,
                ),
                child: reportsPro.isLoadingCouponCustomer
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: blue0DED,
                        ),
                      )
                    : _buildDataTable(headingsForCustomerConsumption,
                        (reportsPro.filterCouponCustomerList), context),
              ),
            ),
            Builder(
              builder: (context) {
                final totalCount = reportsPro.couponCustomerDocCount;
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
                      _fetchAtPage(adminPro, reportsPro, page - 1);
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

  Widget _buildDataTable(List<String> columns, List<CouponCustomersModel> rows,
      BuildContext context) {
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

    Map<String, Color> customerColorMap = {};
    bool useAlternate = false;
    for (var row in rows) {
      if (!customerColorMap.containsKey(row.customerId)) {
        customerColorMap[row.customerId] = useAlternate ? whiteF7F7 : clFFFFFF;
        useAlternate = !useAlternate;
      }
    }

    final List<double> colWidths = [
      60,
      120,
      120,
      120,
      200,
      140,
      140,
      150,
      200,
      120,
      140,
      180,
      120
    ];
    double totalWidth =
        colWidths.fold(0.0, (a, b) => a + b) + (columns.length * 20);

    return SizedBox(
      width: double.infinity,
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
                    final model = rows[index];
                    final color =
                        customerColorMap[model.customerId] ?? clFFFFFF;

                    final List<String> cellValues = [
                      model.isFirstForCustomer ? model.serialNo.toString() : '',
                      model.isFirstForCustomer
                          ? DateFormat('dd/MM/yyyy').format(model.addedDate)
                          : '',
                      model.isFirstForCustomer ? model.regionName : '',
                      model.isFirstForCustomer ? model.route : '',
                      model.couponName,
                      model.couponNumber,
                      model.isFirstForCustomer
                          ? model.totalCouponBooks.toString()
                          : '',
                      model.isFirstForCustomer ? model.customerCategory : '',
                      model.isFirstForCustomer ? model.customerName : '',
                      model.isFirstForCustomer ? model.customerId : '',
                      model.isFirstForCustomer ? model.customerPhone : '',
                      model.isFirstForCustomer
                          ? model.deliveryDay.join(', ')
                          : '',
                      model.isFirstForCustomer
                          ? model.dsrBottles.toString()
                          : '',
                    ];

                    return Container(
                      decoration: BoxDecoration(
                        color: color,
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
                              style: GoogleFonts.poppins(
                                  color: black1111,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15),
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
}

class PaginationCouponCustomerWidget extends StatelessWidget {
  const PaginationCouponCustomerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<AdminProvider, ReportsProvider>(
      builder: (context, provider, reportsPro, child) {
        return FirestorePaginationWidget(
          totalDocCount: reportsPro.couponCustomerDocCount,
          pageSize: reportsPro.couponCustomerPageSize,
          currentPageIndex: reportsPro.couponCustomerCurrentPageIndex,
          isLoading: reportsPro.isLoadingCouponCustomer,
          onPageSelected: (pageIndex, _) {
            reportsPro.fetchCouponCustomerAtPage(
              pageIndex,
              queryText: reportsPro.couponCustomerSearchController.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
              regionQuery: provider.selectedRegionForCustomerReport,
              routeQuery: reportsPro.selectedRouteNoForReport,
              customerCategoryQuery: reportsPro.selectedCouponCustomerReport,
              serviceDayQuery: reportsPro.selectedCouponCustomerForReport,
              staffType: provider.selectedStaffTypeReport,
              customerName: provider.selectedValueforreport,
            );
          },
          onPreviousPage: () {
            reportsPro.fetchCouponCustomerAtPage(
              reportsPro.couponCustomerCurrentPageIndex - 1,
              queryText: reportsPro.couponCustomerSearchController.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
              regionQuery: provider.selectedRegionForCustomerReport,
              routeQuery: reportsPro.selectedRouteNoForReport,
              customerCategoryQuery: reportsPro.selectedCouponCustomerReport,
              serviceDayQuery: reportsPro.selectedCouponCustomerForReport,
              staffType: provider.selectedStaffTypeReport,
              customerName: provider.selectedValueforreport,
            );
          },
          onNextPage: (_) {
            reportsPro.fetchCouponCustomerAtPage(
              reportsPro.couponCustomerCurrentPageIndex + 1,
              queryText: reportsPro.couponCustomerSearchController.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
              regionQuery: provider.selectedRegionForCustomerReport,
              routeQuery: reportsPro.selectedRouteNoForReport,
              customerCategoryQuery: reportsPro.selectedCouponCustomerReport,
              serviceDayQuery: reportsPro.selectedCouponCustomerForReport,
              staffType: provider.selectedStaffTypeReport,
              customerName: provider.selectedValueforreport,
            );
          },
          selectedColor: const Color(0xFF3F9DFF),
          unselectedColor: Colors.white,
          borderColor: const Color(0xFF9B9B9B),
          textColor: const Color(0xFF111111),
          selectedTextColor: Colors.white,
          callType: '',
        );
      },
    );
  }
}
