import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/models/shifted_customers_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ShiftedCustomersReportScreen extends StatefulWidget {
  const ShiftedCustomersReportScreen({super.key});

  @override
  State<ShiftedCustomersReportScreen> createState() =>
      _ShiftedCustomersReportScreenState();
}

class _ShiftedCustomersReportScreenState
    extends State<ShiftedCustomersReportScreen> {
  final ValueNotifier<ReportFilterModel?> _appliedFiltersNotifier =
      ValueNotifier<ReportFilterModel?>(null);

  final List<String> headingsForShiftCustomer = const [
    'SL',
    'Previous Region',
    'Previous Route',
    'Date&Time',
    'Staff Type',
    'Staff Name',
    'Previous Customer Type',
    'Customer Name',
    'Customer ID',
    'Phone Number',
    'Service Day',
    'DSR Bottles',
    'Building Name',
    'Floor',
    'Room Number',
    'Shifted Region',
    'Shifted Route',
    'Shifted Address',
    'Shifted Building Name',
    'Shifted Building Number',
    'Shifted Floor',
    'Shifted Room Number',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      if (adminPro.regionListForRepost.length <= 1) {
        adminPro.fetchRegionsFromFirestore();
      }
    });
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
          initialFilter: _appliedFiltersNotifier.value,
          // Enabled filters for Shifted Customers Report
          showDate: true,
          showRegion: true,
          showRoute: true,
          showCustomerType: true,
          showStaffType: true,
          showStaff: true,
          // Disabled unused filters
          showServiceDay: false,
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
          customerTypes: const [
            'Residence Customer',
            'Residence',
            'Corporate customer',
            'Watch Man',
            'Shop',
          ],
          staffTypes: const [
            'Sales Man',
            'Sales Executive',
            'Driver',
            'Customer Care',
          ],
          staffs: adminPro.filterShiftedCustomerReportList
              .map((e) => e.customerName)
              .where((name) => name.isNotEmpty)
              .toSet()
              .toList(),
        );
      },
    );

    if (result != null) {
      _appliedFiltersNotifier.value = result.hasAnyFilter ? result : null;

      if (result.dateRange != null) {
        adminPro.fromEnquiryReportDate = result.dateRange!.start;
        adminPro.toEnquiryReportDate = result.dateRange!.end;
      } else {
        adminPro.fromEnquiryReportDate = null;
        adminPro.toEnquiryReportDate = null;
      }
      adminPro.selectedRegionForCustomerReport = result.region ?? 'Region';
      adminPro.setSelectedRouteForCustomerReport(result.route ?? 'Route');
      adminPro.setSelecteedCustomerTypeForCustomerReport(
          result.customerType ?? 'Customer Type');
      adminPro.setSelectedStaffTypeReport(result.staffType ?? 'Staff Type');
      adminPro.setSelectedShiftedCustomerName(result.staff ?? '');

      await adminPro.fetchInitialShiftedCustomerReport(
        customerTypeQuery: adminPro.selectedCustomerTypeForReport,
        regionQuery: adminPro.selectedRegionForCustomerReport,
        shiftedRegionQuery: adminPro.selectedShiftedRegionForCustomerReport,
        queryText: adminPro.shiftedCustomerSearchController.text,
        fromDate: adminPro.fromEnquiryReportDate,
        toDate: adminPro.toEnquiryReportDate,
        routeNumber: adminPro.selectedRouteNoForReport,
        shiftedRouteNumber: adminPro.selectedShiftedRouteNoForReport,
        staffType: adminPro.selectedStaffTypeReport,
        salesExecutiveQuery: adminPro.selectedExecutive,
        customerNameQuery: adminPro.selectedShiftedCustomerName,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Consumer<AdminProvider>(
        builder: (context, adminPro, child) {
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
                      text: "Shifted Customers Report",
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
                                  adminPro.shiftedCustomerSearchController,
                              width: 235,
                              onChanged: (value) {},
                            ),
                            const SizedBox(width: 10),
                            ReportFilterButton(
                              onTap: () => _openFilterDialog(context, adminPro),
                              hasActiveFilters: appliedFilters != null,
                            ),
                            const SizedBox(width: 10),
                            ReportSearchButton(
                              onTap: () {
                                adminPro.fetchInitialShiftedCustomerReport(
                                  customerTypeQuery:
                                      adminPro.selectedCustomerTypeForReport,
                                  regionQuery:
                                      adminPro.selectedRegionForCustomerReport,
                                  shiftedRegionQuery: adminPro
                                      .selectedShiftedRegionForCustomerReport,
                                  queryText: adminPro
                                      .shiftedCustomerSearchController.text,
                                  fromDate: adminPro.fromEnquiryReportDate,
                                  toDate: adminPro.toEnquiryReportDate,
                                  routeNumber:
                                      adminPro.selectedRouteNoForReport,
                                  shiftedRouteNumber: adminPro
                                      .selectedShiftedRouteNoForReport,
                                  staffType: adminPro.selectedStaffTypeReport,
                                  salesExecutiveQuery:
                                      adminPro.selectedExecutive,
                                  customerNameQuery:
                                      adminPro.selectedShiftedCustomerName,
                                );
                              },
                            ),
                            const Spacer(),
                            RefreshButton(
                              onTap: () {
                                _appliedFiltersNotifier.value = null;
                                adminPro.refreshShiftedCustomerReport();
                              },
                            ),
                            const SizedBox(width: 10),
                            ExcelDownloadButton(
                              isLoading:
                                  adminPro.isDownloadShiftCustomerExcel,
                              onTap: () {
                                adminPro
                                    .downloadFilteredShiftedCustomerAsExcelApi(
                                  adminPro.fromEnquiryReportDate,
                                  adminPro.toEnquiryReportDate,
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
                  child: _buildDataTable(
                    headingsForShiftCustomer,
                    convertShiftedCustomerReportToRows(
                        adminPro.filterShiftedCustomerReportList),
                    context,
                  ),
                ),
              ),

              // Pagination Row
              Padding(
                padding: const EdgeInsets.all(16),
                child: adminPro.isLoadingShiftedCustomer
                    ? const Center(
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: blue0DED,
                          ),
                        ),
                      )
                    : const PaginationShiftedWidget(),
              ),
            ],
          );
        },
      ),
    );
  }

  List<List<String>> convertShiftedCustomerReportToRows(
    List<ShiftedCustomerReportModel> reports,
  ) {
    return reports.map((report) {
      return [
        report.serialNo?.toString() ?? '-',
        report.region,
        report.route,
        report.dateTime != null
            ? DateFormat('dd-MM-yyyy hh:mm a').format(report.dateTime!)
            : '-',
        report.staff,
        report.salesExecutive,
        report.customerType,
        report.customerName,
        report.customerId,
        report.phoneNumber,
        report.serviceDay.join(', '),
        report.dsrBottles.toString(),
        report.buildingName,
        report.floor,
        report.roomNumber,
        report.shiftedRegion,
        report.shiftedRoute,
        report.shiftedAddress,
        report.shiftedBuildingName,
        report.shiftedBuildingNumber,
        report.shiftedFloor,
        report.shiftedRoomNumber,
      ];
    }).toList();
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
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
      );
    }

    final List<double> colWidths = [];
    for (var col in columns) {
      if (col == 'SL') {
        colWidths.add(60);
      } else if (col == 'Date&Time') {
        colWidths.add(180);
      } else if (col.contains('Name') || col.contains('Address')) {
        colWidths.add(200);
      } else if (col.contains('Phone') ||
          col.contains('Region') ||
          col.contains('Type')) {
        colWidths.add(150);
      } else if (col.contains('Route') ||
          col.contains('Floor') ||
          col.contains('Number') ||
          col.contains('ID') ||
          col.contains('Bottles') ||
          col.contains('Day')) {
        colWidths.add(120);
      } else {
        colWidths.add(150);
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
                  itemExtent: 52,
                  itemBuilder: (context, index) {
                    final rowColor = index.isEven ? clFFFFFF : whiteF7F7;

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
                                  fontSize: 15,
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

class PaginationShiftedWidget extends StatelessWidget {
  const PaginationShiftedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.shiftedCustomerDocCount,
          pageSize: provider.shiftedCustomerPageSize,
          currentPageIndex: provider.shiftedCustomerCurrentPageIndex,
          isLoading: provider.isLoadingShiftedCustomer,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchShiftedCustomerReportAtPage(
              pageIndex,
              routeNumber: provider.selectedRouteNoForReport,
              customerTypeQuery: provider.selectedCustomerTypeForReport,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: provider.shiftedCustomerSearchController.text,
              fromDate: provider.fromEnquiryReportDate,
              toDate: provider.toEnquiryReportDate,
              shiftedRegionQuery:
                  provider.selectedShiftedRegionForCustomerReport,
              shiftedRouteNumber:
                  provider.selectedShiftedRouteNoForReport,
              staffType: provider.selectedStaffTypeReport,
              salesExecutiveQuery: provider.selectedExecutive,
              customerNameQuery: provider.selectedShiftedCustomerName,
            );
          },
          onPreviousPage: () {
            provider.fetchShiftedCustomerReportAtPage(
              provider.shiftedCustomerCurrentPageIndex - 1,
              routeNumber: provider.selectedRouteNoForReport,
              customerTypeQuery: provider.selectedCustomerTypeForReport,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: provider.shiftedCustomerSearchController.text,
              fromDate: provider.fromEnquiryReportDate,
              toDate: provider.toEnquiryReportDate,
              shiftedRegionQuery:
                  provider.selectedShiftedRegionForCustomerReport,
              shiftedRouteNumber:
                  provider.selectedShiftedRouteNoForReport,
              staffType: provider.selectedStaffTypeReport,
              salesExecutiveQuery: provider.selectedExecutive,
              customerNameQuery: provider.selectedShiftedCustomerName,
            );
          },
          onNextPage: (callType) {
            provider.fetchShiftedCustomerReportAtPage(
              provider.shiftedCustomerCurrentPageIndex + 1,
              routeNumber: provider.selectedRouteNoForReport,
              customerTypeQuery: provider.selectedCustomerTypeForReport,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: provider.shiftedCustomerSearchController.text,
              fromDate: provider.fromEnquiryReportDate,
              toDate: provider.toEnquiryReportDate,
              shiftedRegionQuery:
                  provider.selectedShiftedRegionForCustomerReport,
              shiftedRouteNumber:
                  provider.selectedShiftedRouteNoForReport,
              staffType: provider.selectedStaffTypeReport,
              salesExecutiveQuery: provider.selectedExecutive,
              customerNameQuery: provider.selectedShiftedCustomerName,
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
