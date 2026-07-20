import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/report_section_widgets.dart';
import '../../../../Widgets/firestore_pagination_widget.dart';
import '../../../Branch Manager (web)/views/HomeScreen/ReportScreen/ServiceAgreementReportScreenBM.dart' show DropdownServiceAgreement;
import '../../controllers/admin_controllers.dart';
import '../../models/coupon_redemption_model.dart';
import 'allCustomersScreen.dart';

class CouponRedemptionReport extends StatelessWidget {
  CouponRedemptionReport({super.key});

  List<String> headingsForCustomerConsumption = [
    'Sl',
    'Added Date',
    'Region',
    'Route',

    'Customer Type',
    'Customer Name',
    'Customer ID',
    'Customer Phone',
    'Coupon Name',
    'Redeemed Leaf Count',
    // 'Redeemed Coupon code',
  ];

  Widget _buildDataTable(
    List<String> columns,
    List<CouponRedemptionReportModel> rows,
    BuildContext context,
  ) {
    final adminPro = Provider.of<ReportsProvider>(context);

    const tableTextStyle = TextStyle(
      color: Color(0xFF545454),
      fontSize: 14,
      fontWeight: FontWeight.w600,
    );
    if (adminPro.isLoadingCouponRedemptionReport) {
      return const Padding(
        padding: EdgeInsets.all(32),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
        ),
      );
    }

