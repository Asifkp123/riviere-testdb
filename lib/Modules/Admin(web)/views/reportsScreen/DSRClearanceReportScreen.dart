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

class DSRClearanceReportScreen extends StatelessWidget {
  DSRClearanceReportScreen({super.key});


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

      /// FIVE GALLON BOTTLE
      if (report.fiveGallonBottle.isNotEmpty) {

        if ((report.fiveGallonBottle["FACILITY"] ?? 0) > 0) {
          rows.add([
            report.serialNumber.toString(),
            report.region,
            report.routeNumber,
            report.executiveRemark,
            report.executiveRemark,
            report.managerRemark,
            report.managerRemark,
            report.customerCategory,
            report.customerName,
            report.customerId,
            report.customerPhone,
            report.serviceDay,
            report.dsrBottle.toString(),
            report.location,
            report.buildingName,
            report.buildingNumber,
            report.floor,
            report.roomNumber,
            "Five Gallon Bottle (Facility)",
            report.fiveGallonBottle["FACILITY"].toString()
          ]);
        }

        if ((report.fiveGallonBottle["DEPOSIT"] ?? 0) > 0) {
          rows.add([
            report.serialNumber.toString(),
            report.region,
            report.routeNumber,
            report.executiveRemark,
            report.executiveRemark,
            report.managerRemark,
            report.managerRemark,
            report.customerCategory,
            report.customerName,
            report.customerId,
            report.customerPhone,
            report.serviceDay,
            report.dsrBottle.toString(),
            report.location,
            report.buildingName,
            report.buildingNumber,
            report.floor,
            report.roomNumber,
            "Five Gallon Bottle (Deposit)",
            report.fiveGallonBottle["DEPOSIT"].toString()
          ]);
        }
      }

      /// FOC
      if (report.foc.isNotEmpty) {
        rows.add([
          report.serialNumber.toString(),
          report.region,
          report.routeNumber,
          report.executiveRemark,
          report.executiveRemark,
          report.managerRemark,
          report.managerRemark,
          report.customerCategory,
          report.customerName,
          report.customerId,
          report.customerPhone,
          report.serviceDay,
          report.dsrBottle.toString(),
          report.location,
          report.buildingName,
          report.buildingNumber,
          report.floor,
          report.roomNumber,
          "FOC",
          report.foc
        ]);
      }

      /// MFOC
      if (report.mfoc.isNotEmpty) {
        rows.add([
          report.serialNumber.toString(),
          report.region,
          report.routeNumber,
          report.executiveRemark,
          report.executiveRemark,
          report.managerRemark,
          report.managerRemark,
          report.customerCategory,
          report.customerName,
          report.customerId,
          report.customerPhone,
          report.serviceDay,
          report.dsrBottle.toString(),
          report.location,
          report.buildingName,
          report.buildingNumber,
          report.floor,
          report.roomNumber,
          "MFOC",
          report.mfoc
        ]);
      }

