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
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';

import '../../../../Constants/report_section_widgets.dart';
import '../../../../Widgets/firestore_pagination_widget.dart';
import '../../../Cashier(Web)/models/CouponReportModel.dart';
import '../../controllers/admin_controllers.dart';
import '../../models/coupon_redemption_model.dart';

class CouponRedemptionReport extends StatelessWidget {
  CouponRedemptionReport({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> headingsForCustomerConsumption = [
    'Region',
    'Route',
   
    'Customer Type',
    'Customer Name',
    'Customer ID',
    'Customer Phone',
    'Coupon Book Code',
    'Redeemed Coupons',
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
                headingTextStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
                dataTextStyle: const TextStyle(fontSize: 14),
                horizontalMargin: 12,
                columnSpacing: 20,
                dividerThickness: 0.5,
                dataRowMinHeight: 48,
                dataRowMaxHeight: double.infinity,
                headingRowColor: MaterialStateProperty.all(blueF3FF),
              ),
            ),
            child: DataTable(
              border: TableBorder.all(
                color: Colors.white,
                width: 1.5,
              ),
              columns: columns
                  .map(
                    (column) => DataColumn(
                  label: Text(
                    column,
                    style: const TextStyle(
                      color: black1111,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
                  .toList(),
              rows: List.generate(rows.length, (index) {

                final model = rows[index];

                return DataRow(
                  color: MaterialStateProperty.all(
                    index.isEven ? Colors.white : whiteF5F5,
                  ),
                  cells: [

                    /// Region
                    DataCell(Text(model.region, style: tableTextStyle)),

                    /// Route
                    DataCell(Text(model.route, style: tableTextStyle)),

                    /// Customer Name
                    DataCell(Text(model.customerCategory, style: tableTextStyle)),

                    /// Customer Phone
                    DataCell(Text(model.customerName, style: tableTextStyle)),
                    DataCell(Text(model.customerId, style: tableTextStyle)),
                    DataCell(Text(model.customerPhone, style: tableTextStyle)),

                    /// Coupon Name
                    DataCell(
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: model.coupons.map((c) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Text(
                              c.couponName,
                              style: tableTextStyle,
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                    /// Redeemed Count
                    DataCell(
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: model.coupons.map((c) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Text(
                              c.redeemedCount.toString(),
                              style: tableTextStyle,
                            ),
                          );
                        }).toList(),
                      ),
                    ),




                  ],
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
  // Widget _buildDataTable(
  //     List<String> columns, List<List<String>> rows, BuildContext context) {
  //   final paginationProvider = Provider.of<PaginationProvider>(context);
  //   final paginatedRows = paginationProvider.getPaginatedData(rows);
  //
  //   final startIndex =
  //       (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;
  //
  //   return SizedBox(
  //     width: double.infinity,
  //     child: SingleChildScrollView(
  //       scrollDirection: Axis.horizontal,
  //       child: ConstrainedBox(
  //         constraints:
  //             BoxConstraints(minWidth: MediaQuery.of(context).size.width - 32),
  //         child: Theme(
  //           data: Theme.of(context).copyWith(
  //             dataTableTheme: DataTableThemeData(
  //               headingTextStyle: const TextStyle(
  //                 fontSize: 14,
  //                 fontWeight: FontWeight.w500,
  //                 color: Colors.white,
  //               ),
  //               dataTextStyle: const TextStyle(fontSize: 14),
  //               horizontalMargin: 12,
  //               columnSpacing: 20,
  //               dividerThickness: 0.5,
  //               headingRowColor: MaterialStateProperty.all(blueF3FF),
  //             ),
  //           ),
  //           child: DataTable(
  //             border: TableBorder.all(
  //               color: Colors.white,
  //               width: 1.5,
  //             ),
  //             decoration: const BoxDecoration(
  //               color: Colors.white,
  //             ),
  //             columns: [
  //               const DataColumn(
  //                 label: Text(
  //                   'SL',
  //                   style: TextStyle(
  //                       color: black1111,
  //                       fontSize: 14,
  //                       fontWeight: FontWeight.w600),
  //                 ),
  //               ),
  //               ...columns.map((column) => DataColumn(
  //                     label: Text(
  //                       column,
  //                       style: const TextStyle(
  //                           color: black1111,
  //                           fontSize: 14,
  //                           fontWeight: FontWeight.w600),
  //                     ),
  //                   )),
  //             ],
  //             rows: List.generate(
  //               paginatedRows.length,
  //               (index) => DataRow(
  //                 color: MaterialStateProperty.all(
  //                   index.isEven ? Colors.white : whiteF5F5,
  //                 ),
  //                 cells: [
  //                   DataCell(Text(
  //                     '${startIndex + index + 1}',
  //                     style: const TextStyle(
  //                         color: Color(0xFF545454),
  //                         fontSize: 14,
  //                         fontWeight: FontWeight.w600),
  //                   )),
  //                   ...paginatedRows[index].map((cell) => DataCell(Text(
  //                         cell,
  //                         style: const TextStyle(
  //                             color: Color(0xFF545454),
  //                             fontSize: 14,
  //                             fontWeight: FontWeight.w600),
  //                       ))),
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }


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
            crossAxisAlignment: CrossAxisAlignment.stretch,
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
                      offset:
                          const Offset(0, 4), // changes position of shadow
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
                                    'assets/arrow-right-double.png',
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
                 child: SingleChildScrollView(
                  child: Container(  decoration: const BoxDecoration(
                    color: clFFFFFF,

                  ),
                    child: Column(
                      children: [
                        Consumer2<ReportsProvider,AdminProvider>(
                          builder: (ctx,repPro,adminPro,child) {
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
                                              controller: repPro.couponRedemptionReportSearchQuery,
                                              hintText: 'Search ',
                                            ),
                                            CustomFilterButton(
                                              text: adminPro.fromEnquiryReportDate != null ? DateFormat('dd/MM/yyyy').format(adminPro.fromEnquiryReportDate!) : "From Date",
                                              onTap: () => adminPro
                                                  .selectFromDateEnquiryReport(context),
                                              trailingIcon: Icons.calendar_month,
                                              iconColor: const Color(0xff545454),
                                              width:140,
                                            ),
                                            CustomFilterButton(
                                              text:
                                              adminPro.toEnquiryReportDate != null ? DateFormat('dd/MM/yyyy').format(adminPro.toEnquiryReportDate!) : "To Date",
                                              onTap: () => adminPro
                                                  .selectToDateEnquiryReport(context),
                                              trailingIcon: Icons.calendar_month,
                                              iconColor: const Color(0xff545454),
                                              width:130,
                                            ),
                                            Consumer<AdminProvider>(
                                                builder: (ctx,p,child) {
                                                  return CustomDropdownButton(
                                                      options: p.regionListForRepost,
                                                      initialValue: p
                                                          .selectedRegionForCustomerReport,
                                                      hintText: " Region",
                                                      width: 180,
                                                      onSelected: (String value) {
                                                        p.onRegionChanged(value);
                                                      }

                                                  );
                                                }
                                            ),
                                            Consumer<AdminProvider>(
                                                builder: (ctx,p,child) {
                                                  return CustomDropdownButton(
                                                    width:160,
                                                    key: ValueKey(p
                                                        .selectedRegionForCustomerReport),
                                                    onChanged: (v) => p
                                                        .setSelectedRouteForCustomerReport(
                                                        v ?? 'Route'),
                                                    hintText: " Route",
                                                    options: p.getRoutesByRegion(
                                                        context,
                                                        p
                                                            .selectedRegionForCustomerReport),
                                                    onSelected: (String? selection) {
                                                      if (selection != null) {
                                                        p
                                                            .setSelectedRouteForCustomerReport(
                                                            selection);
                                                      }
                                                    },
                                                  );
                                                }
                                            ),
                                            Consumer<AdminProvider>(
                                                builder: (ctx,p,child) {
                                                  return CustomDropdownButton(
                                                    options:const [
                                                      'Customer Type',
                                                      'Residence Customer',
                                                      'Residence',
                                                      'Corporate customer',
                                                      'Watch Man',
                                                      'Shop',
                                                    ],
                                                    initialValue: p.selectedCustomerTypeForReport==""?'':p.selectedCustomerTypeForReport,
                                                    hintText: " Customer Type",
                                                    width: 230,
                                                    onSelected: (String? selection) {
                                                      if (selection != null) {
                                                        adminPro.setSelecteedCustomerTypeForCustomerReport(
                                                            selection);
                                                        print('Selected type: $selection');
                                                      }},

                                                  );
                                                }
                                            ),


                                          ],
                                        ),
                                      ),
                                      sizedBoxWT12,
                                      Row(
                                        children: [
                                          SearchButton(
                                            onTap: () => repPro.fetchInitialCouponRedemptionReport(
                                              routeQuery: adminPro.selectedRouteNoForReport,
                                              customerCategory: adminPro.selectedCustomerTypeForReport,
                                                    regionQuery: adminPro.selectedRegionForCustomerReport,
                                                    queryText: repPro.couponRedemptionReportSearchQuery.text,
                                                    fromDate: adminPro.fromEnquiryReportDate,
                                                    toDate: adminPro.toEnquiryReportDate,),
                                          ),
                                          sizedBoxWT12,
                                          Consumer<AdminProvider>(
                                              builder: (ctx,ap,child) {
                                                return RefreshButton(onTap: (){
                                                  ap.refreshCouponRedemptionReport(repPro);
                                                }
                                                );
                                              }
                                          ),
                                          sizedBoxWT12,
                                          ExcelDownloadButton(onTap:(){
                                            adminPro.downloadFilteredShiftedCustomerAsExcel(adminPro.filterShiftedCustomerReportList,adminPro.fromEnquiryReportDate,adminPro.toEnquiryReportDate);

                                          }),
                                        ],
                                      ),
                                    ],
                                  );
                                },
                              ),
                            );
                          }
                        ),
                        sizedBoxHT10,



                        // Data Table
                        Consumer<ReportsProvider>(
                            builder: (ctx,v,child) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                child: _buildDataTable(headingsForCustomerConsumption,
                                    v.filterCouponRedemptionReportList, context),
                              );
                            }
                        ),
                      ],
                    ),
                  ),
                                   ),
               ),
              Consumer<ReportsProvider>(
                  builder: (context,va,child) {
                    return Padding(
                        padding: const EdgeInsets.all(16),
                        child:  va.isLoadingCouponRedemptionReport?const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(color: blue0DED,
                            // constraints: BoxConstraints(minHeight: 24,minWidth: 24),
                          ),
                        ) :PaginationCrWidget()
                    );
                  }
              ),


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
    return Consumer2<AdminProvider,ReportsProvider>(
      builder: (context, provider,rp, child) {
        return FirestorePaginationWidget(
          totalDocCount: rp.couponRedemptionReportDocCount ,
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
            );
          },
          onPreviousPage: () {
            rp.fetchCouponRedemptionReportAtPage(
              rp.couponRedemptionReportCurrentPageIndex  -1,

              routeQuery: provider.selectedRouteNoForReport,
              customerCategory: provider.selectedCustomerTypeForReport,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: rp.couponRedemptionReportSearchQuery.text,
              fromDate: provider.fromEnquiryReportDate,
              toDate: provider.toEnquiryReportDate,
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