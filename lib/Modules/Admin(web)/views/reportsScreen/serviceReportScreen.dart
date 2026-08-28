import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ServiceReportScreen extends StatelessWidget {
  ServiceReportScreen({super.key});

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
          // Enabled filters for Service Report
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
            return adminPro.routeDetailsList
                .where((r) => r.region == region)
                .map((e) => e.routeNo)
                .where((no) => no.isNotEmpty)
                .toSet()
                .toList()
              ..sort();
          },
          customerTypes: const [
            'Residence Customer',
            'Corporate customer',
            'Watchman',
            'Shop',
          ],
          staffTypes: const [
            'SALESMAN',
            'SALES EXECUTIVE',
            'DRIVER',
          ],
          staffs: (adminPro.addedByReportList.isNotEmpty
                  ? adminPro.addedByReportList
                  : adminPro.serviceRequestReportList
                      .map((e) => e.addedBy ?? e.salesMan)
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
      adminPro.setSelectedAddedByReport(result.staff);

      adminPro.fetchInitialServiceRequests();
    }
  }

  @override
  Widget build(BuildContext context) {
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
                              height: 40,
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
                        text: "Service Report",
                        fontSize: 22,
                        fontweight: FontWeight.w500,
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
                                        adminPro.serviceRequestSearchQuery,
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
                                      adminPro.fetchInitialServiceRequests();
                                    },
                                  ),
                                  const Spacer(),
                                  ReportActionButton(
                                    icon: Icons.refresh,
                                    onTap: () {
                                      _appliedFiltersNotifier.value = null;
                                      adminPro.clearServiceRequestReports();
                                    },
                                  ),
                                  const SizedBox(width: 10),
                                  ReportActionButton(
                                    icon: Icons.table_view_outlined,
                                    onTap: adminPro.isDownloadingServiceReport
                                        ? () {}
                                        : () => adminPro
                                            .downloadFilteredServiceReportAsExceladmin(),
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
                  child: Container(
                    child:
                        Consumer<AdminProvider>(builder: (context, adPro, _) {
                      return const ServiceRequestReportTable();
                    }),
                  ),
                ),

                Consumer<AdminProvider>(builder: (context, adPro, _) {
                  return Container(
                    width: MediaQuery.of(context).size.width,
                    color: clFFFFFF,
                    child: const Padding(
                      padding: EdgeInsets.only(top: 10.0),
                      child: Center(child: paginationWidget()),
                    ),
                  );
                }),
              ],
            );
          },
        ),
      ),
    );
  }
}

class ServiceRequestReportTable extends StatelessWidget {
  const ServiceRequestReportTable({super.key});

  @override
  Widget build(BuildContext context) {
    final serviceProvider = Provider.of<AdminProvider>(context);
    final DateFormat fmt = DateFormat('dd/MM/yyyy');

    if (serviceProvider.isLoadingServiceRequest) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
        ),
      );
    }

    if (serviceProvider.serviceRequestReportList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
      );
    }

    final List<String> columns = [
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
      'Service Amount'
    ];
    final List<double> colWidths = [];
    for (var col in columns) {
      if (col == 'SL')
        colWidths.add(60);
      else if (col == 'Complaint Brief' || col == 'Customer Name')
        colWidths.add(200);
      else if (col == 'Complaint' ||
          col == 'Spare Parts' ||
          col == 'Product Type' ||
          col == 'Product')
        colWidths.add(150);
      else if (col == 'Region' || col == 'Salesman' || col == 'Technician')
        colWidths.add(150);
      else if (col.contains('Date'))
        colWidths.add(120);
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
                    itemCount: adPro.serviceRequestReportList.length,
                    itemExtent: 52,
                    itemBuilder: (context, index) {
                      final req = adPro.serviceRequestReportList[index];
                      final rowColor = index.isEven
                          ? Colors.white
                          : const Color(0xFFF5F5F5);

                      final spareParts = req.spareParts.isEmpty
                          ? '-'
                          : req.spareParts
                              .map((p) =>
                                  '${p.productName} x${p.requestedQuantity}')
                              .join(', ');

                      final List<String> cellValues = [
                        '${(adPro.serviceRequestCurrentPageIndex * adPro.serviceRequestPageSize) + index + 1}',
                        req.products['PRODUCT_NAME'] ?? '',
                        req.productSerialNumber ?? '-',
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
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.serviceRequestDocCount,
          pageSize: provider.serviceRequestPageSize,
          currentPageIndex: provider.serviceRequestCurrentPageIndex,
          isLoading: provider.isLoadingServiceRequest,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchServiceRequestsAtPage(
              pageIndex,
            );
          },
          onPreviousPage: () {
            provider.fetchServiceRequestsAtPage(
              provider.serviceRequestCurrentPageIndex - 1,
            );
          },
          onNextPage: (callType) {
            provider.fetchServiceRequestsAtPage(
              provider.serviceRequestCurrentPageIndex + 1,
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
