import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Constants/report_section_widgets.dart';

import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';

import '../../../Branch Manager (web)/views/HomeScreen/ReportScreen/ServiceAgreementReportScreenBM.dart';
import '../../models/lost_adjustment_model.dart';
import 'allCustomersScreen.dart';

class LostAdjustmentReportScreen extends StatelessWidget {
  final String? userRole;
  final String? branchRegion;
  LostAdjustmentReportScreen({super.key, this.userRole, this.branchRegion});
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
      backgroundColor: clFFFFFF,
      body: Column(
        children: [
          /// 🔹 HEADER
          Container(
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
            decoration: BoxDecoration(
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: cl000000.withOpacity(0.12),
                  blurRadius: 15,
                  offset: const Offset(1, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                if (!sidebarProvider.isReportSidebarVisible)
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: whiteF4F5,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: InkWell(
                      onTap: sidebarProvider.toggleReportSidebarVisibility,
                      child: Image.asset(
                        'assets/web/arrow-right-double.png',
                        scale: 4,
                      ),
                    ),
                  ),
                sizedBoxWT16,
                Text_Widget(
                  text: "Lost Adjustment Report",
                  fontSize: 22,
                  fontweight: wt500,
                ),
              ],
            ),
          ),

          sizedBoxHT10,

          /// 🔹 BODY
          Expanded(
            child: Container(
              child: Consumer2<ReportsProvider, AdminProvider>(
                builder: (context, adminPro, adPro, _) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      /// 🔸 FILTER SECTION
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            CustomSearchField(
                              controller:
                                  adminPro.lostAdjustmentSearchController,
                              hintText: 'Search customer / phone / code',
                            ),

                            CustomFilterButton(
                              text: (adPro.fromEnquiryReportDate != null &&
                                      adPro.toEnquiryReportDate != null)
                                  ? '${DateFormat('dd/MM').format(adPro.fromEnquiryReportDate!)} – ${DateFormat('dd/MM/yyyy').format(adPro.toEnquiryReportDate!)}'
                                  : 'Date Range',
                              onTap: () =>
                                  adPro.selectDateRangeEnquiryReport(context),
                              trailingIcon: Icons.date_range,
                              iconColor: const Color(0xff545454),
                              width: 200,
                            ),
                            if (userRole != 'Branch Manager')
                              CustomDropdownButton(
                                options: adPro.regionListForRepost,
                                initialValue:
                                    adPro.selectedRegionForCustomerReport,
                                hintText: "Region",
                                width: 120,
                                onSelected: (String value) =>
                                    adPro.onRegionChanged(value),
                              ),
                            CustomDropdownButton(
                              width: 110,
                              key: ValueKey(
                                  adPro.selectedRegionForCustomerReport),
                              onChanged: (v) =>
                                  adPro.setSelectedRouteForCustomerReport(
                                      v ?? 'Route'),
                              hintText: "Route",
                              options: adPro.getRoutesByRegion(context,
                                  userRole == 'Branch Manager'
                                      ? branchRegion!
                                      : adPro.selectedRegionForCustomerReport),
                              onSelected: (String? selection) {
                                if (selection != null) {
                                  adPro.setSelectedRouteForCustomerReport(
                                      selection);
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
                                  adPro.setSelectedServiceDayForCustomerReport(
                                      selection);
                                }
                              },
                              initialValue: adPro.selectedServiceDayForReport,
                              hintText: 'Service Day',
                            ),
                            SizedBox(
                              width: 180,
                              child: CustomAutocompleteReportExampleBM(
                                  initialValue: adPro.selectedValueforreport),
                            ),
                            CustomDropdownButton(
                              options: const [
                                'Customer Type',
                                'Residence Customer',
                                'Residence',
                                'Corporate customer',
                                'Watch Man',
                                'Shop',
                              ],
                              initialValue: adPro.selectedCustomerTypeForReport,
                              hintText: "Customer Type",
                              width: 160,
                              onSelected: (String? selection) {
                                if (selection != null) {
                                  adPro
                                      .setSelecteedCustomerTypeForCustomerReport(
                                          selection);
                                  print('Selected type: $selection');
                                }
                              },
                            ),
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

                            Consumer<ReportsProvider>(
                                builder: (context, value, _) {
                                  return SizedBox(
                                    width: 180,
                                    child:                             Consumer<AdminProvider>(
                                        builder: (context, adminController, _) {
                                          return CustomAutocompleteCustomerReport(
                                          options: value
                                              .filteredLostAdjustmentReportList
                                              .map((e) => e.customerName)
                                              .where((name) => name.isNotEmpty)
                                              .toSet()
                                              .toList(),
                                          initialValue: adminController.selectedValueforreport?? '',
                                          onChanged: (value) {
                                            adminController.updateSelectedValue(value);
                                          },
                                        );
                                      }
                                    ),
                                  );
                                }),
                            SizedBox(
                              width: context.width/28,
                              child: ExcelDownloadButton(
                                onTap: () =>
                                    adminPro.exportAllLostAdjustmentExcelApi(
                                  queryText: adminPro.lostAdjustmentSearchController.text,
                                  regionQuery: userRole == 'Branch Manager'
                                      ? branchRegion
                                      : adPro.selectedRegionForCustomerReport,
                                  customerTypeQuery: adPro.selectedCustomerTypeForReport,
                                  routeNumber: adminPro.selectedRouteNoForReport,
                                  deliveryDay: adPro.selectedServiceDayForReport,
                                  staff: adPro.selectedValueforreport,
                                  fromDate: adPro.fromEnquiryReportDate,
                                  toDate: adPro.toEnquiryReportDate,
                                  staffType: adPro.selectedStaffTypeReport,
                                ),
                              ),
                            ),
                            /// 🔍 ACTION BUTTONS
                            SearchButton(
                              onTap: () =>
                                  adminPro.fetchInitialLostAdjustmentReport(
                                staff: adPro.selectedValueforreport,
                                deliveryDay: adPro.selectedServiceDayForReport,
                                customerTypeQuery:
                                    adPro.selectedCustomerTypeForReport,
                                regionQuery:
                                    userRole == 'Branch Manager'
                                        ? branchRegion
                                        : adPro.selectedRegionForCustomerReport,
                                fromDate: adPro.fromEnquiryReportDate,
                                toDate: adPro.toEnquiryReportDate,
                                routeNumber: adminPro.selectedRouteNoForReport,
                                queryText: adminPro
                                    .lostAdjustmentSearchController.text,
                                staffType: adPro.selectedStaffTypeReport,
                              ),
                            ),

                            RefreshButton(
                              onTap: () {
                                adminPro.refreshLostAdjustmentReport(adPro);
                              },
                            ),
                          ],
                        ),
                      ),

                      sizedBoxHT16,

                      /// 🔸 TABLE
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildDataTable(
                            headings,
                            _convertToRows(
                                adminPro.filteredLostAdjustmentReportList),
                            context,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),

          /// 🔹 PAGINATION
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
