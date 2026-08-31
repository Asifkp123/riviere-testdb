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
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Customer Care (Web)/modalClass/modals.dart';

class DepositReportScreen extends StatefulWidget {
  const DepositReportScreen({super.key});

  @override
  State<DepositReportScreen> createState() => _DepositReportScreenState();
}

class _DepositReportScreenState extends State<DepositReportScreen> {
  final ValueNotifier<ReportFilterModel?> _appliedFiltersNotifier =
      ValueNotifier<ReportFilterModel?>(null);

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
    'Active Date'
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
          // Enabled filters for Deposit Report
          showDate: true,
          showRegion: true,
          showRoute: true,
          showCustomerType: true,
          showServiceDay: true,
          showBuildingDetails: true,
          showStaffType: true,
          showStaff: true,
          // Disabled unused filters
          showProduct: false,
          showLocation: false,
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
          serviceDays: const [
            'Monday',
            'Tuesday',
            'Wednesday',
            'Thursday',
            'Saturday',
            'Sunday',
          ],
          buildingNames: adminPro.depositReportBuildingNameList,
          buildingNumbers: adminPro.depositReportBuildingNumberList,
          staffTypes: const [
            'Sales Man',
            'Sales Executive',
            'Driver',
            'Customer Care',
          ],
          staffs: adminPro.filterDepositReportList
              .map((e) => e.customerName)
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
      adminPro.setSelectedServiceDayForCustomerReport(
          result.serviceDay ?? 'Service Day');
      adminPro.buildingNameForDepositReportController.text =
          result.buildingName ?? '';
      adminPro.buildingNumberForDepositReportController.text =
          result.buildingNumber ?? '';
      adminPro.setSelectedStaffTypeReport(result.staffType ?? 'Staff Type');
      adminPro.updateSelectedValue(result.staff ?? '');

