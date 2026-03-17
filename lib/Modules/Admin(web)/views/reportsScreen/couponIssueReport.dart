import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/models/coupon_redemption_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../Constants/report_section_widgets.dart';
import '../../../Branch Manager (web)/views/CRM/views/agentScreen/widgets/DropDouwnButtonExapmle.dart';
import '../../controllers/admin_controllers.dart';
import '../../models/adminModels.dart';

class CouponIssueReport extends StatelessWidget {
  CouponIssueReport({super.key});

  List<String> headingsForCustomerConsumption = [
    'SL',
    'Region',
    'Route',
    'Staff Name',
    'Staff Type',
    'Issued Coupon Book',
    'Issued Coupon Count',

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: clFFFFFF,
      body: Column(crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Consumer<DashboardScreenProviderForAdmin>(
              builder: (context32,sidebarProvider,child) {
                return Container(
                  alignment: Alignment.centerLeft,
                  padding:
                  const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: cl000000.withValues(alpha: 0.12),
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
                                'assets/arrow-right-double.png',
                                scale: 4,
                              )),
                        ),
                      )
                          : const SizedBox(),
                      sizedBoxWT16,
                      Text_Widget(
                        text: 'Coupon Issue Report',
                        fontSize: 22,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                );
              }
          ),
          sizedBoxHT10,
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                decoration: const BoxDecoration(
                  color: clFFFFFF,

                ),
                child: Consumer<AdminProvider>(
                  builder: (context1, adminPro, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 16),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              final width = constraints.maxWidth;
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Wrap(
                                      spacing: 12,
                                      runSpacing: 12,
                                      children: [
                                        CustomSearchField(
                                          controller: adminPro
                                              .couponIssueReportSearchQuery,
                                          hintText: 'Search here',
                                        ),
                                        CustomFilterButton(
                                          text: adminPro.fromCustomerReportDate != null ? DateFormat('dd/MM/yyyy').format(adminPro.fromCustomerReportDate!) : "From Date",
                                          onTap: () => adminPro
                                              .selectFromDateCustomerReport(context),
                                          trailingIcon: Icons.calendar_month,
                                          iconColor: const Color(0xff545454),
                                          width:140,
                                        ),
                                        CustomFilterButton(
                                          text:
                                          adminPro.toCustomerReportDate != null ? DateFormat('dd/MM/yyyy').format(adminPro.toCustomerReportDate!) : "To Date",
                                          onTap: () => adminPro
                                              .selectToDateCustomerReport(context),
                                          trailingIcon: Icons.calendar_month,
                                          iconColor: const Color(0xff545454),
                                          width:130,
                                        ),
                                        CustomDropdownButton(
                                          options: adminPro.regionListForRepost,
                                          initialValue: adminPro
                                              .selectedRegionForCustomerReport,
                                          hintText: "Region",
                                          width: 120,
                                          onSelected: (String value) =>
                                              adminPro.onRegionChanged(value),
                                        ),
                                        CustomDropdownButton(
                                          width:110,
                                          key: ValueKey(adminPro
                                              .selectedRegionForCustomerReport),
                                          onChanged: (v) => adminPro
                                              .setSelectedRouteForCustomerReport(
                                              v ?? 'Route'),
                                          hintText: "Route",
                                          options: adminPro.getRoutesByRegion(
                                              context,
                                              adminPro
                                                  .selectedRegionForCustomerReport),
                                          onSelected: (String? selection) {
                                            if (selection != null) {
                                              adminPro
                                                  .setSelectedRouteForCustomerReport(
                                                  selection);
                                            }
                                          },
                                        ),
                                        CustomDropdownButton(
                                          width: 130,

                                          options: const [
                                            'Staff Type',
                                            'Salesman',
                                            'Sales Executive',
                                            'Driver',
                                          ],
                                          onSelected: (String? selection) {
                                            if (selection != null) {
                                              adminPro.setSelectedStaffTypeReport(
                                                  selection);
                                            }
                                          },
                                          initialValue: adminPro.selectedStaffTypeReport,
                                          hintText:'Staff Type',


                                        ),




                                      ],
                                    ),
                                  ),
                                  sizedBoxWT12,
                                  Row(
                                    children: [
                                      SearchButton(
                                        onTap: () =>
                                            adminPro.fetchInitialCouponIssueReport(

                                              staffType:
                                              adminPro.selectedStaffTypeReport,
                                              routeQuery:
                                              adminPro.selectedRouteNoForReport,


                                              regionQuery: adminPro
                                                  .selectedRegionForCustomerReport,
                                              queryText: adminPro
                                                  .couponIssueReportSearchQuery
                                                  .text,
                                              fromDate:
                                              adminPro.fromCustomerReportDate,
                                              toDate: adminPro.toCustomerReportDate,

                                            ),
                                      ),
                                      sizedBoxWT12,
                                      RefreshButton(onTap: adminPro.refreshCouponIssueReport),
                                      sizedBoxWT12,
                                      // ExcelDownloadButton(onTap: adminPro.downloadFilteredCustomerReportAsExcel),
                                    ],
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                        sizedBoxHT16,
                        _buildDataTable(headingsForCustomerConsumption,
                            convertCustomerReportToRowsWithGroup(adminPro.filterCouponIssueReportList), context),

                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          Consumer<AdminProvider>(builder: (context, va, child) {
            return Padding(
                padding: const EdgeInsets.all(16),
                child: va.isLoadingCouponIssueReport
                    ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    color: blue0DED,
                    // constraints: BoxConstraints(minHeight: 24,minWidth: 24),
                  ),
                )
                    : PaginationCiWidget());
          }),
        ],
      ),
    );
  }

  Widget _buildDataTable(
      List<String> columns,
      List<Map<String, dynamic>> rows,
      BuildContext context,
      ) {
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

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: MediaQuery.of(context).size.width - 32,
          ),
          child: Theme(
            data: Theme.of(context).copyWith(
              dataTableTheme: DataTableThemeData(
                headingTextStyle: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
                dataTextStyle: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w400,
                  fontSize: 15,
                ),
                horizontalMargin: 12,
                columnSpacing: 20,
                dividerThickness: 0.5,
                headingRowColor: MaterialStateProperty.all(blueF3FF),
              ),
            ),
            child: DataTable(
              dataRowMaxHeight: double.infinity,
              dataRowMinHeight: 50,
              border: TableBorder.all(
                color: Colors.white,
                width: 1.5,
              ),
              decoration: const BoxDecoration(color: Colors.white),

              /// 🔹 Columns
              columns: columns
                  .map(
                    (column) => DataColumn(
                  label: Text(
                    column,
                    style: GoogleFonts.poppins(
                      color: black1111,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
              )
                  .toList(),

              /// 🔹 Rows with GROUP COLOR
              rows: List.generate(rows.length, (index) {
                final rowData = rows[index]["row"] as List<String>;
                final groupIndex = rows[index]["groupIndex"] as int;

                return DataRow(
                  color: MaterialStateProperty.all(
                    groupIndex.isEven ? clFFFFFF : whiteF7F7,
                  ),
                  cells: rowData
                      .map(
                        (cell) => DataCell(
                      Text(
                        cell.isEmpty ? ' ' : cell, // ✅ cleaner UI
                        style: GoogleFonts.poppins(
                          color: black1111,
                          fontWeight: FontWeight.w400,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  )
                      .toList(),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}


List<Map<String, dynamic>> convertCustomerReportToRowsWithGroup(
    List<CouponIssueReportModel> reports,
    ) {
  List<Map<String, dynamic>> finalRows = [];

  for (int reportIndex = 0; reportIndex < reports.length; reportIndex++) {
    var report = reports[reportIndex];

    if (report.coupons.isEmpty) {
      finalRows.add({
        "groupIndex": reportIndex,
        "row": [
          report.serialNumber?.toString() ?? '-',
          report.regionName,
          report.route,
          report.staff,
          report.staffType,
          '-',
          '-',
        ]
      });
    } else {
      for (int i = 0; i < report.coupons.length; i++) {
        finalRows.add({
          "groupIndex": reportIndex,
          "row": [
            i == 0 ? report.serialNumber?.toString() ?? '-' : '',
            i == 0 ? report.regionName : '',
            i == 0 ? report.route : '',
            i == 0 ? report.staff : '',
            i == 0 ? report.staffType : '',
            report.coupons[i].couponName,
            report.coupons[i].quantity.toString(),
          ]
        });
      }
    }
  }

  return finalRows;
}



class PaginationCiWidget extends StatelessWidget {
  const PaginationCiWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.couponIssueReportDocCount,
          pageSize: provider.couponIssueReportPageSize,
          currentPageIndex: provider.couponIssueReportCurrentPageIndex,
          isLoading: provider.isLoadingCouponIssueReport,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchCouponIssueReportAtPage(
                pageIndex,
              staffType:
              provider.selectedStaffTypeReport,
              routeQuery:
              provider.selectedRouteNoForReport,


              regionQuery: provider
                  .selectedRegionForCustomerReport,
              queryText: provider
                  .couponIssueReportSearchQuery
                  .text,
              fromDate:
              provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,

            );
          },
          onPreviousPage: () {
            provider.fetchCouponIssueReportAtPage(
                provider.couponIssueReportCurrentPageIndex - 1,
              staffType:
              provider.selectedStaffTypeReport,
              routeQuery:
              provider.selectedRouteNoForReport,


              regionQuery: provider
                  .selectedRegionForCustomerReport,
              queryText: provider
                  .couponIssueReportSearchQuery
                  .text,
              fromDate:
              provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,

            );
          },
          onNextPage: (callType) {
            provider.fetchCouponIssueReportAtPage(
                provider.couponIssueReportCurrentPageIndex + 1,
              staffType:
              provider.selectedStaffTypeReport,
              routeQuery:
              provider.selectedRouteNoForReport,


              regionQuery: provider
                  .selectedRegionForCustomerReport,
              queryText: provider
                  .couponIssueReportSearchQuery
                  .text,
              fromDate:
              provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,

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






