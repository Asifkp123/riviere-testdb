import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import '../../models/coupon_redemption_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../Constants/report_section_widgets.dart';
import '../../../Branch Manager (web)/views/CRM/views/agentScreen/widgets/DropDouwnButtonExapmle.dart';
import '../../controllers/admin_controllers.dart';
import '../../models/adminModels.dart';
import 'allCustomersScreen.dart';

class CouponIssueReport extends StatelessWidget {
  CouponIssueReport({super.key});

  List<String> headingsForCustomerConsumption = [
    'SL',
    'Added Date',
    'Region',
    'Transfer Staff Type',
    'Transfer Staff Name',
    'Accepted Staff Name',
    'Accepted Staff Type',
    'Issued Coupon Book',
    'Issued Coupon Count',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Consumer<DashboardScreenProviderForAdmin>(
            builder: (context32, sidebarProvider, child) {
          return Container(
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.white,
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
                          color: Colors.white,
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
        }),
        sizedBoxHT10,
        Expanded(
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
                                      controller:
                                          adminPro.couponIssueReportSearchQuery,
                                      hintText: 'Search here',
                                    ),
                                    Consumer<AdminProvider>(
                                        builder: (context,adPro,_) {
                                          return GestureDetector(
                                            onTap: () async {

                                              adPro.selectCustomerReportDateFilter(context);
                                            },
                                            child: Container(
                                              width: 220,
                                              padding: const EdgeInsets.symmetric(
                                                  vertical: 12),
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(30),
                                                border: Border.all(color: Colors.grey),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.grey.withOpacity(0.5),
                                                    spreadRadius: 1,
                                                    blurRadius: 2,
                                                    offset: const Offset(0, 1),
                                                  ),
                                                ],
                                                color: Colors.white,
                                              ),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      adPro.fromCustomerReportDate != null && adPro.toCustomerReportDate != null
                                                          ? (DateFormat('dd/MM/yyyy').format(adPro.fromCustomerReportDate!) == DateFormat('dd/MM/yyyy').format(adPro.toCustomerReportDate!)
                                                          ? DateFormat('dd/MM/yyyy').format(adPro.fromCustomerReportDate!)
                                                          : '${DateFormat('dd/MM/yyyy').format(adPro.fromCustomerReportDate!)} - ${DateFormat('dd/MM/yyyy').format(adPro.toCustomerReportDate!)}')
                                                          : 'Select Date Range',
                                                      style: const TextStyle(
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.w400,
                                                        color: grey5454,
                                                      ),
                                                      overflow: TextOverflow.ellipsis,
                                                      textAlign: TextAlign.center,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 5),
                                                  const Icon(
                                                    Icons.calendar_month,
                                                    color: grey5454,
                                                    size: 20,
                                                  ),
                                                  const SizedBox(width: 10),
                                                ],
                                              ),
                                            ),
                                          );
                                        }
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
                                      width: 150,
                                      options: adminPro.uniqueCouponNamesInReport,
                                      onSelected: (String? selection) {
                                        if (selection != null) {
                                          adminPro.setSelectedCouponNameReport(selection);
                                        }
                                      },
                                      initialValue: adminPro.selectedCouponNameForReport,
                                      hintText: 'Coupon Name',
                                    ),

                                    SizedBox(
                                      width: 180,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                          BorderRadius.circular(30),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey
                                                  .withOpacity(0.5),
                                              spreadRadius: 1,
                                              blurRadius: 2,
                                              offset: const Offset(0, 1),
                                            ),
                                          ],
                                        ),
                                        child: DropdownServiceAgreement(
                                          options: const [
                                            'Staff Type',
                                            'Salesman',
                                            'Sales Executive',
                                            'Driver',
                                          ],
                                          value: adminPro
                                              .selectedStaffTypeReport,
                                          onChanged: (String? selection) {
                                            if (selection != null) {
                                              adminPro.setSelectedStaffTypeReport(selection);
                                              adminPro.updateSelectedValue('');
                                            }
                                          },
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 220,
                                      child: Consumer<AdminProvider>(
                                          builder: (context,value,child) {
                                            return CustomAutocompleteCustomerReport(
                                              initialValue: adminPro
                                                  .selectedValueforreport,
                                              options: value
                                                  .filterCouponIssueReportList
                                                  .map((e) => e.staff)
                                                  .where((name) => name.isNotEmpty)
                                                  .toSet()
                                                  .toList()
                                                ..sort(),
                                              onChanged: (String value) {
                                                adminPro.updateSelectedValue(value);
                                              },
                                            );
                                          }
                                      ),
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
                                      staffQuery:
                                          adminPro.selectedValueforreport,
                                      routeQuery: null,
                                      regionQuery: adminPro
                                          .selectedRegionForCustomerReport,
                                      queryText: adminPro
                                          .couponIssueReportSearchQuery.text,
                                      fromDate: adminPro.fromCustomerReportDate,
                                      toDate: adminPro.toCustomerReportDate,
                                    ),
                                  ),
                                  sizedBoxWT12,
                                  RefreshButton(
                                      onTap: adminPro.refreshCouponIssueReport),
                                  sizedBoxWT12,
                                  adminPro.isDownloadingCouponIssueExcel
                                      ? const Center(
                                          child: SizedBox(
                                            width: 24,
                                            height: 24,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: Color(0xFF2C3F9D),
                                            ),
                                          ),
                                        )
                                      : ExcelDownloadButton(
                                          onTap: adminPro.downloadFilteredCouponIssueReportAsExcelApi),
                                ],
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    sizedBoxHT16,
                    Expanded(
                      child: _buildDataTable(
                        headingsForCustomerConsumption,
                        convertCustomerReportToRowsWithGroup(
                            adminPro.filterCouponIssueReportList),
                        context,
                      ),
                    ),
                  ],
                );
              },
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
                        valueColor: AlwaysStoppedAnimation<Color>(blue0DED),
                      ),
                    )
                  : const PaginationCiWidget());
        }),
      ]),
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

    final double horizontalMargin = 12.0;
    final double columnSpacing = 20.0;

    final List<double> colWidths = [];
    for (var col in columns) {
      if (col == 'SL')
        colWidths.add(60);
      else if (col == 'Region' || col == 'Added Date')
        colWidths.add(100);
      else if (col == 'Transfer Staff Type')
        colWidths.add(150);
      else if (col == 'Transfer Staff Name' || col == 'Accepted Staff Name')
        colWidths.add(180);
      else if (col == 'Issued Coupon Book' ||
          col == 'Issued Coupon Count' ||
          col == 'Accepted Staff Type')
        colWidths.add(180);
      else
        colWidths.add(120);
    }

    double totalWidth = horizontalMargin * 2 +
        colWidths.fold(0.0, (a, b) => a + b) +
        ((columns.length - 1) * columnSpacing);

    return LayoutBuilder(
      builder: (context, constraints) {
        double tableWidth = totalWidth > constraints.maxWidth - 32
            ? totalWidth
            : constraints.maxWidth - 32;

        return SizedBox(
          width: double.infinity,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: tableWidth,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    height: 50,
                    decoration: const BoxDecoration(
                      color: blueF3FF,
                      border: Border(
                        bottom: BorderSide(color: Colors.white, width: 1.5),
                        top: BorderSide(color: Colors.white, width: 1.5),
                      ),
                    ),
                    child: Row(
                      children: List.generate(columns.length, (index) {
                        double paddingLeft =
                            index == 0 ? horizontalMargin : columnSpacing / 2;
                        double paddingRight = index == columns.length - 1
                            ? horizontalMargin
                            : columnSpacing / 2;

                        return Container(
                          width: colWidths[index] + paddingLeft + paddingRight,
                          padding: EdgeInsets.only(
                              left: paddingLeft, right: paddingRight),
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            border: Border(
                              right: const BorderSide(
                                  color: Colors.white, width: 1.5),
                              left: index == 0
                                  ? const BorderSide(
                                      color: Colors.white, width: 1.5)
                                  : BorderSide.none,
                            ),
                          ),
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
                      itemExtent: 50,
                      itemBuilder: (context, index) {
                        final rowData = rows[index]["row"] as List<String>;
                        final groupIndex = rows[index]["groupIndex"] as int;
                        final rowColor =
                            groupIndex.isEven ? clFFFFFF : whiteF7F7;

                        return Container(
                          decoration: BoxDecoration(
                            color: rowColor,
                            border: const Border(
                              bottom:
                                  BorderSide(color: Colors.white, width: 1.5),
                            ),
                          ),
                          child: Row(
                            children: List.generate(rowData.length, (colIndex) {
                              double paddingLeft = colIndex == 0
                                  ? horizontalMargin
                                  : columnSpacing / 2;
                              double paddingRight =
                                  colIndex == columns.length - 1
                                      ? horizontalMargin
                                      : columnSpacing / 2;

                              return Container(
                                width: colWidths[colIndex] +
                                    paddingLeft +
                                    paddingRight,
                                padding: EdgeInsets.only(
                                    left: paddingLeft, right: paddingRight),
                                alignment: Alignment.centerLeft,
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
                                  rowData[colIndex].isEmpty
                                      ? ' '
                                      : rowData[colIndex],
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15,
                                  ),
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
      },
    );
  }
}

List<Map<String, dynamic>> convertCustomerReportToRowsWithGroup(
  List<CouponIssueReportModel> reports,
) {
  List<Map<String, dynamic>> finalRows = [];

  for (int reportIndex = 0; reportIndex < reports.length; reportIndex++) {
    var report = reports[reportIndex];
    String formattedDate = report.transferDate != null
        ? DateFormat('dd-MM-yyyy').format(report.transferDate!)
        : '-';

    if (report.coupons.isEmpty) {
      finalRows.add({
        "groupIndex": reportIndex,
        "row": [
          report.serialNumber?.toString() ?? '-',
          formattedDate,
          report.regionName,
          report.transferStaffType,
          report.transferStaffName,
          report.staff,
          report.staffType,
          '-',
          '-',
        ]
      });
    } else {
      String couponNames = report.coupons.map((c) => c.couponName).join(', ');
      String couponCounts = report.coupons.map((c) => c.quantity.toString()).join(', ');

      finalRows.add({
        "groupIndex": reportIndex,
        "row": [
          report.serialNumber?.toString() ?? '-',
          formattedDate,
          report.regionName,
          report.transferStaffType,
          report.transferStaffName,
          report.staff,
          report.staffType,
          couponNames,
          couponCounts,
        ]
      });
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
              staffType: provider.selectedStaffTypeReport,
              staffQuery: provider.selectedValueforreport,
              routeQuery: null,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: provider.couponIssueReportSearchQuery.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
            );
          },
          onPreviousPage: () {
            provider.fetchCouponIssueReportAtPage(
              provider.couponIssueReportCurrentPageIndex - 1,
              staffType: provider.selectedStaffTypeReport,
              staffQuery: provider.selectedValueforreport,
              routeQuery: null,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: provider.couponIssueReportSearchQuery.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
            );
          },
          onNextPage: (callType) {
            provider.fetchCouponIssueReportAtPage(
              provider.couponIssueReportCurrentPageIndex + 1,
              staffType: provider.selectedStaffTypeReport,
              staffQuery: provider.selectedValueforreport,
              routeQuery: null,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: provider.couponIssueReportSearchQuery.text,
              fromDate: provider.fromCustomerReportDate,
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
