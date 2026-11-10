import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/report_section_widgets.dart';
import '../../../../Admin(web)/controllers/reports_provider.dart';
import '../../../../Admin(web)/models/coupon_customers_model.dart';
import '../../../Providers/branch_manager_provider.dart';

// ignore: must_be_immutable
class CouponCustomersReportBM extends StatelessWidget {
  CouponCustomersReportBM({super.key});

  List<String> headingsForCustomerConsumption = [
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Consumer3<ReportsProvider, DashboardScreenProviderForAdmin,
              BranchManagerProvider>(
          builder: (context345, reportsPro, sidebarProvider, adminPro, child) {
        return Column(
          children: [
            Container(
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
              decoration: BoxDecoration(
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: cl000000.withOpacity(0.12),
                    spreadRadius: 0,
                    blurRadius: 15,
                    offset: const Offset(1, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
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
                                )),
                          ),
                        )
                      : const SizedBox(),
                  sizedBoxWT16,
                  Text_Widget(
                    text: "Coupon Customers Report",
                    fontSize: 22,
                    fontweight: wt500,
                  ),
                ],
              ),
            ),
            sizedBoxHT10,
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  decoration: const BoxDecoration(
                    color: clFFFFFF,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 16),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            return Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              alignment: WrapAlignment.start,
                              crossAxisAlignment: WrapCrossAlignment.end,
                              children: [
                                CustomSearchField(
                                  width: sidebarProvider.isReportSidebarVisible
                                      ? 250
                                      : 350,
                                  controller:
                                      reportsPro.couponCustomerSearchController,
                                  hintText: 'Search Here',
                                ),
                                CustomFilterButton(
                                  text: reportsPro.fromDate != null
                                      ? DateFormat('dd/MM/yyyy')
                                          .format(reportsPro.fromDate!)
                                      : "From Date",
                                  onTap: () =>
                                      reportsPro.selectFromDate(context),
                                  trailingIcon: Icons.calendar_month,
                                  iconColor: const Color(0xff545454),
                                  width: !sidebarProvider.isReportSidebarVisible
                                      ? 160
                                      : 140,
                                ),
                                CustomFilterButton(
                                  text: reportsPro.toDate != null
                                      ? DateFormat('dd/MM/yyyy')
                                          .format(reportsPro.toDate!)
                                      : "To Date",
                                  onTap: () => reportsPro.selectToDate(context),
                                  trailingIcon: Icons.calendar_month,
                                  iconColor: const Color(0xff545454),
                                  width: !sidebarProvider.isReportSidebarVisible
                                      ? 140
                                      : 120,
                                ),
                                CustomDropdownButton(
                                  options: adminPro.regionListForRepost,
                                  initialValue:
                                      adminPro.selectedRegionForCustomerReport,
                                  hintText: "Region",
                                  width: !sidebarProvider.isReportSidebarVisible
                                      ? 160
                                      : 130,
                                  onSelected: (String val) =>
                                      adminPro.onRegionNewEnquiryChanged(val),
                                ),
                                CustomDropdownButton(
                                  width: 120,
                                  initialValue:
                                      reportsPro.selectedRouteNoForReport,
                                  onChanged: (v) => reportsPro
                                      .setSelectedRouteForMissingReport(v),
                                  hintText: "Route",
                                  options: adminPro.getRoutesByRegion(context,
                                      adminPro.selectedRegionForCustomerReport),
                                  onSelected: (String? selection) {
                                    if (selection != null) {
                                      reportsPro
                                          .setSelectedRouteForMissingReport(
                                              selection);
                                    }
                                  },
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SearchButton(onTap: () {
                                      reportsPro.fetchInitialCouponCustomers(
                                          queryText: reportsPro
                                              .couponCustomerSearchController
                                              .text,
                                          fromDate: reportsPro.fromDate,
                                          toDate: reportsPro.toDate,
                                          regionQuery: adminPro
                                              .selectedRegionForCustomerReport,
                                          routeQuery: reportsPro
                                              .selectedRouteNoForReport);
                                    }),
                                    sizedBoxWT12,
                                    RefreshButton(onTap: () {
                                      reportsPro.refreshCouponCustomerReportBM(
                                          adminPro);
                                    }),
                                    sizedBoxWT12,
                                    SizedBox(
                                      width: 50,
                                      child: reportsPro.isDownloadingCustomerCsv
                                          ? const Center(
                                              child: SizedBox(
                                                width: 24,
                                                height: 24,
                                                child:
                                                    CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                  color: Color(0xFF2C3F9D),
                                                ),
                                              ),
                                            )
                                          : ExcelDownloadButton(
                                              onTap: () async {
                                              await reportsPro
                                                  .downloadFilteredCustomerConsumptionAsCsvWeb(
                                                regionQuery: adminPro
                                                    .selectedRegionForCustomerReport,
                                                fromDate: reportsPro.fromDate,
                                                toDate: reportsPro.toDate,
                                              );
                                            }),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                      _buildDataTable(headingsForCustomerConsumption,
                          (reportsPro.filterCouponCustomerList), context),
                    ],
                  ),
                ),
              ),
            ),
            Consumer<ReportsProvider>(builder: (context, va, child) {
              return Padding(
                  padding: const EdgeInsets.all(16),
                  child: va.isLoadingCouponCustomer
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: blue0DED,
                            // constraints: BoxConstraints(minHeight: 24,minWidth: 24),
                          ),
                        )
                      : PaginationCouponCustomerWidget());
            }),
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

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints:
              BoxConstraints(minWidth: MediaQuery.of(context).size.width - 32),
          child: Theme(
            data: Theme.of(context).copyWith(
              dataTableTheme: DataTableThemeData(
                headingTextStyle: GoogleFonts.poppins(
                    color: black1111,
                    fontWeight: FontWeight.w600,
                    fontSize: 14),
                dataTextStyle: GoogleFonts.poppins(
                    color: black1111,
                    fontWeight: FontWeight.w400,
                    fontSize: 15),
                horizontalMargin: 12,
                columnSpacing: 20,
                dividerThickness: 0.5,
                headingRowColor: WidgetStateProperty.all(blueF3FF),
              ),
            ),
            child: DataTable(
              border: TableBorder.all(
                color: Colors.white,
                width: 1.5,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              columns: [
                ...columns.map((column) => DataColumn(
                      label: Text(
                        column,
                        style: GoogleFonts.poppins(
                            color: black1111,
                            fontWeight: FontWeight.w600,
                            fontSize: 14),
                      ),
                    )),
              ],
              rows: rows.map((model) {
                final color = customerColorMap[model.customerId] ?? clFFFFFF;
                return DataRow(
                  color: WidgetStateProperty.all(color),
                  cells: [
                    ...[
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
                    ].map((cell) => DataCell(Text(
                          cell,
                          style: GoogleFonts.poppins(
                              color: black1111,
                              fontWeight: FontWeight.w400,
                              fontSize: 15),
                        ))),
                  ],
                );
              }).toList(),
            ),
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
    return Consumer2<BranchManagerProvider, ReportsProvider>(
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
              fromDate: reportsPro.fromDate,
              toDate: reportsPro.toDate,
              regionQuery: provider.selectedRegionForCustomerReport,
              routeQuery: reportsPro.selectedRouteNoForReport,
            );
          },
          onPreviousPage: () {
            reportsPro.fetchCouponCustomerAtPage(
              reportsPro.couponCustomerCurrentPageIndex - 1,
              queryText: reportsPro.couponCustomerSearchController.text,
              fromDate: reportsPro.fromDate,
              toDate: reportsPro.toDate,
              regionQuery: provider.selectedRegionForCustomerReport,
              routeQuery: reportsPro.selectedRouteNoForReport,
            );
          },
          onNextPage: (_) {
            reportsPro.fetchCouponCustomerAtPage(
              reportsPro.couponCustomerCurrentPageIndex + 1,
              queryText: reportsPro.couponCustomerSearchController.text,
              fromDate: reportsPro.fromDate,
              toDate: reportsPro.toDate,
              regionQuery: provider.selectedRegionForCustomerReport,
              routeQuery: reportsPro.selectedRouteNoForReport,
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
