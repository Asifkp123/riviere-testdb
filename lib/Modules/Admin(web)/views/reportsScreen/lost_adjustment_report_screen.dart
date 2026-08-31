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
import 'package:riviere/Modules/Admin(web)/models/lost_adjustment_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class LostAdjustmentReportScreen extends StatelessWidget {
  final String? userRole;
  final String? branchRegion;
  LostAdjustmentReportScreen({super.key, this.userRole, this.branchRegion});

  final ValueNotifier<ReportFilterModel?> _appliedFiltersNotifier =
      ValueNotifier<ReportFilterModel?>(null);

  final List<String> headings = [
    'SL',
    'Date & Time',
    'Region',
    'Route',
    'Staff Type',
    'Staff Name',
    'Customer Name',
    'Customer ID',
    'Phone Number',
    // 'Service Day',
    'Product',
    'Quantity',
  ];

  void _openFilterDialog(
    BuildContext context,
    AdminProvider adPro,
    ReportsProvider adminPro,
  ) async {
    final result = await showDialog<ReportFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return ReportFilterDialog(
          initialFilter: _appliedFiltersNotifier.value,
          // Enabled filters for Lost Adjustment Report
          showDate: true,
          showRegion: userRole != 'Branch Manager',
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
          regions: adPro.regionListForRepost,
          routes: adPro.routeDetailsList
              .map((e) => e.routeNo)
              .where((no) => no.isNotEmpty)
              .toSet()
              .toList()
            ..sort(),
          onGetRoutesByRegion: (region) {
            final reg = userRole == 'Branch Manager'
                ? branchRegion
                : (region == null || region == 'All' ? null : region);
            if (reg == null) {
              return adPro.routeDetailsList
                  .map((e) => e.routeNo)
                  .where((no) => no.isNotEmpty)
                  .toSet()
                  .toList()
                ..sort();
            }
            return adPro.getRoutesByRegion(context, reg);
          },
          serviceDays: const [
            'Monday',
            'Tuesday',
            'Wednesday',
            'Thursday',
            'Saturday',
            'Sunday',
          ],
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
          staffs: (adminPro.filteredLostAdjustmentReportList
                  .map((e) => e.customerName)
                  .where((name) => name.isNotEmpty)
                  .toSet()
                  .toList())
              ..sort(),
        );
      },
    );

    if (result != null) {
      _appliedFiltersNotifier.value = result.hasAnyFilter ? result : null;

      if (result.dateRange != null) {
        adPro.fromEnquiryReportDate = result.dateRange!.start;
        adPro.toEnquiryReportDate = result.dateRange!.end;
      } else {
        adPro.fromEnquiryReportDate = null;
        adPro.toEnquiryReportDate = null;
      }
      if (userRole != 'Branch Manager') {
        adPro.selectedRegionForCustomerReport = result.region ?? 'Region';
      }
      adPro.setSelectedRouteForCustomerReport(result.route ?? 'Route');
      adPro.setSelectedServiceDayForCustomerReport(
          result.serviceDay ?? 'Service Day');
      adPro.setSelecteedCustomerTypeForCustomerReport(
          result.customerType ?? 'Customer Type');
      adPro.setSelectedStaffTypeReport(result.staffType ?? 'Staff Type');
      adPro.updateSelectedValue(result.staff ?? '');

      await adminPro.fetchInitialLostAdjustmentReport(
        staff: adPro.selectedValueforreport,
        deliveryDay: adPro.selectedServiceDayForReport,
        customerTypeQuery: adPro.selectedCustomerTypeForReport,
        regionQuery: userRole == 'Branch Manager'
            ? branchRegion
            : adPro.selectedRegionForCustomerReport,
        fromDate: adPro.fromEnquiryReportDate,
        toDate: adPro.toEnquiryReportDate,
        routeNumber: adPro.selectedRouteNoForReport,
        queryText: adminPro.lostAdjustmentSearchController.text.trim(),
        staffType: adPro.selectedStaffTypeReport,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final adProForInit = Provider.of<AdminProvider>(context, listen: false);
    final reportsProForInit = Provider.of<ReportsProvider>(context, listen: false);
    if (userRole == 'Branch Manager' && branchRegion != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (adProForInit.selectedRegionForCustomerReport != branchRegion) {
          adProForInit.selectedRegionForCustomerReport = branchRegion!;
          adProForInit.getRoutesByRegion(context, branchRegion!);
          reportsProForInit.fetchInitialLostAdjustmentReport(
            staff: adProForInit.selectedValueforreport,
            deliveryDay: adProForInit.selectedServiceDayForReport,
            customerTypeQuery: adProForInit.selectedCustomerTypeForReport,
            regionQuery: branchRegion,
            fromDate: adProForInit.fromEnquiryReportDate,
            toDate: adProForInit.toEnquiryReportDate,
            routeNumber: reportsProForInit.selectedRouteNoForReport,
            queryText: reportsProForInit.lostAdjustmentSearchController.text,
            staffType: adProForInit.selectedStaffTypeReport,
          );
        }
      });
    }

    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Consumer2<ReportsProvider, AdminProvider>(
        builder: (context, adminPro, adPro, _) {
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
                    if (!sidebarProvider.isReportSidebarVisible)
                      Container(
                        height: 20,
                        width: 40,
                        decoration: BoxDecoration(
                          color: whiteF4F5,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: InkWell(
                            onTap: sidebarProvider.toggleReportSidebarVisibility,
                            child: Image.asset(
                              'assets/web/arrow-right-double.png',
                              scale: 4,
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(width: 16),
                    Text_Widget(
                      text: "Lost Adjustment Report",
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
                                  adminPro.lostAdjustmentSearchController,
                              width: 235,
                              onChanged: (value) {},
                            ),
                            const SizedBox(width: 10),
                            ReportFilterButton(
                              onTap: () =>
                                  _openFilterDialog(context, adPro, adminPro),
                              hasActiveFilters: appliedFilters != null,
                            ),
                            const SizedBox(width: 10),
                            ReportSearchButton(
                              onTap: () =>
                                  adminPro.fetchInitialLostAdjustmentReport(
                                staff: adPro.selectedValueforreport,
                                deliveryDay:
                                    adPro.selectedServiceDayForReport,
                                customerTypeQuery:
                                    adPro.selectedCustomerTypeForReport,
                                regionQuery: userRole == 'Branch Manager'
                                    ? branchRegion
                                    : adPro.selectedRegionForCustomerReport,
                                fromDate: adPro.fromEnquiryReportDate,
                                toDate: adPro.toEnquiryReportDate,
                                routeNumber:
                                    adPro.selectedRouteNoForReport,
                                queryText: adminPro
                                    .lostAdjustmentSearchController.text
                                    .trim(),
                                staffType: adPro.selectedStaffTypeReport,
                              ),
                            ),
                            const Spacer(),
                            RefreshButton(
                              onTap: () {
                                _appliedFiltersNotifier.value = null;
                                adminPro.refreshLostAdjustmentReport(adPro);
                              },
                            ),
                            const SizedBox(width: 10),
                            ExcelDownloadButton(
                              onTap: () =>
                                  adminPro.exportAllLostAdjustmentExcelApi(
                                queryText: adminPro
                                    .lostAdjustmentSearchController.text
                                    .trim(),
                                regionQuery: userRole == 'Branch Manager'
                                    ? branchRegion
                                    : adPro.selectedRegionForCustomerReport,
                                customerTypeQuery:
                                    adPro.selectedCustomerTypeForReport,
                                routeNumber:
                                    adPro.selectedRouteNoForReport,
                                deliveryDay:
                                    adPro.selectedServiceDayForReport,
                                staff: adPro.selectedValueforreport,
                                fromDate: adPro.fromEnquiryReportDate,
                                toDate: adPro.toEnquiryReportDate,
                                staffType: adPro.selectedStaffTypeReport,
                              ),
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
                  child: _buildDataTable(
                    headings,
                    _convertToRows(
                        adminPro.filteredLostAdjustmentReportList),
                    context,
                  ),
                ),
              ),

              Consumer<ReportsProvider>(
                builder: (context, p, _) {
                  return Padding(
                    padding: const EdgeInsets.all(16),
                    child: p.isLoadingLostAdjustment
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(color: blue0DED),
                          )
                        : PaginationLostAdjustmentWidget(
                            userRole: userRole,
                            branchRegion: branchRegion,
                          ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }

  /// 🔹 TABLE ROW MAPPER
  List<List<String>> _convertToRows(
      List<LostAdjustmentCustomerReportModel> list) {
    List<List<String>> finalRows = [];

    for (var entry in list.asMap().entries) {
      final e = entry.value;
       print(e.customerId);
       print('gfbhjbhdbsfhbhjf');
      // If no products → still show one row
      if (e.lostProducts.isEmpty) {
        finalRows.add([
          e.serialNo.toString(),
          DateFormat('dd-MM-yyyy hh:mm a').format(e.dateTime),
          e.region,
          e.route,
          e.staff,
          e.salesExecutive,
          e.customerName,
          e.customerId,
          e.phoneNumber,
          // e.serviceDay,
          // '-', // Product
          '-', // Quantity
          '-', // Price
        ]);
      } else {
        for (int i = 0; i < e.lostProducts.length; i++) {
          final p = e.lostProducts[i];

          /// ✅ Quantity
          int quantity = p.quantity ?? 0;

          /// ✅ If facility quantity != 0 → price = 0
          double totalPrice = 0;

          finalRows.add([
            i == 0 ? e.serialNo.toString() : '',
            i == 0 ? DateFormat('dd-MM-yyyy hh:mm a').format(e.dateTime) : '',
            i == 0 ? e.region : '',
            i == 0 ? e.route : '',
            i == 0 ? e.staff : '',
            i == 0 ? e.salesExecutive : '',
            i == 0 ? e.customerName : '',
            i == 0 ? e.customerId : '',
            i == 0 ? e.phoneNumber : '',
            // i == 0 ? e.serviceDay : '',
            p.productName ?? '',
            quantity.toString(),
          ]);
        }
      }
    }

    return finalRows;
  }

  Widget _buildCell(double width, int index, Widget child) {
    return Container(
      width: width + 20,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          right: const BorderSide(color: Colors.white, width: 1.5),
          left: index == 0
              ? const BorderSide(color: Colors.white, width: 1.5)
              : BorderSide.none,
        ),
      ),
      alignment: Alignment.centerLeft,
      child: child,
    );
  }

  /// 🔹 TABLE UI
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
      if (col == 'SL') colWidths.add(60);
      else if (col == 'Date & Time') colWidths.add(200);
      else if (col == 'Region') colWidths.add(120);
      else if (col == 'Route') colWidths.add(100);
      else if (col == 'Staff Type') colWidths.add(150);
      else if (col == 'Staff Name') colWidths.add(150);
      else if (col == 'Customer Name') colWidths.add(200);
      else if (col == 'Customer ID') colWidths.add(120);
      else if (col == 'Phone Number') colWidths.add(150);
      else if (col == 'Product') colWidths.add(200);
      else if (col == 'Quantity') colWidths.add(100);
      else colWidths.add(150);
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
                          right: const BorderSide(
                              color: Colors.white, width: 1.5),
                          left: index == 0
                              ? const BorderSide(color: Colors.white, width: 1.5)
                              : BorderSide.none,
                        ),
                      ),
                      alignment: Alignment.centerLeft,
                      child: Text(
                        columns[index],
                        style: GoogleFonts.poppins(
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
                  itemBuilder: (context, index) {
                    final rowColor = index.isEven ? clFFFFFF : whiteF7F7;

                    return IntrinsicHeight(
                      child: Container(
                        decoration: BoxDecoration(
                          color: rowColor,
                          border: const Border(
                            bottom: BorderSide(color: Colors.white, width: 1.5),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children:
                              List.generate(rows[index].length, (cellIndex) {
                            return _buildCell(
                              colWidths[cellIndex],
                              cellIndex,
                              Text(
                                rows[index][cellIndex],
                                style: GoogleFonts.poppins(
                                  color: black1111,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                ),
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
}

class PaginationLostAdjustmentWidget extends StatelessWidget {
  final String? userRole;
  final String? branchRegion;
  const PaginationLostAdjustmentWidget({super.key, this.userRole, this.branchRegion});

  @override
  Widget build(BuildContext context) {
    return Consumer2<ReportsProvider, AdminProvider>(
      builder: (context, p, ap, _) {
        return FirestorePaginationWidget(
          totalDocCount: p.lostAdjustmentDocCount,
          pageSize: p.lostAdjustmentPageSize,
          currentPageIndex: p.lostAdjustmentCurrentPageIndex,
          isLoading: p.isLoadingLostAdjustment,
          onPageSelected: (i, _) => p.fetchLostAdjustmentReportAtPage(
            i,
            customerTypeQuery: ap.selectedCustomerTypeForReport,
            regionQuery: userRole == 'Branch Manager'
                ? branchRegion
                : ap.selectedRegionForCustomerReport,
            fromDate: ap.fromEnquiryReportDate,
            toDate: ap.toEnquiryReportDate,
            routeNumber: ap.selectedRouteNoForReport,
            staff: ap.selectedValueforreport,
            deliveryDay: ap.selectedServiceDayForReport,
            queryText: p.lostAdjustmentSearchController.text,
            staffType: ap.selectedStaffTypeReport,
          ),
          onPreviousPage: () => p.fetchLostAdjustmentReportAtPage(
            p.lostAdjustmentCurrentPageIndex - 1,
            customerTypeQuery: ap.selectedCustomerTypeForReport,
            regionQuery: userRole == 'Branch Manager'
                ? branchRegion
                : ap.selectedRegionForCustomerReport,
            fromDate: ap.fromEnquiryReportDate,
            toDate: ap.toEnquiryReportDate,
            routeNumber: ap.selectedRouteNoForReport,
            staff: ap.selectedValueforreport,
            deliveryDay: ap.selectedServiceDayForReport,
            queryText: p.lostAdjustmentSearchController.text,
            staffType: ap.selectedStaffTypeReport,
          ),
          onNextPage: (_) => p.fetchLostAdjustmentReportAtPage(
            p.lostAdjustmentCurrentPageIndex + 1,
            customerTypeQuery: ap.selectedCustomerTypeForReport,
            regionQuery: userRole == 'Branch Manager'
                ? branchRegion
                : ap.selectedRegionForCustomerReport,
            fromDate: ap.fromEnquiryReportDate,
            toDate: ap.toEnquiryReportDate,
            routeNumber: ap.selectedRouteNoForReport,
            staff: ap.selectedValueforreport,
            deliveryDay: ap.selectedServiceDayForReport,
            queryText: p.lostAdjustmentSearchController.text,
            staffType: ap.selectedStaffTypeReport,
          ),
          callType: '',
        );
      },
    );
  }
}
