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
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';

import '../../../../Constants/report_section_widgets.dart';
import '../../models/shifted_customers_model.dart';
import 'allCustomersScreen.dart';

class ShiftedCustomersReportScreen extends StatelessWidget {
  ShiftedCustomersReportScreen({super.key});

  List<String> headingsForShiftCustomer = [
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
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);
    return Scaffold(
      backgroundColor: clFFFFFF,
      body: Column(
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
                                sidebarProvider.toggleReportSidebarVisibility();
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
                  text: "Shifted Customers Report",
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
                child: Consumer<AdminProvider>(
                    builder: (context, adminPro, child) {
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
                                            .shiftedCustomerSearchController,
                                        hintText: 'Search ',
                                      ),
                                      CustomFilterButton(
                                        text: adminPro.fromEnquiryReportDate !=
                                                null
                                            ? DateFormat('dd/MM/yyyy').format(
                                                adminPro.fromEnquiryReportDate!)
                                            : "From Date",
                                        onTap: () => adminPro
                                            .selectFromDateEnquiryReport(
                                                context),
                                        trailingIcon: Icons.calendar_month,
                                        iconColor: const Color(0xff545454),
                                        width: 140,
                                      ),
                                      CustomFilterButton(
                                        text: adminPro.toEnquiryReportDate !=
                                                null
                                            ? DateFormat('dd/MM/yyyy').format(
                                                adminPro.toEnquiryReportDate!)
                                            : "To Date",
                                        onTap: () => adminPro
                                            .selectToDateEnquiryReport(context),
                                        trailingIcon: Icons.calendar_month,
                                        iconColor: const Color(0xff545454),
                                        width: 130,
                                      ),
                                      Consumer<AdminProvider>(
                                          builder: (ctx, p, child) {
                                        return CustomDropdownButton(
                                            options: p.regionListForRepost,
                                            initialValue: p
                                                .selectedRegionForCustomerReport,
                                            hintText: "Previous Region",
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
                                          hintText: "Previous Route",
                                          options: p.getRoutesByRegion(context,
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
                                            'Watch Man',
                                            'Shop',
                                          ],
                                          initialValue:
                                              p.selectedCustomerTypeForReport ==
                                                      ""
                                                  ? ''
                                                  : p.selectedCustomerTypeForReport,
                                          hintText: "Previous Customer Type",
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
                                      Consumer<AdminProvider>(
                                          builder: (ctx, p, child) {
                                            return CustomDropdownButton(
                                                options: p.regionListForRepost,
                                                initialValue: p
                                                    .selectedShiftedRegionForCustomerReport,
                                                hintText: "Shifted Region",
                                                width: 180,
                                                onSelected: (String value) {
                                                  p.onShiftedRegionChanged(value);
                                                });
                                          }),
                                      Consumer<AdminProvider>(
                                          builder: (ctx, p, child) {
                                            return CustomDropdownButton(
                                              width: 160,
                                              key: ValueKey(p
                                                  .selectedShiftedRegionForCustomerReport),
                                              onChanged: (v) => p
                                                  .setSelectedShiftedRouteForCustomerReport(
                                                  v ?? 'Route'),
                                              hintText: "Shifted Route",
                                              options: p.getRoutesByRegion(context,
                                                  p.selectedShiftedRegionForCustomerReport),
                                              onSelected: (String? selection) {
                                                if (selection != null) {
                                                  p.setSelectedShiftedRouteForCustomerReport(
                                                      selection);
                                                }
                                              },
                                            );
                                          }),
                                      Consumer<AdminProvider>(
                                          builder: (ctx, p, child) {
                                            return Container(
                                              width: 180,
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
                                                  'Customer Care'
                                                ],
                                                value:
                                                    p.selectedStaffTypeReport,
                                                onChanged: (String? selection) {
                                                  if (selection != null) {
                                                    p.setSelectedStaffTypeReport(
                                                        selection);
                                                    p.setSelectedExecutive("");
                                                  }
                                                },
                                              ),
                                            );
                                          }),

                                      Consumer<AdminProvider>(
                                          builder: (context, adminController, _) {
                                            return SizedBox(
                                              width: 180,
                                              child: CustomAutocompleteCustomerReport(
                                                options: adminController
                                                    .filterShiftedCustomerReportList
                                                    .map((e) => e.customerName)
                                                    .where((name) => name.isNotEmpty)
                                                    .toSet()
                                                    .toList(),
                                                initialValue: adminController.selectedShiftedCustomerName?? '',
                                                onChanged: (value) {
                                                  adminController.setSelectedShiftedCustomerName(value);
                                                },
                                              ),
                                            );
                                          }),
                                    ],
                                  ),
                                ),
                                sizedBoxWT12,
                                Row(
                                  children: [
                                    SearchButton(
                                      onTap: () => adminPro
                                          .fetchInitialShiftedCustomerReport(
                                              customerTypeQuery: adminPro
                                                  .selectedCustomerTypeForReport,
                                              regionQuery: adminPro
                                                  .selectedRegionForCustomerReport,
                                          shiftedRegionQuery: adminPro
                                                  .selectedShiftedRegionForCustomerReport,
                                              queryText:
                                                  adminPro
                                                      .shiftedCustomerSearchController
                                                      .text,
                                              fromDate: adminPro
                                                  .fromEnquiryReportDate,
                                              toDate:
                                                  adminPro.toEnquiryReportDate,
                                              routeNumber: adminPro
                                                  .selectedRouteNoForReport,
                                        shiftedRouteNumber: adminPro
                                                  .selectedShiftedRouteNoForReport,
                                              staffType: adminPro.selectedStaffTypeReport,
                                              salesExecutiveQuery: adminPro.selectedExecutive,
                                              customerNameQuery: adminPro.selectedShiftedCustomerName,
                                      ),
                                    ),
                                    sizedBoxWT12,
                                    Consumer<AdminProvider>(
                                        builder: (ctx, ap, child) {
                                      return RefreshButton(onTap: () {
                                        ap.refreshShiftedCustomerReport();
                                      });
                                    }),
                                    sizedBoxWT12,
                                    Consumer<AdminProvider>(
                                        builder: (ctx, ap, child) {
                                          if(adminPro.isDownloadShiftCustomerExcel){
                                            return const Center(child: Padding(
                                              padding: EdgeInsets.all(8.0),
                                              child: CircularProgressIndicator(),
                                            ));
                                          }
                                        return ExcelDownloadButton(onTap: () {
                                          adminPro
                                              .downloadFilteredShiftedCustomerAsExcel(
                                              adminPro.filterShiftedCustomerReportList,
                                                  adminPro.fromEnquiryReportDate,
                                                  adminPro.toEnquiryReportDate);
                                        });
                                      }
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                      sizedBoxHT16,
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildDataTable(
                              headingsForShiftCustomer,
                              convertShiftedCustomerReportToRows(
                                  adminPro.filterShiftedCustomerReportList),
                              context),
                        ),
                      ),
                    ],
                  );
                })),
          ),
          Consumer<AdminProvider>(builder: (context, va, child) {
            return Padding(
                padding: const EdgeInsets.all(16),
                child: va.isLoadingShiftedCustomer
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          color: blue0DED,
                          // constraints: BoxConstraints(minHeight: 24,minWidth: 24),
                        ),
                      )
                    : PaginationShiftedWidget());
          }),
        ],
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
      if (col == 'SL')
        colWidths.add(60);
      else if (col == 'Date&Time')
        colWidths.add(180);
      else if (col.contains('Name') || col.contains('Address'))
        colWidths.add(200);
      else if (col.contains('Phone') ||
          col.contains('Region') ||
          col.contains('Type'))
        colWidths.add(150);
      else if (col.contains('Route') ||
          col.contains('Floor') ||
          col.contains('Number') ||
          col.contains('ID') ||
          col.contains('Bottles') ||
          col.contains('Day'))
        colWidths.add(120);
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
                              child: Text(rows[index][colIndex],
                                  style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 15)),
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
  const PaginationShiftedWidget({Key? key}) : super(key: key);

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
              shiftedRegionQuery: provider.selectedShiftedRegionForCustomerReport,
              shiftedRouteNumber: provider.selectedShiftedRouteNoForReport,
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
              shiftedRegionQuery: provider.selectedShiftedRegionForCustomerReport,
              shiftedRouteNumber: provider.selectedShiftedRouteNoForReport,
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
              shiftedRegionQuery: provider.selectedShiftedRegionForCustomerReport,
              shiftedRouteNumber: provider.selectedShiftedRouteNoForReport,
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
