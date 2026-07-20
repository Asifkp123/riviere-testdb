import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';

import '../../../../Constants/report_section_widgets.dart';
import '../../../../Widgets/firestore_pagination_widget.dart';
import '../../models/adminModels.dart';
import 'allCustomersScreen.dart';

class DSRClearanceReportScreen extends StatelessWidget {
  final String? userRole;
  final String? branchRegion;
  DSRClearanceReportScreen({super.key, this.userRole, this.branchRegion});

  List<String> headingsForCustomerConsumption = [
    'SL',
    'Region',
    'Route',
    'Sales Executive',
    'Executive Remark',
    'Sales Manager',
    'Sales Manager Remark',
    'Customer Type',
    'Customer Name',
    'Customer ID',
    'Phone Number',
    'Service Day',
    'DSR Bottles',
    'Address',
    'Building Name',
    'Building Number',
    'Floor',
    'Room Number',
    'Product',
    'Quantity'
  ];
  List<List<String>> convertCustomerReportToRows(
      List<DsrClearanceRequestsModelForAdmin> reports) {
    List<List<String>> rows = [];

    for (var report in reports) {
      List<List<String>> productRows = [];

      /// FIVE GALLON BOTTLE
      if (report.fiveGallonBottle.isNotEmpty) {
        if ((report.fiveGallonBottle["FACILITY"] ?? 0) > 0) {
          productRows.add([
            "Five Gallon Bottle (Facility)",
            report.fiveGallonBottle["FACILITY"].toString()
          ]);
        }

        if ((report.fiveGallonBottle["DEPOSIT"] ?? 0) > 0) {
          productRows.add([
            "Five Gallon Bottle (Deposit)",
            report.fiveGallonBottle["DEPOSIT"].toString()
          ]);
        }
      }

      /// FOC
      if (report.foc.isNotEmpty) {
        productRows.add(["FOC", report.foc]);
      }

      /// MFOC
      if (report.mfoc.isNotEmpty) {
        productRows.add(["MFOC", report.mfoc]);
      }

      /// PRODUCTS
      report.products.forEach((key, value) {
        productRows
            .add([value["NAME"].toString(), value["QUANTITY"].toString()]);
      });

      /// ADD ROWS
      for (int i = 0; i < productRows.length; i++) {
        if (i == 0) {
          /// FIRST ROW → FULL CUSTOMER DATA
          rows.add([
            report.serialNumber.toString(),
            report.region,
            report.routeNumber,
            report.executiveName,
            report.executiveRemark,
            report.managerName,
            report.managerRemark,
            report.customerCategory,
            report.customerName,
            report.customerId,
            report.customerPhone,
            report.serviceDay.toString(),
            report.dsrBottle.toString(),
            report.location,
            report.buildingName,
            report.buildingNumber,
            report.floor,
            report.roomNumber,
            productRows[i][0],
            productRows[i][1],
          ]);
        } else {
          /// NEXT ROWS → ONLY PRODUCT DATA
          rows.add([
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            productRows[i][0],
            productRows[i][1],
          ]);
        }
      }
    }

    return rows;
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

  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {
    if (rows.isEmpty) {
      return SizedBox(
        width: double.infinity,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text('No Data Found!',
                style: GoogleFonts.poppins(
                    color: black1111,
                    fontWeight: FontWeight.w600,
                    fontSize: 14)),
          ),
        ),
      );
    }

    final List<double> colWidths = [];
    for (var col in columns) {
      if (col == 'SL') colWidths.add(60);
      else if (col == 'Region') colWidths.add(120);
      else if (col == 'Route') colWidths.add(100);
      else if (col == 'Sales Executive') colWidths.add(150);
      else if (col == 'Executive Remark') colWidths.add(200);
      else if (col == 'Sales Manager') colWidths.add(150);
      else if (col == 'Sales Manager Remark') colWidths.add(200);
      else if (col == 'Customer Type') colWidths.add(140);
      else if (col == 'Customer Name') colWidths.add(200);
      else if (col == 'Customer ID') colWidths.add(120);
      else if (col == 'Phone Number') colWidths.add(150);
      else if (col == 'Service Day') colWidths.add(120);
      else if (col == 'DSR Bottles') colWidths.add(100);
      else if (col == 'Address') colWidths.add(250);
      else if (col == 'Building Name') colWidths.add(200);
      else if (col == 'Building Number') colWidths.add(140);
      else if (col == 'Floor') colWidths.add(100);
      else if (col == 'Room Number') colWidths.add(120);
      else if (col == 'Product') colWidths.add(200);
      else if (col == 'Quantity') colWidths.add(100);
      else colWidths.add(150);
    }
    double totalWidth =
        colWidths.fold(0.0, (a, b) => a + b) + (columns.length * 20);

