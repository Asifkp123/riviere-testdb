import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/views/bulk_change/widgets.dart';

import '../../models/adminModels.dart';
import '../reportsScreen/serviceAgreementReportScreen.dart';

class ChangeScreen extends StatelessWidget {
   ChangeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Consumer<AdminProvider>(
          builder: (context, provider, _) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 8),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.arrow_back),
                      sizedBoxWT8,
                      Text(
                        "Change",
                        style: GoogleFonts.poppins(
                            fontSize: 22, fontWeight: FontWeight.w500,color: black1111),
                      ),
                    ],
                  ),
                 sizedBoxHT18,
                  Text("From", style: GoogleFonts.poppins(color: grey5454, fontWeight: FontWeight.w600, fontSize: 16)),
                  sizedBoxHT10,
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.end,
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      field("Region",
                          child: CustomPopupDropdown(
                            width: 200,
                              innerWidth: 133,
                              title: "Region",
                              items: provider.regionListForRepost,
                              selectedValue: provider.selectedRegionForCustomerReport,
                              onSelect: (v){
                              provider.onRegionChanged(v);

                              })),
                      field("Route",
                          child:CustomPopupDropdown(
                              width: 200,
                              innerWidth: 133,
                              title: "Route",
                              items:provider.getRoutesByRegion(
                                  context,
                                  provider
                                      .selectedRegionForCustomerReport),
                              selectedValue: provider.selectedRouteNoForReport,
                              onSelect: (v) => provider.selectValue(
                                  'routeFrom', v))),
                      field("Location",
                          child: CustomPopupDropdown(
                              width: 200,
                              innerWidth: 133,
                              title: "Location",
                              items: provider.locationDetailsList
                                  .map((loc) => loc.locationName)
                                  .toList(),
                              selectedValue: provider.selectedRouteNoForReport,
                              onSelect: (v) => provider.selectValue(
                                  'locationFrom', v))),
                      field(
                        "Sales Executive",
                        child: Consumer<AdminProvider>(
                          builder: (context, provider, child) {
                            return CustomPopupDropdown2(
                              title: "Sales Executive",
                              width: 260,
                              innerWidth: 240,

                              selectedValue: provider.selectedSalesExecutive,

                              items: provider.salesExecutives,

                              onSelect: (value) {
                                final id = value['id'] ?? '';
                                final name = value['name'] ?? '';

                                provider.setSelectedSalesExecutive(id, name);
                              },
                            );
                          },
                        ),
                      ),

                      field("Salesman",
                          child: Consumer<AdminProvider>(
                            builder: (context, provider, child) {
                              return CustomPopupDropdown2(
                                title: "Salesman",
                                width: 260,
                                innerWidth: 240,

                                selectedValue: provider.selectedSalesMans,

                                items: provider.salesMan,

                                onSelect: (value) {
                                  provider.setSelectedSalesMan(
                                    provider.selectedSalesMans!,
                                  );
                                },
                              );
                            },
                          ),
                      ),
                      field(
                        "Building",
                        child: CustomPopupDropdown(
                          width: 200,
                          innerWidth: 133,
                          title: "Building",
                          items: provider.buildingList,
                          selectedValue: provider.selectedBuildingFrom,
                          onSelect: (v) => provider.selectValue('buildingFrom', v),
                        ),
                      ),
                      field("Service Day",
                          child: CustomPopupDropdown(
                              width: 210,
                              innerWidth: 133,
                              title: "Service Day",
                              items: provider.serviceDays,
                              selectedValue: provider.selectedServiceDayFrom,
                              onSelect: (v) => provider.selectValue(
                                  'serviceDayFrom', v))),
                      // 🔹 Search & Button
                      ElevatedButton.icon(


                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff2C3F9D),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25)),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 15),
                        ),
                        onPressed:(){
                          provider.fetchInitialChangedCustomersReport(
                            salesExecutiveQuery:provider.selectedSalesExecutive?['name'],
                            salesManQuery: provider.selectedSalesMans?['name'],
                            regionQuery: provider.selectedRegionForCustomerReport,
                            serviceDayQuery: provider.selectedServiceDayFrom,

                          );
                        },
                        icon: const Icon(Icons.search, color: Colors.white),
                        label: Text("Search",
                            style: GoogleFonts.poppins(color: Colors.white)),
                      ),
                      const SizedBox(width: 10),
                      IconButton(
                        onPressed: (){},
                        icon: const Icon(Icons.refresh),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // 🔹 TO SECTION
                  Text("To",
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600, fontSize: 16)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 15,
                    runSpacing: 15,
                    children: [
                      field("Region",
                          child: CustomPopupDropdown(
                              width: 200,
                              innerWidth: 133,
                              title: "Region",
                              items: provider.regions,
                              selectedValue: provider.selectedRegionTo,
                              onSelect: (v){
                                provider.selectValue('regionTo', v);

                              }
                                  )),
                      field("Route",
                          child: CustomPopupDropdown(
                              width: 200,
                              innerWidth: 133,
                              title: "Route",
                              items:provider.getRoutesByRegion(
                                  context,
                                  provider.selectedRegionTo),
                              selectedValue: provider.selectedRouteTo,
                              onSelect: (v) => provider.selectValue('routeTo', v))),
                      field("Location",
                          child: textField(provider.selectedLocationTo)),
                      field("Sales Executive",
                          child: textField("Rashid")),
                      field("Salesman",
                          child: textField(provider.selectedSalesmanTo)),
                      field("Building",
                          child: textField(provider.selectedBuildingTo)),
                      field("Service Day",
                          child: CustomPopupDropdown(
                              width: 200,
                              innerWidth: 133,
                              title: "Service Day",
                              items: provider.serviceDays,
                              selectedValue: provider.selectedServiceDayTo,
                              onSelect: (v) =>
                                  provider.selectValue('serviceDayTo', v))),
                    ],
                  ),
                  const SizedBox(height: 20),


                  const SizedBox(height: 20),

                  // 🔹 Table
                  _buildDataTable(
                      convertCustomerReportToRows(provider.filterCustomersReportList), ),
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
                  // _buildDataTable( convertCustomerReportToRows(provider.filterCustomersReportList),),
                  const SizedBox(height: 30),

                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff2C3F9D),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25)),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 12),
                      ),
                      onPressed: (){
                        provider.changeCustomers(
                          addedByName: "Admin",
                            addedByPhone: '',
                            toRegion:provider.selectedRegionTo,
                            toRoute:provider.selectedRouteTo,
                          toServiceDay: provider.selectedServiceDayTo
                        );
                      },
                      child: Text("Change",
                          style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w600)),
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      ),
    );
  }

  Widget field(String title, {required Widget child}) {
    return SizedBox(
      width: 260,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: GoogleFonts.poppins(color: grey5454,
                  fontWeight: FontWeight.w400, fontSize: 12)),
          const SizedBox(height: 2),
          child,
        ],
      ),
    );
  }

  Widget textField(String value) {
    return Container(
      height: 40,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: whiteF5F5,
        boxShadow: [
          BoxShadow(
            spreadRadius: 0,
            color: cl000000.withValues(alpha: 0.04),
            blurRadius: 15,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Text(value,
          style: GoogleFonts.poppins(fontSize: 14, color: Colors.black)),
    );
  }

  List<List<String>> convertCustomerReportToRows(
      List<CustomerReportModel> reports,
      ) {
    return reports.map((report) {
      return [
        report.serialNo?.toString() ?? '-',
        report.region,
        report.route,
        report.customerCategory,
        report.customerName,
        report.customerId,
        report.customerPhone,
        report.serviceDay.join(', '),
        report.dsrBottles.toString(),
        report.customerPrice.toString(),

      ];
    }).toList();
  }

  Widget _buildDataTable( List<List<String>> rows,) {
    final headers = [
      "SL",
      "Region",
      "Routes",
      "Customer Type",
      "Customer Name",
      "Customer ID",
      "Phone Number",
      "Service Day",
      "DSR Bottles",
      "Price"
    ];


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
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Table(
        border: TableBorder.symmetric(
          inside: BorderSide(color: Colors.grey.shade300),
        ),
        columnWidths: const {
          0: FixedColumnWidth(50),
        },
        children: [
          TableRow(
            decoration: const BoxDecoration(color: Color(0xffEAF2FF)),
            children: headers
                .map(
                  (h) => Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(h,
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600, fontSize: 13)),
              ),
            )
                .toList(),
          ),
          ...rows.map(
                (r) => TableRow(
              children: r
                  .map((cell) => Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(cell,
                    style: GoogleFonts.poppins(fontSize: 13)),
              ))
                  .toList(),
            ),
          ),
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
              // routeNumber: provider.selectedRouteNoForReport,
              serviceDayQuery: provider.selectedServiceDayFrom,
              regionQuery: provider.selectedRegionForCustomerReport,
              // dsrBottlesQuery: provider.dsrbottlecontroller.text,
              // queryText: provider.searchControllerforCustomerReport.text,
              // fromDate: provider.fromCustomerReportDate,
              // toDate: provider.toCustomerReportDate,
              // statusQuery: provider.selectedCustomerStatus,

            );
          },
          onPreviousPage: () {
            provider.fetchCustomersReportAtPage(
              provider.customersCurrentPageIndex - 1,
              // routeNumber: provider.selectedRouteNoForReport,
              serviceDayQuery: provider.selectedServiceDayFrom,
              regionQuery: provider.selectedRegionForCustomerReport,
              // dsrBottlesQuery: provider.dsrbottlecontroller.text,
              // queryText: provider.searchControllerforCustomerReport.text,
              // fromDate: provider.fromCustomerReportDate,
              // toDate: provider.toCustomerReportDate,
              // statusQuery: provider.selectedCustomerStatus,

            );
          },
          onNextPage: (callType) {
            provider.fetchCustomersReportAtPage(
              provider.customersCurrentPageIndex + 1,
              // routeNumber: provider.selectedRouteNoForReport,
              serviceDayQuery: provider.selectedServiceDayFrom,
              regionQuery: provider.selectedRegionForCustomerReport,
              // dsrBottlesQuery: provider.dsrbottlecontroller.text,
              // queryText: provider.searchControllerforCustomerReport.text,
              // fromDate: provider.fromCustomerReportDate,
              // toDate: provider.toCustomerReportDate,
              // statusQuery: provider.selectedCustomerStatus,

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