      /// PRODUCTS MAP
      report.products.forEach((key, value) {
        rows.add([
          report.serialNumber.toString(),
          report.region,
          report.routeNumber,
          report.executiveRemark,
          report.executiveRemark,
          report.managerRemark,
          report.managerRemark,
          report.customerCategory,
          report.customerName,
          report.customerId,
          report.customerPhone,
          report.serviceDay,
          report.dsrBottle.toString(),
          report.location,
          report.buildingName,
          report.buildingNumber,
          report.floor,
          report.roomNumber,
          value["NAME"].toString(),
          value["QUANTITY"].toString()
        ]);
      });
    }

    return rows;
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
                style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w600,fontSize: 14)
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
          constraints:
          BoxConstraints(minWidth: MediaQuery.of(context).size.width - 32),
          child: Theme(
            data: Theme.of(context).copyWith(
              dataTableTheme: DataTableThemeData(
                headingTextStyle:  GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w600,fontSize: 14),
                dataTextStyle:  GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w400,fontSize: 15),
                horizontalMargin: 12,
                columnSpacing: 20,
                dividerThickness: 0.5,
                headingRowColor: MaterialStateProperty.all(blueF3FF),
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
                      style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w600,fontSize: 14)
                  ),
                )),
              ],
              rows: List.generate(
                rows.length,
                    (index) => DataRow(
                  color: MaterialStateProperty.all(
                    index.isEven ? clFFFFFF : whiteF7F7,
                  ),
                  cells: [
                    ...rows[index].map((cell) => DataCell(Text(
                        cell,
                        style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w400,fontSize: 15)
                    ))),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Column(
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
                        text: "DSR Clearance Report",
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
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: Consumer3<AdminWebProvider,AdminProvider,ReportsProvider>(
                  builder: (context, filterProvider,adminPro,rp, child) {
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
                                              .searchControllerforCustomerReport,
                                          hintText: 'Search Name, ID, Building Name',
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


                                      ],
                                    ),
                                  ),
                                  sizedBoxWT12,
                                  Row(
                                    children: [
                                      SearchButton(
                                        onTap: (){
                                          rp.fetchInitialDsrClearance(
                                            toDate: adminPro.toCustomerReportDate,
                                              fromDate: adminPro.fromCustomerReportDate,
                                            route: adminPro.selectedRouteNoForReport,

                                            regionQuery: adminPro.selectedRegionForCustomerReport
                                          );

                                        }

                                      ),
                                      sizedBoxWT12,
                                      RefreshButton(onTap: (){}),
                                      sizedBoxWT12,
                                      ExcelDownloadButton(onTap: (){}),
                                    ],
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                        sizedBoxHT16,

                        // Data Table
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildDataTable(headingsForCustomerConsumption,
                              convertCustomerReportToRows(rp.filterDsrClearanceReportListAdmin),  context),
                        ),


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
                child: va.isLoadingCustomers
                    ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    color: blue0DED,
                    // constraints: BoxConstraints(minHeight: 24,minWidth: 24),
                  ),
                )
                    : PaginationCustomerWidget());
          }),

        ],
      ),
    );
  }


}
class PaginationCustomerWidget extends StatelessWidget {
  const PaginationCustomerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.customersDocCount,
          pageSize: provider.customersPageSize,
          currentPageIndex: provider.customersCurrentPageIndex,
          isLoading: provider.isLoadingCustomers,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchCustomersReportAtPage(
                pageIndex,
                routeNumber: provider.selectedRouteNoForReport,
                serviceDayQuery: provider.selectedServiceDayForReport,
                regionQuery: provider.selectedRegionForCustomerReport,
                dsrBottlesQuery: provider.dsrbottlecontroller.text,
                queryText: provider.searchControllerforCustomerReport.text,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
                statusQuery: provider.selectedCustomerStatus,
                customerTypeQuery: provider.selectedCustomerTypeForReport,
                salesExecutiveQuery: provider.selectedValueforreport

            );
          },
          onPreviousPage: () {
            provider.fetchCustomersReportAtPage(
                provider.customersCurrentPageIndex - 1,
                routeNumber: provider.selectedRouteNoForReport,
                serviceDayQuery: provider.selectedServiceDayForReport,
                regionQuery: provider.selectedRegionForCustomerReport,
                dsrBottlesQuery: provider.dsrbottlecontroller.text,
                queryText: provider.searchControllerforCustomerReport.text,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
                statusQuery: provider.selectedCustomerStatus,
                customerTypeQuery: provider.selectedCustomerTypeForReport,
                salesExecutiveQuery: provider.selectedValueforreport

            );
          },
          onNextPage: (callType) {
            provider.fetchCustomersReportAtPage(
                provider.customersCurrentPageIndex + 1,
                routeNumber: provider.selectedRouteNoForReport,
                serviceDayQuery: provider.selectedServiceDayForReport,
                regionQuery: provider.selectedRegionForCustomerReport,
                dsrBottlesQuery: provider.dsrbottlecontroller.text,
                queryText: provider.searchControllerforCustomerReport.text,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
                statusQuery: provider.selectedCustomerStatus,
                customerTypeQuery: provider.selectedCustomerTypeForReport,
                salesExecutiveQuery: provider.selectedValueforreport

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