    if (adminPro.filterCouponRedemptionReportList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
      );
    }

    final List<double> colWidths = [];
    for (var col in columns) {
      if (col == 'Sl')
        colWidths.add(60);
      else if (col == 'Customer Name')
        colWidths.add(200);
      else if (col == 'Customer Type' ||
          col == 'Customer Phone' ||
          col == 'Coupon Name' ||
          col == 'Redeemed Coupons')
        colWidths.add(160);
      else
        colWidths.add(140);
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
                      child: Text(columns[index],
                          style: GoogleFonts.poppins(
                              color: black1111,
                              fontWeight: FontWeight.w600,
                              fontSize: 14)),
                    );
                  }),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: rows.length,
                  itemBuilder: (context, index) {
                    final model = rows[index];
                    final rowColor = index.isEven ? clFFFFFF : whiteF5F5;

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
                          children: [
                            _buildCellContainer(
                                colWidths[0] + 20,
                                0,
                                SelectableText(model.serialNumber.toString(),
                                    style: tableTextStyle)),
                            _buildCellContainer(
                                colWidths[1] + 20,
                                1,
                                SelectableText(
                                    model.saleDate != null
                                        ? DateFormat('dd-MM-yyyy')
                                            .format(model.saleDate!)
                                        : '-',
                                    style: tableTextStyle)),
                            _buildCellContainer(
                                colWidths[2] + 20,
                                2,
                                SelectableText(model.region,
                                    style: tableTextStyle)),
                            _buildCellContainer(
                                colWidths[3] + 20,
                                3,
                                SelectableText(model.route,
                                    style: tableTextStyle)),
                            _buildCellContainer(
                                colWidths[4] + 20,
                                4,
                                SelectableText(model.customerCategory,
                                    style: tableTextStyle)),
                            _buildCellContainer(
                                colWidths[5] + 20,
                                5,
                                SelectableText(model.customerName,
                                    style: tableTextStyle)),
                            _buildCellContainer(
                                colWidths[6] + 20,
                                6,
                                SelectableText(model.customerId,
                                    style: tableTextStyle)),
                            _buildCellContainer(
                                colWidths[7] + 20,
                                7,
                                SelectableText(model.customerPhone,
                                    style: tableTextStyle)),
                            _buildCellContainer(
                                colWidths[8] + 20,
                                8,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: model.coupons.map((c) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4),
                                      child: SelectableText(
                                        c.couponName,
                                        style: tableTextStyle,
                                      ),
                                    );
                                  }).toList(),
                                )),
                            _buildCellContainer(
                                colWidths[9] + 20,
                                9,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: model.coupons.map((c) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4),
                                      child: SelectableText(
                                        c.redeemedCount.toString(),
                                        style: tableTextStyle,
                                      ),
                                    );
                                  }).toList(),
                                )),
                          ],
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

  Widget _buildCellContainer(double width, int index, Widget child) {
    return Container(
      width: width,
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

  String getCouponShortName(String name) {
    if (name.isEmpty) return "";

    String trimmed = name.trim();

    if (RegExp(r'^[0-9]').hasMatch(trimmed)) {
      // starts with number → take last letter
      return trimmed[trimmed.length - 1].toUpperCase();
    } else {
      // starts with alphabet → take first letter
      return trimmed[0].toUpperCase();
    }
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    final homeProvider = Provider.of<AdminProviderTwo>(context);
    return Scaffold(
      backgroundColor: clFFFFFF,
      body: Consumer<AdminWebProvider>(
        builder: (context, filterProvider, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 2,
                      offset: const Offset(0, 4), // changes position of shadow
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
                                  )),
                            ),
                          )
                        : SizedBox(),
                    SizedBox(width: 16),
                    Text_Widget(
                      text: "Coupon Redemption Report",
                      fontSize: 22,
                      fontweight: wt500,
                    ),
                  ],
                ),
              ),
              sizedBoxHT10,
              // Filter Chips

              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: clFFFFFF,
                  ),
                  child: Column(
                    children: [
                      Consumer2<ReportsProvider, AdminProvider>(
                          builder: (ctx, repPro, adminPro, child) {
                        return Padding(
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
                                          controller: repPro
                                              .couponRedemptionReportSearchQuery,
                                          hintText: 'Search ',
                                        ),
                                        Consumer<AdminProvider>(
                                            builder: (context, adPro, _) {
                                          return GestureDetector(
                                            onTap: () async {
                                              adPro
                                                  .selectDateRangeEnquiryReport(
                                                      context);
                                            },
                                            child: Container(
                                              width: 220,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 12),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(30),
                                                border: Border.all(
                                                    color: Colors.grey),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.grey
                                                        .withOpacity(0.5),
                                                    spreadRadius: 1,
                                                    blurRadius: 2,
                                                    offset: const Offset(0, 1),
                                                  ),
                                                ],
                                                color: Colors.white,
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      adPro.fromEnquiryReportDate !=
                                                                  null &&
                                                              adPro.toEnquiryReportDate !=
                                                                  null
                                                          ? (DateFormat('dd/MM/yyyy')
                                                                      .format(adPro
                                                                          .fromEnquiryReportDate!) ==
                                                                  DateFormat(
                                                                          'dd/MM/yyyy')
                                                                      .format(adPro
                                                                          .toEnquiryReportDate!)
                                                              ? DateFormat(
                                                                      'dd/MM/yyyy')
                                                                  .format(adPro
                                                                      .fromEnquiryReportDate!)
                                                              : '${DateFormat('dd/MM/yyyy').format(adPro.fromEnquiryReportDate!)} - ${DateFormat('dd/MM/yyyy').format(adPro.toEnquiryReportDate!)}')
                                                          : 'Select Date Range',
                                                      style: const TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: grey5454,
                                                      ),
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      textAlign:
                                                          TextAlign.center,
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
                                        Consumer<AdminProvider>(
                                            builder: (ctx, p, child) {
                                          return CustomDropdownButton(
                                              options: p.regionListForRepost,
                                              initialValue: p
                                                  .selectedRegionForCustomerReport,
                                              hintText: " Region",
                                              width: 180,
                                              onSelected: (String value) {
                                                p.onRegionChanged(value);
                                              });
                                        }),
                                        Consumer<AdminProvider>(
                                            builder: (ctx, p, child) {
                                          return CustomDropdownButton(
                                            width: 160,
                                            key: ValueKey(p
                                                .selectedRegionForCustomerReport),
                                            onChanged: (v) => p
                                                .setSelectedRouteForCustomerReport(
                                                    v ?? 'Route'),
                                            hintText: " Route",
                                            options: p.getRoutesByRegion(
                                                context,
                                                p.selectedRegionForCustomerReport),
                                            onSelected: (String? selection) {
                                              if (selection != null) {
                                                p.setSelectedRouteForCustomerReport(
                                                    selection);
                                              }
                                            },
                                          );
                                        }),
                                        Consumer<AdminProvider>(
                                            builder: (ctx, p, child) {
                                          return CustomDropdownButton(
                                            options: const [
                                              'Customer Type',
                                              'Residence Customer',
                                              'Residence',
                                              'Corporate customer',
                                              'Watchman',
                                              'Shop',
                                            ],
                                            initialValue:
                                                p.selectedCustomerTypeForReport ==
                                                        ""
                                                    ? ''
                                                    : p.selectedCustomerTypeForReport,
                                            hintText: "Customer Type",
                                            width: 230,
                                            onSelected: (String? selection) {
                                              if (selection != null) {
                                                adminPro
                                                    .setSelecteedCustomerTypeForCustomerReport(
                                                        selection);
                                                print(
                                                    'Selected type: $selection');
                                              }
                                            },
                                          );
                                        }),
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
                                                      .filterCouponRedemptionReportList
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
                                        SearchButton(
                                          onTap: () => repPro
                                              .fetchInitialCouponRedemptionReport(
                                            routeQuery: adminPro
                                                .selectedRouteNoForReport,
                                            customerCategory: adminPro
                                                .selectedCustomerTypeForReport,
                                            regionQuery: adminPro
                                                .selectedRegionForCustomerReport,
                                            queryText: repPro
                                                .couponRedemptionReportSearchQuery
                                                .text,
                                            fromDate:
                                                adminPro.fromEnquiryReportDate,
                                            toDate:
                                                adminPro.toEnquiryReportDate,
                                            staffType: adminPro
                                                .selectedStaffTypeReport,
                                            customerName: adminPro
                                                .selectedValueforreport,
                                          ),
                                        ),
                                        Consumer<AdminProvider>(
                                            builder: (ctx, ap, child) {
                                          return RefreshButton(onTap: () {
                                            ap.refreshCouponRedemptionReport(
                                                repPro);
                                          });
                                        }),
                                         SizedBox(
                                           width: 50,
                                           child: repPro.isDownloadingCouponRedemptionExcel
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
                                               : ExcelDownloadButton(onTap: () {
                                                   repPro
                                                       .downloadCouponRedemptionReportAsExcelApi(adminPro);
                                                 }),
                                         ),
                                      ],
                                    ),
                                  ),
                                  // sizedBoxWT12,
                                ],
                              );
                            },
                          ),
                        );
                      }),
                      sizedBoxHT10,

                      // Data Table
                      Expanded(
                        child:
                            Consumer<ReportsProvider>(builder: (ctx, v, child) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: _buildDataTable(
                                headingsForCustomerConsumption,
                                v.filterCouponRedemptionReportList,
                                context),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ),
              Consumer<ReportsProvider>(builder: (context, va, child) {
                return Padding(
                    padding: const EdgeInsets.all(16),
                    child: va.isLoadingCouponRedemptionReport
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              color: blue0DED,
                              // constraints: BoxConstraints(minHeight: 24,minWidth: 24),
                            ),
                          )
                        : PaginationCrWidget());
              }),
            ],
          );
        },
      ),
    );
  }
}

