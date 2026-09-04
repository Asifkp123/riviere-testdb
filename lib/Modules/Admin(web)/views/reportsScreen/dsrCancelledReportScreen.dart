import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class DsrCancelledReportScreen extends StatefulWidget {
  const DsrCancelledReportScreen({super.key});

  @override
  State<DsrCancelledReportScreen> createState() =>
      _DsrCancelledReportScreenState();
}

class _DsrCancelledReportScreenState extends State<DsrCancelledReportScreen> {
  final ValueNotifier<ReportFilterModel?> _appliedFiltersNotifier =
      ValueNotifier<ReportFilterModel?>(null);

  @override
  void initState() {
    super.initState();
    // Load all staff names on screen open so the dropdown is ready immediately
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      adminPro.fetchCancelledDsrStaffNames();
    });
  }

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
          initialFilter: _appliedFiltersNotifier.value,
          // Enabled filters for DSR Cancelled Report
          showDate: true,
          showRegion: true,
          showRoute: true,
          showServiceDay: true,
          showCustomerType: true,
          showStaffType: true,
          showStaff: true,
          // Disabled unused filters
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
          regions: adminPro.regionListForRepost,
          routes: adminPro.routeDetailsList
              .map((e) => e.routeNo)
              .where((no) => no.isNotEmpty)
              .toSet()
              .toList()
            ..sort(),
          onGetRoutesByRegion: (region) {
            if (region == null || region == 'All') {
              return adminPro.routeDetailsList
                  .map((e) => e.routeNo)
                  .where((no) => no.isNotEmpty)
                  .toSet()
                  .toList()
                ..sort();
            }
            return adminPro.getRoutesByRegion(context, region);
          },
          serviceDays: const [
            'Saturday',
            'Sunday',
            'Monday',
            'Tuesday',
            'Wednesday',
            'Thursday',
          ],
          customerTypes: const [
            'Residence Customer',
            'Residence',
            'Corporate customer',
            'Watch Man',
            'Shop',
          ],
          staffTypes: const [
            'Salesman',
            'Sales Executive',
            'Driver',
            'Customer Care',
          ],
          staffs: adminPro.cancelledDsrStaffNames,
        );
      },
    );

    if (result != null) {
      _appliedFiltersNotifier.value = result.hasAnyFilter ? result : null;

      if (result.dateRange != null) {
        adminPro.fromCustomerReportDate = result.dateRange!.start;
        adminPro.toCustomerReportDate = result.dateRange!.end;
      } else {
        adminPro.fromCustomerReportDate = null;
        adminPro.toCustomerReportDate = null;
      }
      adminPro.selectedRegionForCustomerReport = result.region ?? 'Region';
      adminPro.setSelectedRouteForCustomerReport(result.route ?? 'Route');
      reportsPro.setSelectedServiceDayForCancelledDsr(
          result.serviceDay ?? 'Service Day');
      adminPro.setSelecteedCustomerTypeForCustomerReport(
          result.customerType ?? 'Customer Type');
      adminPro.setSelectedStaffTypeReport(result.staffType ?? 'Staff Type');
      adminPro.updateSelectedValue(result.staff ?? '');

      await reportsPro.fetchInitialCancelledDsrReport(
        queryText: reportsPro.cancelledDsrSearchQuery.text.trim(),
        regionQuery: adminPro.selectedRegionForCustomerReport,
        routeQuery: adminPro.selectedRouteNoForReport,
        customerTypeQuery: adminPro.selectedCustomerTypeForReport,
        serviceDayQuery: reportsPro.selectedServiceDayForCancelledDsr,
        fromDate: adminPro.fromCustomerReportDate,
        toDate: adminPro.toCustomerReportDate,
        staff: adminPro.selectedValueforreport,
        staffType: adminPro.selectedStaffTypeReport,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Consumer2<ReportsProvider, AdminProvider>(
        builder: (context, reportsPro, adminPro, child) {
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
                      text: "DSR Cancelled Report",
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
                child: ValueListenableBuilder<ReportFilterModel?>(
                  valueListenable: _appliedFiltersNotifier,
                  builder: (context, appliedFilters, _) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CustomSearchFieldForReports(
                              controller:
                                  reportsPro.cancelledDsrSearchQuery,
                              width: 235,
                              onChanged: (value) {},
                            ),
                            const SizedBox(width: 10),
                            ReportFilterButton(
                              onTap: () =>
                                  _openFilterDialog(context, adminPro, reportsPro),
                              hasActiveFilters: appliedFilters != null,
                            ),
                            const SizedBox(width: 10),
                            ReportSearchButton(
                              onTap: () {
                                reportsPro.fetchInitialCancelledDsrReport(
                                  queryText: reportsPro
                                      .cancelledDsrSearchQuery.text
                                      .trim(),
                                  regionQuery: adminPro
                                      .selectedRegionForCustomerReport,
                                  routeQuery: adminPro
                                      .selectedRouteNoForReport,
                                  customerTypeQuery: adminPro
                                      .selectedCustomerTypeForReport,
                                  serviceDayQuery: reportsPro
                                      .selectedServiceDayForCancelledDsr,
                                  fromDate:
                                      adminPro.fromCustomerReportDate,
                                  toDate:
                                      adminPro.toCustomerReportDate,
                                  staff:
                                      adminPro.selectedValueforreport,
                                  staffType:
                                      adminPro.selectedStaffTypeReport,
                                );
                              },
                            ),
                            const Spacer(),
                            RefreshButton(
                              onTap: () {
                                _appliedFiltersNotifier.value = null;
                                reportsPro
                                    .refreshCancelledDsrReport(adminPro);
                              },
                            ),
                            const SizedBox(width: 10),
                            ExcelDownloadButton(
                              onTap: () {
                                if (!reportsPro
                                    .isUsingAlgoliaForCancelledDsrReport) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                          "Please search or filter data before exporting!"),
                                      backgroundColor: Colors.orange,
                                    ),
                                  );
                                  return;
                                }
                                reportsPro.exportAllCancelledDsrExcelApi(
                                  queryText: reportsPro
                                      .cancelledDsrSearchQuery.text
                                      .trim(),
                                  regionQuery: adminPro
                                      .selectedRegionForCustomerReport,
                                  routeQuery: adminPro
                                      .selectedRouteNoForReport,
                                  customerTypeQuery: adminPro
                                      .selectedCustomerTypeForReport,
                                  serviceDayQuery: reportsPro
                                      .selectedServiceDayForCancelledDsr,
                                  fromDate:
                                      adminPro.fromCustomerReportDate,
                                  toDate:
                                      adminPro.toCustomerReportDate,
                                  staff:
                                      adminPro.selectedValueforreport,
                                  staffType:
                                      adminPro.selectedStaffTypeReport,
                                );
                              },
                            ),
                          ],
                        ),
                        ReportAppliedFiltersWidget(
                          appliedFilters: appliedFilters,
                        ),
                      ],
                    );
                  },
                ),
              ),

              // Data Table View
              Expanded(
                child: Container(
                  color: clFFFFFF,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: DsrCancelledReportTable(reportsPro: reportsPro),
                ),
              ),

              // Pagination Row
              reportsPro.filteredCancelledDsrReportList.isNotEmpty
                  ? Container(
                      width: width,
                      color: clFFFFFF,
                      child: const Padding(
                        padding: EdgeInsets.only(top: 10.0, bottom: 10.0),
                        child: Center(child: paginationWidget()),
                      ),
                    )
                  : const SizedBox(),
            ],
          );
        },
      ),
    );
  }
}