    List<Color> rowColors = [];
    bool isWhite = false;
    for (int i = 0; i < rows.length; i++) {
      if (rows[i][0].isNotEmpty) {
        isWhite = !isWhite;
      }
      rowColors.add(isWhite ? clFFFFFF : whiteF7F7);
    }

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
                    final rowColor = rowColors[index];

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

  @override
  Widget build(BuildContext context) {
    final adminProForInit = Provider.of<AdminProvider>(context, listen: false);
    final reportsProForInit = Provider.of<ReportsProvider>(context, listen: false);
    if (userRole == 'Branch Manager' && branchRegion != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (adminProForInit.selectedRegionForCustomerReport != branchRegion) {
          adminProForInit.selectedRegionForCustomerReport = branchRegion!;
          adminProForInit.getRoutesByRegion(context, branchRegion!);
          reportsProForInit.fetchInitialDsrClearance(
            selectedStaff: adminProForInit.selectedValueforreport,
            queryText: reportsProForInit.dsrClearanceSearchQuery.text,
            toDate: adminProForInit.toCustomerReportDate,
            fromDate: adminProForInit.fromCustomerReportDate,
            route: adminProForInit.selectedRouteNoForReport,
            regionQuery: branchRegion,
          );
        }
      });
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Column(
        children: [
          Consumer<DashboardScreenProviderForAdmin>(
              builder: (context32, sidebarProvider, child) {
            return Container(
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
                    text: "DSR Clearance Report",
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
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
                child:
                    Consumer3<AdminWebProvider, AdminProvider, ReportsProvider>(
                  builder: (context, filterProvider, adminPro, rp, child) {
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
                                              rp.dsrClearanceSearchQuery,
                                          hintText: 'Search Name, ID, Phone',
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

                                        if (userRole != 'Branch Manager')
                                          Consumer<AdminProvider>(
                                              builder: (ctx, ad, child) {
                                            print("=== REGION DEBUG ===");
                                            print(
                                                "regionListForRepost: ${ad.regionListForRepost}");
                                            print(
                                                "regionListForRepost length: ${ad.regionListForRepost.length}");
                                            print(
                                                "selectedRegionForCustomerReport: ${ad.selectedRegionForCustomerReport}");
                                            print("====================");

                                            return CustomDropdownButton(
                                              options: ad.regionListForRepost,
                                              initialValue: ad
                                                  .selectedRegionForCustomerReport,
                                              hintText: "Region",
                                              width: 120,
                                              onSelected: (String value) {
                                                print("Region Selected: $value");
                                                ad.onRegionChanged(value);
                                              },
                                            );
                                          }),
                                        Consumer<AdminProvider>(
                                            builder: (ctx, adPro, child) {
                                          return CustomDropdownButton(
                                            width: 110,
                                            key: ValueKey(adPro
                                                .selectedRegionForCustomerReport),
                                            onChanged: (v) => adPro
                                                .setSelectedRouteForCustomerReport(
                                                    v ?? 'Route'),
                                            hintText: "Route",
                                            options: adPro.getRoutesByRegion(
                                                context,
                                                userRole == 'Branch Manager'
                                                    ? branchRegion!
                                                    : adPro
                                                        .selectedRegionForCustomerReport),
                                            onSelected: (String? selection) {
                                              if (selection != null) {
                                                adPro
                                                    .setSelectedRouteForCustomerReport(
                                                        selection);
                                              }
                                            },
                                          );
                                        }),
                                        SizedBox(
                                          width: 220,
                                          child: Consumer<ReportsProvider>(
                                              builder: (context,value,child) {
                                                return CustomAutocompleteCustomerReport(
                                                  initialValue: adminPro
                                                      .selectedValueforreport,
                                                  options: value
                                                      .filterDsrClearanceReportListAdmin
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

                                      ],
                                    ),
                                  ),
                                  sizedBoxWT12,
                                  Row(
                                    children: [
                                      SearchButton(onTap: () {
                                        rp.fetchInitialDsrClearance(
                                          selectedStaff: adminPro.selectedValueforreport,
                                            queryText:
                                                rp.dsrClearanceSearchQuery.text,
                                            toDate:
                                                adminPro.toCustomerReportDate,
                                            fromDate:
                                                adminPro.fromCustomerReportDate,
                                            route: adminPro
                                                .selectedRouteNoForReport,
                                            regionQuery: userRole == 'Branch Manager'
                                                ? branchRegion
                                                : adminPro
                                                    .selectedRegionForCustomerReport);
                                      }),
                                      sizedBoxWT12,
                                      RefreshButton(onTap: () {
                                        rp.clearDsrClearanceFilters(adminPro);
                                      }),
                                      sizedBoxWT12,
                                      ExcelDownloadButton(onTap: () async {
                                        await rp.exportAllDsrClearanceExcelApi(
                                          selectedStaff: adminPro.selectedValueforreport,
                                          queryText: rp.dsrClearanceSearchQuery.text,
                                          regionQuery: userRole == 'Branch Manager'
                                              ? branchRegion
                                              : adminPro.selectedRegionForCustomerReport,
                                          statusQuery: adminPro.selectedRouteNoForReport,
                                          fromDate: adminPro.fromCustomerReportDate,
                                          toDate: adminPro.toCustomerReportDate,
                                          adminPro: adminPro,
                                        );
                                      }),
                                      // sizedBoxWT12,
                                      // InkWell(
                                      //   onTap: () async {
                                      //     await adminPro.generateDsrClearancePdf(
                                      //         rp.filterDsrClearanceReportListAdmin);
                                      //   },
                                      //   child: Container(
                                      //     height: 50,
                                      //     width: 50,
                                      //     decoration: BoxDecoration(
                                      //       shape: BoxShape.circle,
                                      //       color: whiteFFFF,
                                      //       border: Border.all(
                                      //         color: Color(0xFF2C3F9D),
                                      //       ),
                                      //       boxShadow: [
                                      //         BoxShadow(
                                      //           color: const Color(0xFF000000)
                                      //               .withOpacity(0.2),
                                      //           offset: const Offset(0, 4),
                                      //           blurRadius: 4,
                                      //           spreadRadius: -1,
                                      //         ),
                                      //       ],
                                      //     ),
                                      //     child: Image.asset(
                                      //       color: Color(0xFF2C3F9D),
                                      //       "assets/icons/pdf.png",
                                      //       scale: 4,
                                      //     ),
                                      //   ),
                                      // ),
                                    ],
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                        sizedBoxHT16,

                        // Data Table
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: _buildDataTable(
                                headingsForCustomerConsumption,
                                convertCustomerReportToRows(
                                    rp.filterDsrClearanceReportListAdmin),
                                context),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
          ),
          Consumer<ReportsProvider>(builder: (context, va, child) {
            return Padding(
                padding: const EdgeInsets.all(16),
                  child: va.isLoadingDsrClearanceReport
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          color: blue0DED,
                          // constraints: BoxConstraints(minHeight: 24,minWidth: 24),
                        ),
                      )
                    : PaginationDsrWidget(
                        userRole: userRole,
                        branchRegion: branchRegion,
                      ));
          }),
        ],
      ),
    );
  }
}

class PaginationDsrWidget extends StatelessWidget {
  final String? userRole;
  final String? branchRegion;
  const PaginationDsrWidget({super.key, this.userRole, this.branchRegion});

  @override
  Widget build(BuildContext context) {
    return Consumer2<AdminProvider, ReportsProvider>(
      builder: (context, provider, rp, child) {
        return FirestorePaginationWidget(
          totalDocCount: rp.dsrClearanceReportDocCount,
          pageSize: rp.dsrClearanceReportPageSize,
          currentPageIndex: rp.dsrClearanceReportCurrentPageIndex,
          isLoading: rp.isLoadingDsrClearanceReport,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            rp.fetchDsrClearanceAtPage(
              selectedStaff: provider.selectedValueforreport,
              pageIndex,
              statusQuery: provider.selectedRouteNoForReport,
              regionQuery: userRole == 'Branch Manager'
                  ? branchRegion
                  : provider.selectedRegionForCustomerReport,
              queryText: rp.dsrClearanceSearchQuery.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
            );
          },
          onPreviousPage: () {
            rp.fetchDsrClearanceAtPage(
              selectedStaff: provider.selectedValueforreport,
              rp.dsrClearanceReportCurrentPageIndex - 1,
              statusQuery: provider.selectedRouteNoForReport,
              regionQuery: userRole == 'Branch Manager'
                  ? branchRegion
                  : provider.selectedRegionForCustomerReport,
              queryText: rp.dsrClearanceSearchQuery.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
            );
          },
          onNextPage: (callType) {
            rp.fetchDsrClearanceAtPage(
              selectedStaff: provider.selectedValueforreport,
              rp.dsrClearanceReportCurrentPageIndex + 1,
              statusQuery: provider.selectedRouteNoForReport,
              regionQuery: userRole == 'Branch Manager'
                  ? branchRegion
                  : provider.selectedRegionForCustomerReport,
              queryText: rp.dsrClearanceSearchQuery.text,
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