class PaginationCrWidget extends StatelessWidget {
  const PaginationCrWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer2<AdminProvider, ReportsProvider>(
      builder: (context, provider, rp, child) {
        return FirestorePaginationWidget(
          totalDocCount: rp.couponRedemptionReportDocCount,
          pageSize: rp.couponRedemptionReportPageSize,
          currentPageIndex: rp.couponRedemptionReportCurrentPageIndex,
          isLoading: rp.isLoadingCouponRedemptionReport,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            rp.fetchCouponRedemptionReportAtPage(
              pageIndex,
              routeQuery: provider.selectedRouteNoForReport,
              customerCategory: provider.selectedCustomerTypeForReport,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: rp.couponRedemptionReportSearchQuery.text,
              fromDate: provider.fromEnquiryReportDate,
              toDate: provider.toEnquiryReportDate,
              staffType: provider.selectedStaffTypeReport,
              customerName: provider.selectedValueforreport,
            );
          },
          onPreviousPage: () {
            rp.fetchCouponRedemptionReportAtPage(
              rp.couponRedemptionReportCurrentPageIndex - 1,
              routeQuery: provider.selectedRouteNoForReport,
              customerCategory: provider.selectedCustomerTypeForReport,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: rp.couponRedemptionReportSearchQuery.text,
              fromDate: provider.fromEnquiryReportDate,
              toDate: provider.toEnquiryReportDate,
              staffType: provider.selectedStaffTypeReport,
              customerName: provider.selectedValueforreport,
            );
          },
          onNextPage: (callType) {
            rp.fetchCouponRedemptionReportAtPage(
              rp.couponRedemptionReportCurrentPageIndex + 1,
              routeQuery: provider.selectedRouteNoForReport,
              customerCategory: provider.selectedCustomerTypeForReport,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: rp.couponRedemptionReportSearchQuery.text,
              fromDate: provider.fromEnquiryReportDate,
              toDate: provider.toEnquiryReportDate,
              staffType: provider.selectedStaffTypeReport,
              customerName: provider.selectedValueforreport,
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