      await adminPro.fetchInitialDepositReport(
        queryText: adminPro.depositReportSearchQuery.text.trim(),
        customerTypeQuery: adminPro.selectedCustomerTypeForReport,
        regionQuery: adminPro.selectedRegionForCustomerReport,
        routeQuery: adminPro.selectedRouteNoForReport,
        serviceDay: adminPro.selectedServiceDayForReport,
        buildingName: adminPro.buildingNameForDepositReportController.text,
        buildingNumber: adminPro.buildingNumberForDepositReportController.text,
        fromDate: adminPro.fromCustomerReportDate,
        toDate: adminPro.toCustomerReportDate,
        staffType: adminPro.selectedStaffTypeReport,
        staffName: adminPro.selectedValueforreport,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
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
                child: ValueListenableBuilder<ReportFilterModel?>(
                  valueListenable: _appliedFiltersNotifier,
                  builder: (context, appliedFilters, _) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CustomSearchFieldForReports(
                              controller: adminPro.depositReportSearchQuery,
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
                                adminPro.fetchInitialDepositReport(
                                  queryText: adminPro
                                      .depositReportSearchQuery.text
                                      .trim(),
                                  customerTypeQuery: adminPro
                                      .selectedCustomerTypeForReport,
                                  regionQuery: adminPro
                                      .selectedRegionForCustomerReport,
                                  routeQuery: adminPro
                                      .selectedRouteNoForReport,
                                  serviceDay: adminPro
                                      .selectedServiceDayForReport,
                                  buildingName: adminPro
                                      .buildingNameForDepositReportController
                                      .text,
                                  buildingNumber: adminPro
                                      .buildingNumberForDepositReportController
                                      .text,
                                  fromDate: adminPro.fromCustomerReportDate,
                                  toDate: adminPro.toCustomerReportDate,
                                  staffType: adminPro.selectedStaffTypeReport,
                                  staffName:
                                      adminPro.selectedValueforreport,
                                );
                              },
                            ),
                            const Spacer(),
                            RefreshButton(
                              onTap: () {
                                _appliedFiltersNotifier.value = null;
                                adminPro.clearDepositReportModelReports();
                              },
                            ),
                            const SizedBox(width: 10),
                            ExcelDownloadButton(
                              onTap: () {
                                if (adminPro
                                    .filterDepositReportList.isNotEmpty) {
                                  adminPro
                                      .downloadFilteredDepositReportModelReportAsExcelApi(
                                    queryText: adminPro
                                        .depositReportSearchQuery.text,
                                    customerTypeQuery: adminPro
                                        .selectedCustomerTypeForReport,
                                    regionQuery: adminPro
                                        .selectedRegionForCustomerReport,
                                    routeQuery:
                                        adminPro.selectedRouteNoForReport,
                                    serviceDay: adminPro
                                        .selectedServiceDayForReport,
                                    buildingNameQuery: adminPro
                                        .buildingNameForDepositReportController
                                        .text,
                                    buildingNumberQuery: adminPro
                                        .buildingNumberForDepositReportController
                                        .text,
                                    fromDate:
                                        adminPro.fromCustomerReportDate,
                                    toDate: adminPro.toCustomerReportDate,
                                    staffType:
                                        adminPro.selectedStaffTypeReport,
                                    staffName:
                                        adminPro.selectedValueforreport,
                                  );
                                }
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

              // Data Table
              Expanded(
                child: Container(
                  color: clFFFFFF,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _buildDataTable(headingsForDepositReport,
                      adminPro.filterDepositReportList, context),
                ),
              ),

              // Pagination Row
              Center(
                child: adminPro.filterDepositReportList.isNotEmpty
                    ? const Padding(
                        padding: EdgeInsets.all(16),
                        child: paginationWidget(),
                      )
                    : const SizedBox(),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildDataTable(List<String> columns, List<DepositReportModel> rows,
      BuildContext context) {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    if (adminPro.isLoadingDepositReport) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
        ),
      );
    }

    if (adminPro.filterDepositReportList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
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
                  itemCount: adminPro.filterDepositReportList.length,
                  itemExtent: 52,
                  itemBuilder: (context, index) {
                    final model = adminPro.filterDepositReportList[index];
                    int safeInt(dynamic value) {
                      if (value == null) return 0;
                      if (value is int) return value;
                      if (value is double) return value.toInt();
                      if (value is String) return int.tryParse(value) ?? 0;
                      return 0;
                    }

                    int depositQty =
                        safeInt(model.fiveGallonBottle?["DEPOSIT"]);
                    int depositPrice =
                        safeInt(model.fiveGallonBottle?["DEPOSIT_PRICE"]);
                    int totalDepositAmount = depositQty * depositPrice;

                    final rowColor = index.isEven ? Colors.white : whiteF5F5;

                    final List<String> cellValues = [
                      model.serialNumber.toString(),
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
                      DateFormat('dd/MM/yyyy')
                          .format(model.activeDate ?? DateTime.now()),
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
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Text(
                                cellValues[colIndex],
                                style: const TextStyle(
                                  color: Color(0xFF545454),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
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

class paginationWidget extends StatelessWidget {
  const paginationWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.depositReportDocCount,
          pageSize: provider.depositReportPageSize,
          currentPageIndex: provider.depositReportCurrentPageIndex,
          isLoading: provider.isLoadingDepositReport,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchDepositReportAtPage(pageIndex,
                customerTypeQuery: provider.selectedCustomerTypeForReport,
                queryText: provider.depositReportSearchQuery.text,
                regionQuery: provider.selectedRegionForCustomerReport,
                routeQuery: provider.selectedRouteNoForReport,
                serviceDay: provider.selectedServiceDayForReport,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
                staffType: provider.selectedStaffTypeReport,
                staffName: provider.selectedValueforreport);
          },
          onPreviousPage: () {
            provider.fetchDepositReportAtPage(
                provider.depositReportCurrentPageIndex - 1,
                customerTypeQuery: provider.selectedCustomerTypeForReport,
                queryText: provider.depositReportSearchQuery.text,
                regionQuery: provider.selectedRegionForCustomerReport,
                routeQuery: provider.selectedRouteNoForReport,
                serviceDay: provider.selectedServiceDayForReport,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
                staffType: provider.selectedStaffTypeReport,
                staffName: provider.selectedValueforreport);
          },
          onNextPage: (callType) {
            provider.fetchDepositReportAtPage(
                provider.depositReportCurrentPageIndex + 1,
                customerTypeQuery: provider.selectedCustomerTypeForReport,
                queryText: provider.depositReportSearchQuery.text,
                regionQuery: provider.selectedRegionForCustomerReport,
                routeQuery: provider.selectedRouteNoForReport,
                serviceDay: provider.selectedServiceDayForReport,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
                staffType: provider.selectedStaffTypeReport,
                staffName: provider.selectedValueforreport);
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
