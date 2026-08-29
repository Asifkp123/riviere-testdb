import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';

class ComplaintsReportScreen extends StatelessWidget {
  ComplaintsReportScreen({super.key});

  final ValueNotifier<ReportFilterModel?> _appliedFiltersNotifier =
      ValueNotifier<ReportFilterModel?>(null);

  void _openFilterDialog(
    BuildContext context,
    AdminProvider adminPro,
  ) async {
    final result = await showDialog<ReportFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return ReportFilterDialog(
          initialFilter: _appliedFiltersNotifier.value,
          // Enabled filters for Complaints Report
          showDate: true,
          showRegion: true,
          showRoute: true,
          showCustomerType: true,
          showStaffType: true,
          showStaff: true,
          // Disabled unused filters
          showLocation: false,
          showProduct: false,
          showServiceDay: false,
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
          customerTypes: const [
            'Residence Customer',
            'Corporate customer',
            'Watchman',
            'Shop',
          ],
          staffTypes: const [
            'Sales Man',
            'Sales Executive',
            'Driver',
            'Customer Care',
          ],
          staffs: (adminPro.salesExecutiveNames.isNotEmpty
                  ? adminPro.salesExecutiveNames
                  : adminPro.filterComplaintReportList
                      .expand((e) => e.assignedToStaffName)
                      .where((e) => e.isNotEmpty)
                      .toSet()
                      .toList())
              ..sort(),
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
      adminPro.setSelecteedCustomerTypeForCustomerReport(
          result.customerType ?? 'Customer Type');
      adminPro.setSelectedStaffTypeReport(result.staffType ?? 'Staff Type');
      adminPro.setSelectedCustomerNameForReport(result.staff ?? '');

      adminPro.fetchInitialComplaintReport(
        queryText: adminPro.complaintReportSearchQuery.text.trim(),
        fromDate: adminPro.fromCustomerReportDate,
        toDate: adminPro.toCustomerReportDate,
        regionQuery: adminPro.selectedRegionForCustomerReport,
        routeQuery: adminPro.selectedRouteNoForReport,
        customerTypeQuery: adminPro.selectedCustomerTypeForReport,
        complaintType: null,
        staffType: adminPro.selectedStaffTypeReport,
        customerName: adminPro.selectedCustomerNameForReport,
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
      body: Container(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
        ),
        child: Consumer<AdminWebProvider>(
          builder: (context, filterProvider, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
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
                        text: "Complaints Report",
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
                  child: Consumer<AdminProvider>(
                    builder: (context, adminPro, _) {
                      return ValueListenableBuilder<ReportFilterModel?>(
                        valueListenable: _appliedFiltersNotifier,
                        builder: (context, appliedFilters, _) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CustomSearchFieldForReports(
                                    controller:
                                        adminPro.complaintReportSearchQuery,
                                    width: 235,
                                    onChanged: (value) {},
                                  ),
                                  const SizedBox(width: 10),
                                  ReportFilterButton(
                                    onTap: () =>
                                        _openFilterDialog(context, adminPro),
                                    hasActiveFilters: appliedFilters != null,
                                  ),
                                  const SizedBox(width: 10),
                                  ReportSearchButton(
                                    onTap: () {
                                      adminPro.fetchInitialComplaintReport(
                                        queryText: adminPro
                                            .complaintReportSearchQuery.text
                                            .trim(),
                                        fromDate:
                                            adminPro.fromCustomerReportDate,
                                        toDate: adminPro.toCustomerReportDate,
                                        regionQuery: adminPro
                                            .selectedRegionForCustomerReport,
                                        routeQuery:
                                            adminPro.selectedRouteNoForReport,
                                        customerTypeQuery: adminPro
                                            .selectedCustomerTypeForReport,
                                        complaintType: null,
                                        staffType:
                                            adminPro.selectedStaffTypeReport,
                                        customerName: adminPro
                                            .selectedCustomerNameForReport,
                                      );
                                    },
                                  ),
                                  const Spacer(),
                                  RefreshButton(
                                    onTap: () {
                                      _appliedFiltersNotifier.value = null;
                                      adminPro.clearComplaintsReports();
                                      context
                                          .read<CustomerCareWebMainProvider>()
                                          .selectedComplaintType
                                          .value = null;
                                    },
                                  ),
                                  const SizedBox(width: 10),
                                  ExcelDownloadButton(
                                    onTap: () {
                                      adminPro
                                          .downloadFilteredComplaintReportAsExcelApi(
                                        fromCustomerReportDate:
                                            adminPro.fromCustomerReportDate,
                                        toCustomerReportDate:
                                            adminPro.toCustomerReportDate,
                                        regionQuery: adminPro
                                            .selectedRegionForCustomerReport,
                                        routeQuery:
                                            adminPro.selectedRouteNoForReport,
                                        customerTypeQuery: adminPro
                                            .selectedCustomerTypeForReport,
                                        complaintType: context
                                            .read<CustomerCareWebMainProvider>()
                                            .selectedComplaintType
                                            .value
                                            ?.name,
                                        staffType:
                                            adminPro.selectedStaffTypeReport,
                                        customerName: adminPro
                                            .selectedCustomerNameForReport,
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
                      );
                    },
                  ),
                ),

                // Data Table
                Expanded(
                  child: Consumer<AdminProvider>(builder: (context, adPro, _) {
                    return const ComplaintsReportTable();
                  }),
                ),

                Consumer<AdminProvider>(builder: (context, adPro, _) {
                  return adPro.filterComplaintReportList.isNotEmpty
                      ? Container(
                          width: width,
                          color: clFFFFFF,
                          child: const Padding(
                            padding: EdgeInsets.only(top: 10.0),
                            child: Center(child: paginationWidget()),
                          ),
                        )
                      : const SizedBox();
                }),
              ],
            );
          },
        ),
      ),
    );
  }
}

