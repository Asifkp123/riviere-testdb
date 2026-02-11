import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Constants/report_section_widgets.dart';

import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';

import '../../../Branch Manager (web)/views/HomeScreen/ReportScreen/ServiceAgreementReportScreenBM.dart';
import '../../models/lost_adjustment_model.dart';



class LostAdjustmentReportScreen extends StatelessWidget {
  LostAdjustmentReportScreen({super.key});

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
    'Adjustment Type',
    'Bottle Count',
    'Reason',
    'Remarks',
  ];

  @override
  Widget build(BuildContext context) {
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
                  color: cl000000.withValues(alpha: 0.12),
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
                        'assets/arrow-right-double.png',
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
            child: SingleChildScrollView(
              child: Consumer2<ReportsProvider,AdminProvider>(
                builder: (context, adminPro,adPro, _) {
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
                              hintText: 'Search customer / phone',
                            ),

                            CustomFilterButton(
                              text: adPro.fromEnquiryReportDate != null ? DateFormat('dd/MM/yyyy').format(adPro.fromEnquiryReportDate!) : "From Date",
                              onTap: () => adPro
                                  .selectFromDateEnquiryReport(context),
                              trailingIcon: Icons.calendar_month,
                              iconColor: const Color(0xff545454),
                              width:140,
                            ),
                            CustomFilterButton(
                              text:
                              adPro.toEnquiryReportDate != null ? DateFormat('dd/MM/yyyy').format(adPro.toEnquiryReportDate!) : "To Date",
                              onTap: () => adPro
                                  .selectToDateEnquiryReport(context),
                              trailingIcon: Icons.calendar_month,
                              iconColor: const Color(0xff545454),
                              width:130,
                            ),
                            CustomDropdownButton(
                              options: adPro.regionListForRepost,
                              initialValue: adPro
                                  .selectedRegionForCustomerReport,
                              hintText: "Region",
                              width: 120,
                              onSelected: (String value) =>
                                  adPro.onRegionChanged(value),
                            ),
                            CustomDropdownButton(
                              width:110,
                              key: ValueKey(adPro
                                  .selectedRegionForCustomerReport),
                              onChanged: (v) => adPro
                                  .setSelectedRouteForCustomerReport(
                                  v ?? 'Route'),
                              hintText: "Route",
                              options: adPro.getRoutesByRegion(
                                  context,
                                  adPro
                                      .selectedRegionForCustomerReport),
                              onSelected: (String? selection) {
                                if (selection != null) {
                                  adPro
                                      .setSelectedRouteForCustomerReport(
                                      selection);
                                }
                              },
                            ),
                            CustomDropdownButton(
                              options:const [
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
                                  adPro.setSelecteedCustomerTypeForCustomerReport(
                                      selection);
                                  print('Selected type: $selection');
                                }},

                            ),

                            /// 🔍 ACTION BUTTONS
                            SearchButton(
                              onTap: () => adminPro
                                  .fetchInitialLostAdjustmentReport(
                                customerTypeQuery: adPro.selectedCustomerTypeForReport,
                                regionQuery: adPro.selectedRegionForCustomerReport,
                                fromDate: adPro.fromEnquiryReportDate,
                                toDate: adPro.toEnquiryReportDate,
                                routeNumber: adminPro.selectedRouteNoForReport,

                                queryText: adminPro
                                    .lostAdjustmentSearchController.text,

                              ),
                            ),

                            RefreshButton(
                              onTap:
                              adminPro.refreshLostAdjustmentReport,
                            ),

                            // ExcelDownloadButton(
                            //   onTap: () => adminPro
                            //       .downloadLostAdjustmentAsExcel(
                            //     adminPro.filterLostAdjustmentReportList,
                            //     adminPro.fromLostAdjustmentDate,
                            //     adminPro.toLostAdjustmentDate,
                            //   ),
                            // ),
                          ],
                        ),
                      ),

                      sizedBoxHT16,

                      /// 🔸 TABLE
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: _buildDataTable(
                          headings,
                          _convertToRows(
                              adminPro.filteredLostAdjustmentReportList),
                          context,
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
                    : PaginationLostAdjustmentWidget(),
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
    return list.map((e) {
      return [
        e.serialNo.toString(),
        e.dateTime != null
            ? DateFormat('dd-MM-yyyy hh:mm a').format(e.dateTime!)
            : '-',
        e.region,
        e.route,
        "e.staffType",
        "e.staffName",
        e.customerName,
        e.customerId,
        "e.phone",
        "e.adjustmentType",
        "e.bottleCount.toString()",
        "e.reason",
        "e.remarks",
      ];
    }).toList();
  }

  /// 🔹 TABLE UI
  Widget _buildDataTable(
      List<String> columns,
      List<List<String>> rows,
      BuildContext context) {
    if (rows.isEmpty) {
      return const Center(child: Text('No Data Found!'));
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: MaterialStateProperty.all(blueF3FF),
        columnSpacing: 20,
        columns: columns
            .map((c) => DataColumn(
          label: Text(
            c,
            style: GoogleFonts.poppins(
                fontWeight: wt600, fontSize: 14),
          ),
        ))
            .toList(),
        rows: rows
            .map(
              (r) => DataRow(
            cells: r
                .map(
                  (c) => DataCell(Text(
                c,
                style: GoogleFonts.poppins(fontSize: 15),
              )),
            )
                .toList(),
          ),
        )
            .toList(),
      ),
    );
  }
}
class PaginationLostAdjustmentWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<ReportsProvider>(
      builder: (context, p, _) {
        return FirestorePaginationWidget(
          totalDocCount: p.lostAdjustmentDocCount,
          pageSize: p.lostAdjustmentPageSize,
          currentPageIndex: p.lostAdjustmentCurrentPageIndex,
          isLoading: p.isLoadingLostAdjustment,
          onPageSelected: (i, _) =>
              p.fetchLostAdjustmentReportAtPage(i),
          onPreviousPage: () =>
              p.fetchLostAdjustmentReportAtPage(
                  p.lostAdjustmentCurrentPageIndex - 1),
          onNextPage: (_) =>
              p.fetchLostAdjustmentReportAtPage(
                  p.lostAdjustmentCurrentPageIndex + 1), callType: '',
        );
      },
    );
  }
}
