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

import '../../../../Constants/report_section_widgets.dart';
import '../../controllers/admin_controllers.dart';
import '../../controllers/reports_provider.dart';
import '../../models/coupon_customers_model.dart';
import 'allCustomersScreen.dart';

// ignore: must_be_immutable
class CouponCustomersReport extends StatelessWidget {
  CouponCustomersReport({super.key});

  List<String> headingsForCustomerConsumption = [
    "SL",
    'Date',
    'Region',
    'Route',
    'Coupon Name',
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
              AdminProvider>(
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
            Container(
              decoration: const BoxDecoration(
                color: clFFFFFF,
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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
                          controller: reportsPro.couponCustomerSearchController,
                          hintText: 'Search Here',
                        ),
                        Consumer<AdminProvider>(builder: (context, adPro, _) {
                          return GestureDetector(
                            onTap: () async {
                              adPro.selectCustomerReportDateFilter(context);
                            },
                            child: Container(
                              width: 220,
                              padding: const EdgeInsets.symmetric(vertical: 12),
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      adPro.fromCustomerReportDate != null &&
                                              adPro.toCustomerReportDate != null
                                          ? (DateFormat('dd/MM/yyyy').format(adPro
                                                      .fromCustomerReportDate!) ==
                                                  DateFormat('dd/MM/yyyy')
                                                      .format(adPro
                                                          .toCustomerReportDate!)
                                              ? DateFormat('dd/MM/yyyy').format(
                                                  adPro.fromCustomerReportDate!)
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
                        }),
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
                          initialValue: reportsPro.selectedRouteNoForReport,
                          // onChanged: (v) =>
                          //     reportsPro.setSelectedRouteForMissingReport(v),
                          hintText: "Route",
                          options: adminPro.getRoutesByRegion(context,
                              adminPro.selectedRegionForCustomerReport),
                          onSelected: (String? selection) {
                            if (selection != null) {
                              reportsPro
                                  .setSelectedRouteForMissingReport(selection);
                            }
                          },
                        ),
                        CustomDropdownButton(
                          options: const [
                            'Customer Type',
                            'Residence Customer',
                            'Residence',
                            'Corporate customer',
                            'Watchman',
                            'Shop',
                          ],
                          initialValue:
                              reportsPro.selectedCouponCustomerReport == ""
                                  ? ''
                                  : reportsPro.selectedCouponCustomerReport,
                          hintText: "Customer Type",
                          width: 230,
                          onSelected: (String? selection) {
                            if (selection != null) {
                              reportsPro
                                  .setSelecteedCouponCustomerReport(selection);
                              print('Selected type: $selection');
                            }
                          },
                        ),
                        CustomDropdownButton(
                          width: 130,
                          options: const [
                            'Monday',
                            'Tuesday',
                            'Wednesday',
                            'Thursday',
                            'Saturday',
                            'Sunday',
                          ],
                          onSelected: (String? selection) {
                            if (selection != null) {
                              reportsPro.setSelectedCouponCustomerForReport(
                                  selection);
                            }
                          },
                          initialValue:
                              reportsPro.selectedCouponCustomerForReport,
                          hintText: 'Service Day',
                        ),
                        CustomDropdownButton(
                          width: 150,
                          options: adminPro.uniqueCouponNamesInReport,
                          onSelected: (String? selection) {
                            if (selection != null) {
                              reportsPro.setSelectedCouponNameCustomerReport(
                                  selection);
                            }
                          },
                          initialValue:
                              reportsPro.selectedCouponNameCustomerReport,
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
                                'SALES MAN',
                                'SALES EXECUTIVE',
                                'DRIVER',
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
                          child: Consumer<ReportsProvider>(
                            builder: (context,value,child) {
                              return CustomAutocompleteCustomerReport(
                                initialValue: adminPro
                                    .selectedValueforreport,
                                options: value
                                    .filterCouponCustomerList
                                    .map((e) => e.customerName)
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
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SearchButton(onTap: () async {
                              await reportsPro.fetchInitialCouponCustomers(
                                  queryText: reportsPro
                                      .couponCustomerSearchController.text,
                                  fromDate: adminPro.fromCustomerReportDate,
                                  toDate: adminPro.toCustomerReportDate,
                                  customerCategoryQuery:
                                      reportsPro.selectedCouponCustomerReport,
                                  regionQuery:
                                      adminPro.selectedRegionForCustomerReport,
                                  routeQuery:
                                      reportsPro.selectedRouteNoForReport,
                                  serviceDayQuery: reportsPro
                                      .selectedCouponCustomerForReport,
                                  staffType: adminPro.selectedStaffTypeReport,
                                  customerName: adminPro.selectedValueforreport);
                            }),
                            sizedBoxWT12,
                            RefreshButton(onTap: () {
                              reportsPro.refreshCouponCustomerReport(adminPro);
                            }),
                            sizedBoxWT12,
                            SizedBox(
                              width: 50,
                              child: reportsPro.isDownloadingCustomerCsv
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
                                  : ExcelDownloadButton(onTap: () async {
                                      await reportsPro
                                          .downloadFilteredCustomerConsumptionAsCsvWebApi(
                                        regionQuery: adminPro
                                            .selectedRegionForCustomerReport,
                                        fromDate:
                                            adminPro.fromCustomerReportDate,
                                        toDate: adminPro.toCustomerReportDate,
                                        staffType: adminPro.selectedStaffTypeReport,
                                        customerName: adminPro.selectedValueforreport,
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
            ),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: clFFFFFF,
                ),
                child: _buildDataTable(headingsForCustomerConsumption,
                    (reportsPro.filterCouponCustomerList), context),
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

    final List<double> colWidths = [
      60,
      120,
      120,
      120,
      200,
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