class ComplaintsReportTable extends StatelessWidget {
  const ComplaintsReportTable({super.key});

  @override
  Widget build(BuildContext context) {
    final serviceProvider = Provider.of<AdminProvider>(context);
    final DateFormat fmt = DateFormat('dd/MM/yyyy');

    if (serviceProvider.isLoadingComplaintReport) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
        ),
      );
    }

    if (serviceProvider.filterComplaintReportList.isEmpty) {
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
      'Complained Category',
      'Assigned Staff',
      'Staff Name',
      'Complaint Brief',
      'Status'
    ];

    final List<double> colWidths = [];
    for (var col in columns) {
      if (col == 'SL')
        colWidths.add(60);
      else if (col == 'Customer Name' || col == 'Complaint Brief')
        colWidths.add(200);
      else if (col == 'Complained Category' || col == 'Staff Name')
        colWidths.add(180);
      else if (col == 'Customer Type' ||
          col == 'Mobile Number' ||
          col == 'Assigned Staff')
        colWidths.add(150);
      else
        colWidths.add(120);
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
                        style: _headerStyle,
                      ),
                    );
                  }),
                ),
              ),
              Expanded(
                child: Consumer<AdminProvider>(builder: (context, adPro, _) {
                  return ListView.builder(
                    itemCount: adPro.filterComplaintReportList.length,
                    itemExtent: 52,
                    itemBuilder: (context, index) {
                      final req = adPro.filterComplaintReportList[index];
                      final rowColor =
                          index.isEven ? Colors.white : const Color(0xFFF5F5F5);

                      final List<String> cellValues = [
                        '${(adPro.complaintReportCurrentPageIndex * adPro.complaintReportPageSize) + index + 1}',
                        req.region,
                        req.routeNumber,
                        req.customerType,
                        req.customerName,
                        req.customerId,
                        req.customerPhone,
                        _formatDate(req.ticketRaisedDate, fmt),
                        req.complaintCategory,
                        req.assignedStaff,
                        req.assignedToStaffName.join(','),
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
                          children:
                              List.generate(cellValues.length, (colIndex) {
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
                  );
                }),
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

  static String _formatDate(DateTime? date, DateFormat fmt) {
    return date != null ? fmt.format(date) : '';
  }
}

class paginationWidget extends StatelessWidget {
  const paginationWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer2<AdminProvider, CustomerCareWebMainProvider>(
      builder: (context, provider, carePro, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.complaintReportDocCount,
          pageSize: provider.complaintReportPageSize,
          currentPageIndex: provider.complaintReportCurrentPageIndex,
          isLoading: provider.isLoadingComplaintReport,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchComplaintReportAtPage(
              pageIndex,
              queryText: provider.complaintReportSearchQuery.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
              regionQuery: provider.selectedRegionForCustomerReport,
              routeQuery: provider.selectedRouteNoForReport,
              customerTypeQuery: provider.selectedCustomerTypeForReport,
              complaintType: carePro.selectedComplaintType.value?.name,
              staffType: provider.selectedStaffTypeReport,
              customerName: provider.selectedCustomerNameForReport,
            );
          },
          onPreviousPage: () {
            provider.fetchComplaintReportAtPage(
              provider.complaintReportCurrentPageIndex - 1,
              queryText: provider.complaintReportSearchQuery.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
              regionQuery: provider.selectedRegionForCustomerReport,
              routeQuery: provider.selectedRouteNoForReport,
              customerTypeQuery: provider.selectedCustomerTypeForReport,
              complaintType: carePro.selectedComplaintType.value?.name,
              staffType: provider.selectedStaffTypeReport,
              customerName: provider.selectedCustomerNameForReport,
            );
          },
          onNextPage: (callType) {
            provider.fetchComplaintReportAtPage(
              provider.complaintReportCurrentPageIndex + 1,
              queryText: provider.complaintReportSearchQuery.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
              regionQuery: provider.selectedRegionForCustomerReport,
              routeQuery: provider.selectedRouteNoForReport,
              customerTypeQuery: provider.selectedCustomerTypeForReport,
              complaintType: carePro.selectedComplaintType.value?.name,
              staffType: provider.selectedStaffTypeReport,
              customerName: provider.selectedCustomerNameForReport,
            );
          },
          // Optional: Customize colors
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