class DsrCancelledReportTable extends StatelessWidget {
  final ReportsProvider reportsPro;
  const DsrCancelledReportTable({super.key, required this.reportsPro});

  @override
  Widget build(BuildContext context) {
    final DateFormat fmt = DateFormat('dd/MM/yyyy hh:mm a');

    if (reportsPro.isLoadingCancelledDsrReport) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
        ),
      );
    }

    if (!reportsPro.isUsingAlgoliaForCancelledDsrReport) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: Text(
            'Apply filters and click Search to load report data.',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: grey5454,
            ),
          ),
        ),
      );
    }

    if (reportsPro.filteredCancelledDsrReportList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
      );
    }

    final List<String> columns = [
      'SL',
      'Cancelled Date',
      'Region',
      'Route',
      'Customer Code',
      'Customer ID',
      'Customer Name',
      'Customer Phone',
      'Location',
      'Building Name',
      'Building Number',
      'Room',
      'Service Day',
      'Cancelled Reason',
      'Cancelled Staff',
      'Follow Up Staff',
      'Follow Up Remark'
    ];

    final List<double> colWidths = [
      60, // SL
      180, // Cancelled Date
      120, // Region
      100, // Route
      120, // Customer Code
      120, // Customer ID
      180, // Customer Name
      120, // Customer Phone
      150, // Location
      150, // Building Name
      130, // Building Number
      80, // Room
      150, // Service Day
      220, // Cancelled Reason
      150, // Cancelled Staff
      150, // Follow Up Staff
      220, // Follow Up Remark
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
                        style: _headerStyle,
                      ),
                    );
                  }),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: reportsPro.filteredCancelledDsrReportList.length,
                  itemExtent: 52,
                  itemBuilder: (context, index) {
                    final req =
                        reportsPro.filteredCancelledDsrReportList[index];
                    final rowColor =
                        index.isEven ? Colors.white : const Color(0xFFF5F5F5);

                    final List<String> cellValues = [
                      '${(reportsPro.cancelledDsrReportCurrentPageIndex * reportsPro.cancelledDsrReportPageSize) + index + 1}',
                      fmt.format(req.cancelledDate),
                      req.region,
                      req.route,
                      req.customerCode,
                      req.customerId,
                      req.customerName,
                      req.customerPhone,
                      req.location,
                      req.buildingName,
                      req.buildingNumber,
                      req.room,
                      req.serviceDay.join(', '),
                      req.cancelledReason,
                      req.cancelledStaff,
                      req.followUpStaff,
                      req.followUpRemark,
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
    color: black1111,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle _cellStyle = TextStyle(
    color: Color(0xFF545454),
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
}

class paginationWidget extends StatelessWidget {
  const paginationWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer2<ReportsProvider, AdminProvider>(
      builder: (context, provider, adminPro, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.cancelledDsrReportDocCount,
          pageSize: provider.cancelledDsrReportPageSize,
          currentPageIndex: provider.cancelledDsrReportCurrentPageIndex,
          isLoading: provider.isLoadingCancelledDsrReport,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchCancelledDsrReportAtPage(
              pageIndex,
              queryText: provider.cancelledDsrSearchQuery.text,
              regionQuery: adminPro.selectedRegionForCustomerReport,
              routeQuery: adminPro.selectedRouteNoForReport,
              customerTypeQuery: adminPro.selectedCustomerTypeForReport,
              serviceDayQuery: provider.selectedServiceDayForCancelledDsr,
              fromDate: adminPro.fromCustomerReportDate,
              toDate: adminPro.toCustomerReportDate,
              staff: adminPro.selectedValueforreport,
              staffType: adminPro.selectedStaffTypeReport,
            );
          },
          onPreviousPage: () {
            provider.fetchCancelledDsrReportAtPage(
              provider.cancelledDsrReportCurrentPageIndex - 1,
              queryText: provider.cancelledDsrSearchQuery.text,
              regionQuery: adminPro.selectedRegionForCustomerReport,
              routeQuery: adminPro.selectedRouteNoForReport,
              customerTypeQuery: adminPro.selectedCustomerTypeForReport,
              serviceDayQuery: provider.selectedServiceDayForCancelledDsr,
              fromDate: adminPro.fromCustomerReportDate,
              toDate: adminPro.toCustomerReportDate,
              staff: adminPro.selectedValueforreport,
              staffType: adminPro.selectedStaffTypeReport,
            );
          },
          onNextPage: (callType) {
            provider.fetchCancelledDsrReportAtPage(
              provider.cancelledDsrReportCurrentPageIndex + 1,
              queryText: provider.cancelledDsrSearchQuery.text,
              regionQuery: adminPro.selectedRegionForCustomerReport,
              routeQuery: adminPro.selectedRouteNoForReport,
              customerTypeQuery: adminPro.selectedCustomerTypeForReport,
              serviceDayQuery: provider.selectedServiceDayForCancelledDsr,
              fromDate: adminPro.fromCustomerReportDate,
              toDate: adminPro.toCustomerReportDate,
              staff: adminPro.selectedValueforreport,
              staffType: adminPro.selectedStaffTypeReport,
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
