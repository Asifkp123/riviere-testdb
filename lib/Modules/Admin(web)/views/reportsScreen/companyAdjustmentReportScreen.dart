import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Modules/Admin(web)/models/missing_adjustment_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'dart:math';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';

import '../../../../Constants/report_section_widgets.dart';
import '../../controllers/admin_controllers.dart';
import 'allCustomersScreen.dart';

class CompanyAdjustmentReportScreen extends StatelessWidget {
  CompanyAdjustmentReportScreen({super.key});

  List<String> columnsForMissingAdjustment = [
    'SL',
    'Region',
    'Route',
    'Date&Time',
    'Staff Name',
    'Product',
    'Quantity',
    'Amount',
    'Status',
    'Remark',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: clFFFFFF,
      body: Consumer3<ReportsProvider, DashboardScreenProviderForAdmin,
              AdminProvider>(
          builder: (context34, adminPro, sidebarProvider, adminProvider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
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
                    text: "Company Adjustment Report",
                    fontSize: 22,
                    fontweight: wt500,
                  ),
                ],
              ),
            ),
            sizedBoxHT10,
            Expanded(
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
                                    ? 300
                                    : 400,
                                controller:
                                    adminPro.missingAdjustSearchController,
                                hintText: 'Search Here',
                              ),
                              GestureDetector(
                                onTap: () async {
                                  await adminPro.selectDateFilter(context);
                                  // adminPro.fetchInitialMissingAdjustment(
                                  //     routeQuery:
                                  //         adminPro.selectedRouteNoForReport,
                                  //     regionQuery: adminProvider
                                  //         .selectedRegionForCustomerReport,
                                  //     quantity:
                                  //         adminPro.quantityController.text,
                                  //     productCategory: adminPro.selectProduct,
                                  //     status: adminPro
                                  //         .selectedMissingAdjustFilter,
                                  //     staff: adminProvider.selectedValueforreport,
                                  //     staffType:
                                  //     adminProvider.selectedStaffTypeReport,
                                  //     toDate: adminPro.toDate,
                                  //     fromDate: adminPro.fromDate,
                                  //     queryText: adminPro
                                  //         .missingAdjustSearchController
                                  //         .text);
                                },
                                child: Container(
                                  width: !sidebarProvider.isReportSidebarVisible
                                      ? 310
                                      : 270,
                                  height: 50,
                                  padding: const EdgeInsets.symmetric(horizontal: 15),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(color: grey9B9B, width: 1),
                                    color: Colors.white,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text_Widget(
                                          text: adminPro.fromDate != null &&
                                                  adminPro.toDate != null
                                              ? (DateFormat('dd/MM/yyyy').format(
                                                          adminPro.fromDate!) ==
                                                      DateFormat('dd/MM/yyyy').format(
                                                          adminPro.toDate!)
                                                  ? DateFormat('dd/MM/yyyy').format(
                                                      adminPro.fromDate!)
                                                  : '${DateFormat('dd/MM/yyyy').format(adminPro.fromDate!)} - ${DateFormat('dd/MM/yyyy').format(adminPro.toDate!)}')
                                              : 'Select Date Range',
                                          fontSize: 14,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
                                      ),
                                      sizedBoxWT10,
                                      const Icon(
                                        Icons.calendar_month,
                                        size: 20,
                                        color: black1111,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              CustomDropdownButton(
                                options: adminProvider.regionListForRepost,
                                initialValue:
                                    adminProvider.selectedRegionForCustomerReport,
                                hintText: "Region",
                                width: !sidebarProvider.isReportSidebarVisible
                                    ? 160
                                    : 130,
                                onSelected: (String val) =>
                                    adminProvider.onRegionNewEnquiryChanged(val),
                              ),
                              CustomDropdownButton(
                                width: 120,
                                initialValue: adminPro.selectedRouteNoForReport,
                                // onChanged: (v) => adminPro
                                //     .setSelectedRouteForMissingReport(v),
                                hintText: "Route",
                                options: adminProvider.getRoutesByRegion(context,
                                    adminProvider.selectedRegionForCustomerReport),
                                onSelected: (String? selection) {
                                  if (selection != null) {
                                    adminPro.setSelectedRouteForMissingReport(
                                        selection);
                                  }
                                },
                              ),
                              CustomDropdownButton(
                                width: 180,
                                options: const [
                                  'Product',
                                  'All',
                                  'Pet Bottles',
                                  'Five Gallon',
                                  'Hot & Cool Dispenser',
                                  'Bottle Rack',
                                  'Manual Pump',
                                  'Tissue',
                                  'Mini Water Dispenser'
                                ],
                                onSelected: (String? selection) {
                                  adminPro.setSelectedProduct(selection!);
                                },
                                initialValue: adminPro.selectProduct,
                                hintText: 'Product',
                              ),
                              ...['Approved', 'Rejected'].map((filter) {
                                final isSelected =
                                    adminPro.selectedMissingAdjustFilter ==
                                        filter;

                                return InkWell(
                                  onTap: () {
                                    adminPro
                                        .setSelectedMissingAdjustFilter(filter);
                                    // adminPro.fetchInitialMissingAdjustment(
                                    //     routeQuery:
                                    //         adminPro.selectedRouteNoForReport,
                                    //     regionQuery: adminProvider
                                    //         .selectedRegionForCustomerReport,
                                    //     quantity:
                                    //         adminPro.quantityController.text,
                                    //     productCategory: adminPro.selectProduct,
                                    //     status: adminPro
                                    //         .selectedMissingAdjustFilter,
                                    //     staff: adminProvider.selectedValueforreport,
                                    //     staffType:
                                    //     adminProvider.selectedStaffTypeReport,
                                    //     toDate: adminPro.toDate,
                                    //     fromDate: adminPro.fromDate,
                                    //     queryText: adminPro
                                    //         .missingAdjustSearchController
                                    //         .text);
                                  },
                                  child: Container(
                                    height: 50,
                                    width: 206,
                                    decoration: BoxDecoration(
                                      color: isSelected ? blue8ED0 : whiteF5F5,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      filter,
                                      style: GoogleFonts.poppins(
                                        color:
                                            isSelected ? clFFFFFF : black1111,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                );
                              }),
                              Consumer<AdminProvider>(
                                builder: (context, adminPro, child) {
                                  return  SizedBox(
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
                                          'Sales Man',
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
                                  );
                                },
                              ),
                              // SizedBox(
                              //   width: 180,
                              //   child: CustomAutocompleteReportExample(
                              //     initialValue: adminProvider.selectedValueforreport,
                              //   ),
                              // ),
                              SizedBox(
                                width: 220,
                                child: CustomAutocompleteCustomerReport(
                                  initialValue: adminProvider
                                      .selectedValueforreport,
                                  options: adminPro
                                      .filterMissingAdjustmentList
                                      .map((e) => e.addedByName)
                                      .where((name) => name.isNotEmpty)
                                      .toSet()
                                      .toList()
                                    ..sort(),
                                  onChanged: (String value) {
                                    adminProvider
                                        .updateSelectedValue(
                                        value);
                                  },
                                ),
                              ),

                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                   SearchButton(
                                      onTap: () => adminPro
                                          .fetchInitialMissingAdjustment(
                                              routeQuery: adminPro
                                                  .selectedRouteNoForReport,
                                              regionQuery: adminProvider
                                                  .selectedRegionForCustomerReport,
                                              quantity: adminPro
                                                  .quantityController.text,
                                              productCategory:
                                                  adminPro.selectProduct,
                                              status: adminPro
                                                  .selectedMissingAdjustFilter,
                                              staff:
                                                  adminProvider.selectedValueforreport,
                                              staffType:
                                              adminProvider.selectedStaffTypeReport,
                                              toDate: adminPro.toDate,
                                              fromDate: adminPro.fromDate,
                                              queryText: adminPro
                                                  .missingAdjustSearchController
                                                  .text)),
                                  sizedBoxWT12,
                                  RefreshButton(onTap: () {
                                    adminPro
                                        .refreshMissingAdjustmentReport(adminProvider);
                                  }),
                                  sizedBoxWT12,
                                  ExcelDownloadButton(onTap: () {
                                    adminPro
                                        .downloadFilteredMissingAdjustmentAsExcelWebApi(
                                      regionQuery: adminProvider.selectedRegionForCustomerReport,
                                      fromDate: adminPro.fromDate,
                                      toDate: adminPro.toDate,
                                      routeQuery: adminPro.selectedRouteNoForReport,
                                      quantity: adminPro.quantityController.text,
                                      productCategory: adminPro.selectProduct,
                                      status: adminPro.selectedMissingAdjustFilter,
                                      staff: adminProvider.selectedValueforreport,
                                      staffType: adminProvider.selectedStaffTypeReport,
                                    );
                                  }),
                                ],
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    Expanded(
                      child: _buildDataTable(
                          columnsForMissingAdjustment,
                          convertMissingAdjustmentReportToRows(
                            adminPro,
                            adminPro.filterMissingAdjustmentList,
                            currentPageIndex:
                                adminPro.missingAdjustmentCurrentPageIndex,
                          ),
                          context),
                    ),
                  ],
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
                      : PaginationMissingWidget());
            }),
          ],
        );
      }),
    );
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
                  color: black1111, fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ),
        ),
      );
    }

    final List<double> colWidths = [];
    for (var col in columns) {
      if (col == 'SL')
        colWidths.add(50);
      else if (col == 'Region')
        colWidths.add(120);
      else if (col == 'Route')
        colWidths.add(100);
      else if (col.contains('Date'))
        colWidths.add(160);
      else if (col == 'Staff Name')
        colWidths.add(160);
      else if (col == 'Product')
        colWidths.add(200);
      else if (col == 'Quantity')
        colWidths.add(100);
      else if (col == 'Amount')
        colWidths.add(120);
      else if (col == 'Status')
        colWidths.add(120);
      else if (col == 'Remark')
        colWidths.add(200);
      else
        colWidths.add(150);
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
                    final serialNo =
                        rows[index].isNotEmpty ? rows[index][0].trim() : '';

                    // For alternate colors based on grouping, calculate color up to this index
                    // A simple optimization is tracking alternate color by counting unique serials up to this index
                    bool useAlternateColor = false;
                    String? lastSerial;
                    for (int i = 0; i <= index; i++) {
                      final s = rows[i].isNotEmpty ? rows[i][0].trim() : '';
                      if (s.isNotEmpty && s != lastSerial) {
                        useAlternateColor = !useAlternateColor;
                        lastSerial = s;
                      }
                    }

                    final rowColor = useAlternateColor ? clFFFFFF : whiteF7F7;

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
                                    fontSize: 15),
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

  List<List<String>> convertMissingAdjustmentReportToRows(
    ReportsProvider value,
    List<MissingAdjustmentModel> reports, {
    required int currentPageIndex,
  }) {
    List<List<String>> rows = [];

    for (var report in reports) {
      final routeNumbers = report.routeNumbers.join(', ');
      final dateTime = DateFormat('dd-MM-yyyy HH:mm').format(report.addedDate);

      bool isFirstRow = true;

      if (report.otherProducts.isEmpty) {
        rows.add([
          report.serialNo.toString(),
          report.regionName,
          routeNumbers,
          dateTime,
          report.addedByName,
          '-',
          '-',
          '-',
          report.status,
          report.remark,
        ]);
        continue;
      }

      for (var product in report.otherProducts) {
        rows.add([
          isFirstRow ? report.serialNo.toString() : "",
          isFirstRow ? report.regionName : "",
          isFirstRow ? routeNumbers : "",
          isFirstRow ? dateTime : "",
          isFirstRow ? report.addedByName : "",
          product.productName,
          product.quantity.toString(),
          (product.price * product.quantity).toStringAsFixed(2),
          isFirstRow ? report.status : "",
          isFirstRow ? report.remark : "",
        ]);

        isFirstRow = false;
      }
    }

    return rows;
  }
}

