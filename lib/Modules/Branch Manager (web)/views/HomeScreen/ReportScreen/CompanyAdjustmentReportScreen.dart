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

import '../../../../../Constants/report_section_widgets.dart';
import '../../../Providers/branch_manager_provider.dart';


class CompanyAdjustmentReportScreenBM extends StatelessWidget {
  CompanyAdjustmentReportScreenBM({super.key});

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
      body:Consumer3<ReportsProvider,DashboardScreenProviderForAdmin,BranchManagerProvider>(
          builder: (context34,adminPro,sidebarProvider,value,child) {
            return Column(crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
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
                        text:  "Company Adjustment Report",
                        fontSize: 22,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                ),
                sizedBoxHT10,
                Expanded(
                  child: SingleChildScrollView(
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
                            child:LayoutBuilder(
                              builder: (context, constraints) {
                                return Wrap(
                                  spacing: 12,
                                  runSpacing: 12,
                                  alignment: WrapAlignment.start,
                                  crossAxisAlignment: WrapCrossAlignment.end,
                                  children: [
                                    CustomSearchField(

                                      width: sidebarProvider.isReportSidebarVisible?300:400,

                                      controller: adminPro.missingAdjustSearchController,
                                      hintText: 'Search Here',

                                    ),
                                    CustomFilterButton(

                                      text: adminPro.fromDate != null
                                          ? DateFormat('dd/MM/yyyy').format(adminPro.fromDate!)
                                          : "From Date",
                                      onTap: () => adminPro.selectFromDate(context),
                                      trailingIcon: Icons.calendar_month,
                                      iconColor: const Color(0xff545454),
                                      width: !sidebarProvider.isReportSidebarVisible?160:140,
                                    ),
                                    CustomFilterButton(
                                      text: adminPro.toDate != null
                                          ? DateFormat('dd/MM/yyyy').format(adminPro.toDate!)
                                          : "To Date",
                                      onTap: () => adminPro.selectToDate(context),
                                      trailingIcon: Icons.calendar_month,
                                      iconColor: const Color(0xff545454),
                                      width:!sidebarProvider.isReportSidebarVisible?140: 120,
                                    ),
                                    CustomDropdownButton(
                                      options: value.regionListForRepost,
                                      initialValue: value.selectedRegionForCustomerReport,
                                      hintText: "Region",
                                      width: !sidebarProvider.isReportSidebarVisible?160:130,
                                      onSelected: (String val) =>
                                          value.onRegionNewEnquiryChanged(val),
                                    ),
                                    CustomDropdownButton(
                                      width: 120,
                                      initialValue: adminPro.selectedRouteNoForReport,

                                      onChanged: (v) =>
                                          adminPro.setSelectedRouteForMissingReport(v),
                                      hintText: "Route",
                                      options: value.getRoutesByRegion(
                                          context, value.selectedRegionForCustomerReport),
                                      onSelected: (String? selection) {
                                        if (selection != null) {
                                          adminPro.setSelectedRouteForMissingReport(selection);
                                        }
                                      },
                                    ),
                                    CustomDropdownButton(
                                      width: 180,
                                      options: [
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
                                      final isSelected = adminPro.selectedMissingAdjustFilter == filter;

                                      return InkWell(
                                        onTap: () {
                                          adminPro.setSelectedMissingAdjustFilter(filter);
                                          adminPro.fetchInitialMissingAdjustment(
                                              routeQuery: adminPro.selectedRouteNoForReport,
                                              regionQuery: value.selectedRegionForCustomerReport,
                                              quantity: adminPro.quantityController.text,
                                              productCategory:  adminPro.selectProduct,
                                              status: adminPro.selectedMissingAdjustFilter,
                                              staff: value.selectedValueforreport,
                                              toDate: adminPro.toDate,
                                              fromDate: adminPro.fromDate,
                                              queryText: adminPro.missingAdjustSearchController.text
                                          );
                                        },
                                        child: Container(
                                          height:50,
                                          width: 206,
                                          decoration: BoxDecoration(
                                            color: isSelected?blue8ED0:whiteF5F5,
                                            borderRadius: BorderRadius.circular(16),
                                          ),
                                          alignment: Alignment.center,
                                          child: Text(
                                            filter,
                                            style: GoogleFonts.poppins(
                                              color:isSelected?clFFFFFF:black1111,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      );
                                    }),

                                    Container(
                                      width: 130,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(25.79),
                                        color: clFFFFFF,
                                        border: Border.all(width: 0.86, color: Color(0xff9b9b9b)),
                                      ),
                                      child: TextField(

                                        style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff111111),
                                          fontSize: 12.04,
                                        ),
                                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                        maxLength: 6,
                                        controller: adminPro.quantityController,
                                        decoration: InputDecoration(
                                          fillColor: Colors.white,
                                          filled: true,
                                          hintText: 'Quantity',
                                          counterText: '',
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(30.0),
                                            borderSide: BorderSide.none,
                                          ),
                                        ),
                                        keyboardType: TextInputType.phone,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 180,
                                      child: CustomAutocompleteReportExample(
                                        initialValue: value.selectedValueforreport,
                                      ),
                                    ),

                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SearchButton(
                                            onTap: () => adminPro.fetchInitialMissingAdjustment(
                                                routeQuery: adminPro.selectedRouteNoForReport,
                                                regionQuery: value.selectedRegionForCustomerReport,
                                                quantity: adminPro.quantityController.text,
                                                productCategory:  adminPro.selectProduct,
                                                status: adminPro.selectedMissingAdjustFilter,
                                                staff: value.selectedValueforreport,
                                                toDate: adminPro.toDate,
                                                fromDate: adminPro.fromDate,
                                                queryText: adminPro.missingAdjustSearchController.text
                                            )),
                                        sizedBoxWT12,
                                        RefreshButton(onTap: () {
                                          adminPro.refreshMissingAdjustmentReportBM(value);
                                        }),
                                        sizedBoxWT12,
                                        ExcelDownloadButton(onTap: () {
                                          adminPro.downloadFilteredMissingAdjustmentAsExcelWeb(adminPro.filterMissingAdjustmentList, adminPro.fromDate, adminPro.toDate);
                                        }),
                                      ],
                                    ),
                                  ],
                                );
                              },
                            ),


                          ),

                          _buildDataTable(columnsForMissingAdjustment,
                              convertMissingAdjustmentReportToRows(adminPro,adminPro.filterMissingAdjustmentList,currentPageIndex:adminPro.missingAdjustmentCurrentPageIndex,), context),
                        ],
                      ),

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
          }
      ),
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

  List<List<String>> convertMissingAdjustmentReportToRows(ReportsProvider value,
      List<MissingAdjustmentModel> reports, {
        required int currentPageIndex, // Add this
      }) {
    List<List<String>> rows = [];

    // Starting serial number for this page
    double startSerialNo = (currentPageIndex * value.missingAdjustmentPageSize) + 1;
    int serialNo = startSerialNo as int;

    for (var report in reports) {
      final routeNumbers = report.routeNumbers.join(', ');
      final formattedDate = DateFormat('dd-MM-yyyy HH:mm').format(report.addedDate);

      if (report.otherProducts.isEmpty) {
        rows.add([
          serialNo.toString(),
          report.regionName,
          routeNumbers,
          formattedDate,
          report.addedByName,
          '-', // Product
          '-', // Quantity
          '-', // Amount
          report.status,
          report.remark,
        ]);
        serialNo++;
      } else {
        for (var product in report.otherProducts) {
          rows.add([
            serialNo.toString(),
            report.regionName,
            routeNumbers,
            formattedDate,
            report.addedByName,
            product.productName,
            product.quantity.toString(),
            (product.price * product.quantity).toStringAsFixed(2), // Total Amount
            report.status,
            report.remark,
          ]);
          serialNo++;
        }
      }
    }

    return rows;
  }




}

class PaginationMissingWidget extends StatelessWidget {
  const PaginationMissingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<BranchManagerProvider,ReportsProvider>(
      builder: (context345, provider,reportsPro, child) {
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
              productCategory:  reportsPro.selectProduct,
              status: reportsPro.selectedMissingAdjustFilter,
              staff: provider.selectedValueforreport,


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
              productCategory:  reportsPro.selectProduct,
              status: reportsPro.selectedMissingAdjustFilter,
              staff: provider.selectedValueforreport,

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
              productCategory:  reportsPro.selectProduct,
              status: reportsPro.selectedMissingAdjustFilter,
              staff: provider.selectedValueforreport,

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