class PaginationMissingWidget extends StatelessWidget {
  const PaginationMissingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<AdminProvider, ReportsProvider>(
      builder: (context345, provider, reportsPro, child) {
        return FirestorePaginationWidget(
          totalDocCount: reportsPro.missingAdjustmentDocCount,
          pageSize: reportsPro.missingAdjustmentPageSize,
          currentPageIndex: reportsPro.missingAdjustmentCurrentPageIndex,
          isLoading: reportsPro.isLoadingMissingAdjustment,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            reportsPro.fetchMissingAdjustmentAtPage(
              pageIndex,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: reportsPro.missingAdjustSearchController.text,
              fromDate: reportsPro.fromDate,
              toDate: reportsPro.toDate,
              routeQuery: reportsPro.selectedRouteNoForReport,
              quantity: reportsPro.quantityController.text,
              productCategory: reportsPro.selectProduct,
              status: reportsPro.selectedMissingAdjustFilter,
              staff: provider.selectedValueforreport,
              staffType: provider.selectedStaffTypeReport,
            );
          },
          onPreviousPage: () {
            reportsPro.fetchMissingAdjustmentAtPage(
              reportsPro.missingAdjustmentCurrentPageIndex - 1,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: reportsPro.missingAdjustSearchController.text,
              fromDate: reportsPro.fromDate,
              toDate: reportsPro.toDate,
              routeQuery: reportsPro.selectedRouteNoForReport,
              quantity: reportsPro.quantityController.text,
              productCategory: reportsPro.selectProduct,
              status: reportsPro.selectedMissingAdjustFilter,
              staff: provider.selectedValueforreport,
              staffType: provider.selectedStaffTypeReport,
            );
          },
          onNextPage: (callType) {
            reportsPro.fetchMissingAdjustmentAtPage(
              reportsPro.missingAdjustmentCurrentPageIndex + 1,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: reportsPro.missingAdjustSearchController.text,
              fromDate: reportsPro.fromDate,
              toDate: reportsPro.toDate,
              routeQuery: reportsPro.selectedRouteNoForReport,
              quantity: reportsPro.quantityController.text,
              productCategory: reportsPro.selectProduct,
              status: reportsPro.selectedMissingAdjustFilter,
              staff: provider.selectedValueforreport,
              staffType: provider.selectedStaffTypeReport,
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
