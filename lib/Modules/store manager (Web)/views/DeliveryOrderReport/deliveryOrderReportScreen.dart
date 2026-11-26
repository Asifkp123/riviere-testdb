import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:universal_html/html.dart' as html;
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/store_manager_web_controller.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../utils/api_urls.dart';
import '../../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../../../SalesManager/modalClass/deliveryOrdelModel.dart';

class DeliveryOrderReportScreen extends StatefulWidget {
  DeliveryOrderReportScreen({super.key});

  @override
  State<DeliveryOrderReportScreen> createState() =>
      _DeliveryOrderReportScreenState();
}

class _DeliveryOrderReportScreenState extends State<DeliveryOrderReportScreen> {
  int currentPage = 1;
  int rowsPerPage = 10;

  List<String> allColumns = [
    'Route',
    'Total Load',
    'Balance',
    'Damage',
    'Total Sales',
    // 'Total Sales Amount',
    // 'Empty',
    'Empty Return',
    'New Agreements',
    'Extra Agreements',
    'Deposit',
    'Deposit Amount',
    'Return Agreements',
    'Deposit Return',
    'Deposit Return Amount',
    'Cancel Agreements',
    'Lost Agreements',
    'Missing',
    'Excess',
  ];

  // Widget _buildDataTable(List<Map<String, dynamic>> routeData,
  //     Map<String, dynamic>? totalRow, BuildContext context) {
  //   final double tableWidth = MediaQuery.of(context).size.width - 32;
  //
  //   List<Map<String, dynamic>> filteredRouteData = routeData;
  //   final provider =
  //       Provider.of<StoreManagerWebProvider>(context, listen: false);
  //   bool isExecutiveFilterActive =
  //       provider.selectedSalesExecutiveIds.isNotEmpty;
  //
  //   List<List<String>> rows = filteredRouteData.map((route) {
  //     String routeName = route['routeName']?.toString() ?? '';
  //     List<String> row = [
  //       routeName,
  //     ];
  //
  //     if (isExecutiveFilterActive) {
  //       List<String> matchedNames = [];
  //       for (String id in provider.selectedSalesExecutiveIds) {
  //         if (provider.executiveRoutesMap[id]?.contains(routeName) ?? false) {
  //           int idx = provider.salesExecutiveIds.indexOf(id);
  //           if (idx != -1 && idx < provider.salesExecutiveNames.length) {
  //             matchedNames.add(provider.salesExecutiveNames[idx]);
  //           }
  //         }
  //       }
  //       row.add(matchedNames.join(', '));
  //     }
  //
  //     row.addAll([
  //       route['totalLoad']?.toString() ?? '0',
  //       route['balance']?.toString() ?? '0',
  //       route['damage']?.toString() ?? '0',
  //       route['totalSales']?.toString() ?? '0',
  //       // (route['totalSalesAmount'] as double? ?? 0.0).toStringAsFixed(2),
  //       // route['empty']?.toString() ?? '0',
  //       route['emptyUnloaded']?.toString() ?? '0',
  //       route['newAgreements']?.toString() ?? '0',
  //       route['extraAgreements']?.toString() ?? '0',
  //       route['depositCount']?.toString() ?? '0',
  //       (route['depositAmount'] as double? ?? 0.0).toStringAsFixed(2),
  //       route['returnAgreements']?.toString() ?? '0',
  //       route['depositReturnCount']?.toString() ?? '0',
  //       (route['depositReturnAmount'] as double? ?? 0.0).toStringAsFixed(2),
  //       route['cancelAgreements']?.toString() ?? '0',
  //       route['lostAgreements']?.toString() ?? '0',
  //       route['missing']?.toString() ?? '0',
  //       route['excess']?.toString() ?? '0',
  //     ]);
  //     return row;
  //   }).toList();
  //
  //   if (filteredRouteData.isNotEmpty) {
  //     Map<String, dynamic> calculatedTotal = {
  //       'routeName': 'Total',
  //       'totalLoad': filteredRouteData.fold(
  //           0, (sum, route) => sum + (route['totalLoad'] as int? ?? 0)),
  //       'balance': filteredRouteData.fold(
  //           0, (sum, route) => sum + (route['balance'] as int? ?? 0)),
  //       'damage': filteredRouteData.fold(
  //           0, (sum, route) => sum + (route['damage'] as int? ?? 0)),
  //       'totalSales': filteredRouteData.fold(
  //           0, (sum, route) => sum + (route['totalSales'] as int? ?? 0)),
  //       // 'totalSalesAmount': filteredRouteData.fold(0.0, (sum, route) => sum + (route['totalSalesAmount'] as double? ?? 0.0)),
  //       // 'empty': filteredRouteData.fold(0, (sum, route) => sum + (route['empty'] as int? ?? 0)),
  //       'emptyUnloaded': filteredRouteData.fold(
  //           0, (sum, route) => sum + (route['emptyUnloaded'] as int? ?? 0)),
  //       'newAgreements': filteredRouteData.fold(
  //           0, (sum, route) => sum + (route['newAgreements'] as int? ?? 0)),
  //       'extraAgreements': filteredRouteData.fold(
  //           0, (sum, route) => sum + (route['extraAgreements'] as int? ?? 0)),
  //       'depositCount': filteredRouteData.fold(
  //           0, (sum, route) => sum + (route['depositCount'] as int? ?? 0)),
  //       'depositAmount': filteredRouteData.fold(0.0,
  //           (sum, route) => sum + (route['depositAmount'] as double? ?? 0.0)),
  //       'returnAgreements': filteredRouteData.fold(
  //           0, (sum, route) => sum + (route['returnAgreements'] as int? ?? 0)),
  //       'depositReturnCount': filteredRouteData.fold(0,
  //           (sum, route) => sum + (route['depositReturnCount'] as int? ?? 0)),
  //       'depositReturnAmount': filteredRouteData.fold(
  //           0.0,
  //           (sum, route) =>
  //               sum + (route['depositReturnAmount'] as double? ?? 0.0)),
  //       'cancelAgreements': filteredRouteData.fold(
  //           0, (sum, route) => sum + (route['cancelAgreements'] as int? ?? 0)),
  //       'lostAgreements': filteredRouteData.fold(
  //           0, (sum, route) => sum + (route['lostAgreements'] as int? ?? 0)),
  //       'missing': filteredRouteData.fold(
  //           0, (sum, route) => sum + (route['missing'] as int? ?? 0)),
  //       'excess': filteredRouteData.fold(
  //           0, (sum, route) => sum + (route['excess'] as int? ?? 0)),
  //     };
  //
  //     List<String> totalRowList = [
  //       'Total',
  //     ];
  //
  //     if (isExecutiveFilterActive) {
  //       totalRowList.add('');
  //     }
  //
  //     totalRowList.addAll([
  //       calculatedTotal['totalLoad']?.toString() ?? '0',
  //       calculatedTotal['balance']?.toString() ?? '0',
  //       calculatedTotal['damage']?.toString() ?? '0',
  //       calculatedTotal['totalSales']?.toString() ?? '0',
  //       // calculatedTotal['totalSalesAmount']?.toStringAsFixed(2) ?? '0',
  //       // calculatedTotal['empty']?.toString() ?? '0',
  //       calculatedTotal['emptyUnloaded']?.toString() ?? '0',
  //       calculatedTotal['newAgreements']?.toString() ?? '0',
  //       calculatedTotal['extraAgreements']?.toString() ?? '0',
  //       calculatedTotal['depositCount']?.toString() ?? '0',
  //       calculatedTotal['depositAmount']?.toStringAsFixed(2) ?? '0',
  //       calculatedTotal['returnAgreements']?.toString() ?? '0',
  //       calculatedTotal['depositReturnCount']?.toString() ?? '0',
  //       calculatedTotal['depositReturnAmount']?.toStringAsFixed(2) ?? '0',
  //       calculatedTotal['cancelAgreements']?.toString() ?? '0',
  //       calculatedTotal['lostAgreements']?.toString() ?? '0',
  //       calculatedTotal['missing']?.toString() ?? '0',
  //       calculatedTotal['excess']?.toString() ?? '0',
  //     ]);
  //
  //     rows.add(totalRowList);
  //   }
  //
  //   if (rows.isEmpty) {
  //     if (provider.isLoadingTable) {
  //       return const SizedBox.shrink();
  //     }
  //     return Center(
  //       child: Text(
  //         'No data available for the selected filters.',
  //         style: TextStyle(
  //           color: Colors.grey.shade600,
  //           fontSize: 16,
  //           fontWeight: FontWeight.w500,
  //         ),
  //       ),
  //     );
  //   }
  //
  //   return SizedBox(
  //     width: double.infinity,
  //     child: SingleChildScrollView(
  //       scrollDirection: Axis.horizontal,
  //       child: ConstrainedBox(
  //         constraints: BoxConstraints(minWidth: tableWidth),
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
  //               headingRowColor:
  //                   MaterialStateProperty.all(const Color(0xFFE3F2FD)),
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
  //                     color: Color(0xFF111111),
  //                     fontSize: 14,
  //                     fontWeight: FontWeight.w600,
  //                   ),
  //                 ),
  //               ),
  //               ...(() {
  //                 List<String> cols = List.from(allColumns);
  //                 if (isExecutiveFilterActive) {
  //                   cols.insert(1, 'Executive');
  //                 }
  //                 return cols;
  //               }())
  //                   .map((column) => DataColumn(
  //                         label: Text(
  //                           column,
  //                           style: const TextStyle(
  //                             color: Color(0xFF111111),
  //                             fontSize: 14,
  //                             fontWeight: FontWeight.w600,
  //                           ),
  //                         ),
  //                       )),
  //             ],
  //             rows: List.generate(
  //               rows.length,
  //               (index) => DataRow(
  //                 color: MaterialStateProperty.all(
  //                   rows[index][0] == 'Total'
  //                       ? Colors.grey.shade200
  //                       : (index.isEven
  //                           ? Colors.white
  //                           : const Color(0xFFF5F5F5)),
  //                 ),
  //                 cells: [
  //                   DataCell(Text(
  //                     rows[index][0] == 'Total' ? '' : '${index + 1}',
  //                     style: TextStyle(
  //                       color: const Color(0xFF545454),
  //                       fontSize: 14,
  //                       fontWeight: rows[index][0] == 'Total'
  //                           ? FontWeight.w700
  //                           : FontWeight.w600,
  //                     ),
  //                   )),
  //                   ...rows[index].map((cell) => DataCell(Text(
  //                         cell,
  //                         style: TextStyle(
  //                           color: const Color(0xFF545454),
  //                           fontSize: 14,
  //                           fontWeight: rows[index][0] == 'Total'
  //                               ? FontWeight.w700
  //                               : FontWeight.w600,
  //                         ),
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
  Widget _buildDataTable(List<Map<String, dynamic>> routeData,
      Map<String, dynamic>? totalRow, BuildContext context) {
    final double tableWidth = MediaQuery.of(context).size.width - 32;

    final provider = Provider.of<StoreManagerWebProvider>(context, listen: false);
    final bool isRouteFilterActive = provider.selectedForStock.isNotEmpty;
    final bool isExecutiveFilterActive =
        provider.selectedSalesExecutiveIds.isNotEmpty;

    List<Map<String, dynamic>> filteredRouteData = routeData;

    List<List<String>> rows = filteredRouteData.map((route) {
      // In executive mode this is already the executive's name (backend sets it).
      // In route mode this is the route number.
      String primaryLabel = route['routeName']?.toString() ?? '';

      List<String> row = [primaryLabel];

      row.addAll([
        route['totalLoad']?.toString() ?? '0',
        route['balance']?.toString() ?? '0',
        route['damage']?.toString() ?? '0',
        route['totalSales']?.toString() ?? '0',
        route['emptyUnloaded']?.toString() ?? '0',
        route['newAgreements']?.toString() ?? '0',
        route['extraAgreements']?.toString() ?? '0',
        route['depositCount']?.toString() ?? '0',
        (route['depositAmount'] as double? ?? 0.0).toStringAsFixed(2),
        route['returnAgreements']?.toString() ?? '0',
        route['depositReturnCount']?.toString() ?? '0',
        (route['depositReturnAmount'] as double? ?? 0.0).toStringAsFixed(2),
        route['cancelAgreements']?.toString() ?? '0',
        route['lostAgreements']?.toString() ?? '0',
        route['missing']?.toString() ?? '0',
        route['excess']?.toString() ?? '0',
      ]);
      return row;
    }).toList();

    if (filteredRouteData.isNotEmpty) {
      Map<String, dynamic> calculatedTotal = {
        'totalLoad': filteredRouteData.fold(0, (sum, r) => sum + (r['totalLoad'] as int? ?? 0)),
        'balance': filteredRouteData.fold(0, (sum, r) => sum + (r['balance'] as int? ?? 0)),
        'damage': filteredRouteData.fold(0, (sum, r) => sum + (r['damage'] as int? ?? 0)),
        'totalSales': filteredRouteData.fold(0, (sum, r) => sum + (r['totalSales'] as int? ?? 0)),
        'emptyUnloaded': filteredRouteData.fold(0, (sum, r) => sum + (r['emptyUnloaded'] as int? ?? 0)),
        'newAgreements': filteredRouteData.fold(0, (sum, r) => sum + (r['newAgreements'] as int? ?? 0)),
        'extraAgreements': filteredRouteData.fold(0, (sum, r) => sum + (r['extraAgreements'] as int? ?? 0)),
        'depositCount': filteredRouteData.fold(0, (sum, r) => sum + (r['depositCount'] as int? ?? 0)),
        'depositAmount': filteredRouteData.fold(0.0, (sum, r) => sum + (r['depositAmount'] as double? ?? 0.0)),
        'returnAgreements': filteredRouteData.fold(0, (sum, r) => sum + (r['returnAgreements'] as int? ?? 0)),
        'depositReturnCount': filteredRouteData.fold(0, (sum, r) => sum + (r['depositReturnCount'] as int? ?? 0)),
        'depositReturnAmount': filteredRouteData.fold(0.0, (sum, r) => sum + (r['depositReturnAmount'] as double? ?? 0.0)),
        'cancelAgreements': filteredRouteData.fold(0, (sum, r) => sum + (r['cancelAgreements'] as int? ?? 0)),
        'lostAgreements': filteredRouteData.fold(0, (sum, r) => sum + (r['lostAgreements'] as int? ?? 0)),
        'missing': filteredRouteData.fold(0, (sum, r) => sum + (r['missing'] as int? ?? 0)),
        'excess': filteredRouteData.fold(0, (sum, r) => sum + (r['excess'] as int? ?? 0)),
      };

      rows.add([
        'Total',
        calculatedTotal['totalLoad'].toString(),
        calculatedTotal['balance'].toString(),
        calculatedTotal['damage'].toString(),
        calculatedTotal['totalSales'].toString(),
        calculatedTotal['emptyUnloaded'].toString(),
        calculatedTotal['newAgreements'].toString(),
        calculatedTotal['extraAgreements'].toString(),
        calculatedTotal['depositCount'].toString(),
        (calculatedTotal['depositAmount'] as double).toStringAsFixed(2),
        calculatedTotal['returnAgreements'].toString(),
        calculatedTotal['depositReturnCount'].toString(),
        (calculatedTotal['depositReturnAmount'] as double).toStringAsFixed(2),
        calculatedTotal['cancelAgreements'].toString(),
        calculatedTotal['lostAgreements'].toString(),
        calculatedTotal['missing'].toString(),
        calculatedTotal['excess'].toString(),
      ]);
    }

    if (rows.isEmpty) {
      if (provider.isLoadingTable) return const SizedBox.shrink();
      return Center(
        child: Text(
          'No data available for the selected filters.',
          style: TextStyle(color: Colors.grey.shade600, fontSize: 16, fontWeight: FontWeight.w500),
        ),
      );
    }

    // "Route" column becomes "Executive" when the executive filter is active.
    final List<String> displayColumns = List.from(allColumns);
    if (isRouteFilterActive && isExecutiveFilterActive) {
      displayColumns[0] = 'Route/Executive';
    } else if (isExecutiveFilterActive) {
      displayColumns[0] = 'Executive';
    } else {
      displayColumns[0] = 'Route';
    }
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: tableWidth),
          child: Theme(
            data: Theme.of(context).copyWith(
              dataTableTheme: DataTableThemeData(
                headingTextStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white),
                dataTextStyle: const TextStyle(fontSize: 14),
                horizontalMargin: 12,
                columnSpacing: 20,
                dividerThickness: 0.5,
                headingRowColor: MaterialStateProperty.all(const Color(0xFFE3F2FD)),
              ),
            ),
            child: DataTable(
              border: TableBorder.all(color: Colors.white, width: 1.5),
              decoration: const BoxDecoration(color: Colors.white),
              columns: [
                const DataColumn(
                  label: Text('SL', style: TextStyle(color: Color(0xFF111111), fontSize: 14, fontWeight: FontWeight.w600)),
                ),
                ...displayColumns.map((column) => DataColumn(
                  label: Text(
                    column,
                    style: const TextStyle(color: Color(0xFF111111), fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                )),
              ],
              rows: List.generate(
                rows.length,
                    (index) => DataRow(
                  color: MaterialStateProperty.all(
                    rows[index][0] == 'Total'
                        ? Colors.grey.shade200
                        : (index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
                  ),
                  cells: [
                    DataCell(Text(
                      rows[index][0] == 'Total'
                          ? ''
                          : '${(provider.currentDeliveryReportPage - 1) * rowsPerPage + index + 1}',
                      style: TextStyle(
                        color: const Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: rows[index][0] == 'Total' ? FontWeight.w700 : FontWeight.w600,
                      ),
                    )),
                    ...rows[index].map((cell) => DataCell(Text(
                      cell,
                      style: TextStyle(
                        color: const Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: rows[index][0] == 'Total' ? FontWeight.w700 : FontWeight.w600,
                      ),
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
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<StoreManagerWebProvider>().clearProductsFilters();
      context.read<StoreManagerWebProvider>().fetchSalesExecutives();
    });
  }

  Widget build(BuildContext context) {
    return Consumer<StoreManagerWebProvider>(
        builder: (context44, filterProvider, child) {
      final totalPages = filterProvider.totalDeliveryReportRoutesCount > 0
          ? ((filterProvider.totalDeliveryReportRoutesCount / rowsPerPage).ceil() < 1
              ? 1
              : (filterProvider.totalDeliveryReportRoutesCount / rowsPerPage).ceil())
          : 1;
      final currentPg =
          filterProvider.currentDeliveryReportPage.clamp(1, totalPages);

      return Scaffold(
        backgroundColor: const Color(0xFFF4F4F4),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12),
                            topRight: Radius.circular(12),
                          ),
                        ),
                        child: Consumer<StoreManagerWebProvider>(
                          builder: (context, filterProvider, child) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 10),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 200,
                                            child: _buildDateRangeFieldCurrentReport(
                                                'Select Date Range', context),
                                          ),
                                          const SizedBox(width: 10),
                                          const SizedBox(
                                            width: 300,
                                            child: RouteSelection2Widget(width: 800),
                                          ),
                                          const SizedBox(width: 10),
                                          _buildSalesExecutiveDropdown(
                                              context, 'totalSales'),
                                          const Spacer(),
                                          InkWell(
                                            onTap: () {
                                              filterProvider.lastRouteDocument = null;
                                              filterProvider.hasMoreRoutes = true;
                                              filterProvider.routeDataList.clear();
                                              filterProvider.totalRowData = null;

                                              filterProvider.getDeliveryOrder(
                                                filterProvider.fromDateDelivery ?? DateTime.now(),
                                                filterProvider.toDateDelivery ?? DateTime.now(),
                                                limit: rowsPerPage,
                                              );
                                            },
                                            child: Container(
                                              height: 40,
                                              padding: const EdgeInsets.symmetric(horizontal: 24),
                                              decoration: BoxDecoration(
                                                color: blue3F9D,
                                                borderRadius: BorderRadius.circular(35),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black.withOpacity(0.05),
                                                    blurRadius: 4,
                                                    offset: const Offset(0, 2),
                                                  ),
                                                ],
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(Icons.search, color: whiteFFFF, size: 20),
                                                  sizedBoxWT8,
                                                  Text(
                                                    "Search",
                                                    style: TextStyle(
                                                      color: whiteFFFF,
                                                      fontWeight: wt600,
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          InkWell(
                                            onTap: () {
                                              filterProvider.clearRouteFilters();
                                            },
                                            child: Container(
                                              width: 40,
                                              height: 40,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: blue3F9D,
                                              ),
                                              child: Icon(
                                                Icons.replay,
                                                size: 25,
                                                color: whiteFFFF,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Consumer<StoreManagerWebProvider>(
                                              builder: (context, storeManagerPro, _) {
                                            return InkWell(
                                              onTap: () async {
                                                final regionId = storeManagerPro.currentStaffDetails?.staffRegionId ?? '';
                                                final fromDate = storeManagerPro.fromDateDelivery ?? DateTime.now();
                                                final toDate = storeManagerPro.toDateDelivery ?? DateTime.now();
                                                final fromStr = "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}";
                                                final toStr = "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}";

                                                final bool isRouteFilterActive =
                                                    storeManagerPro.selectedForStock.isNotEmpty;
                                                final bool isExecutiveFilterActive =
                                                    storeManagerPro.selectedSalesExecutiveIds.isNotEmpty;

                                                if (!isRouteFilterActive &&
                                                    !isExecutiveFilterActive &&
                                                    storeManagerPro.salesExecutiveIds.isEmpty) {
                                                  await storeManagerPro.fetchSalesExecutives();
                                                }

                                                String downloadUrl =
                                                    "$backendUrl/api/delivery-order-report/excel-direct?regionId=$regionId&fromDate=$fromStr&toDate=$toStr";
                                                if (isRouteFilterActive) {
                                                  downloadUrl += "&selectedRoute=${Uri.encodeComponent(storeManagerPro.selectedForStock)}";
                                                }
                                                if (isExecutiveFilterActive) {
                                                  downloadUrl += "&executiveIds=${storeManagerPro.selectedSalesExecutiveIds.join(',')}";
                                                } else if (!isRouteFilterActive) {
                                                  if (storeManagerPro.salesExecutiveIds.isNotEmpty) {
                                                    downloadUrl += "&executiveIds=${storeManagerPro.salesExecutiveIds.join(',')}&showAllRoutes=true";
                                                  }
                                                }

                                                html.window.open(downloadUrl, '_blank');
                                              },
                                              child: Container(
                                                height: 40,
                                                width: 40,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  color: whiteFFFF,
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: const Color(0xFF000000)
                                                          .withOpacity(0.2),
                                                      offset: const Offset(0, 4),
                                                      blurRadius: 4,
                                                      spreadRadius: -1,
                                                    ),
                                                  ],
                                                ),
                                                child: Image.asset(
                                                  "assets/icons/excel.png",
                                                  scale: 5,
                                                ),
                                              ),
                                            );
                                          }),
                                          sizedBoxWT10,
                                          ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: blue3F9D,
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 10, vertical: 14),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                            ),
                                            onPressed: () {
                                              filterProvider.clearProductsFilters();
                                              filterProvider.fetchSalesExecutives();

                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      const ProductsReportScreen(),
                                                ),
                                              );
                                            },
                                            child: Text(
                                              "Products",
                                              style: GoogleFonts.poppins(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                if (filterProvider.isLoadingTable)
                                  const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 40),
                                    child: Center(child: CircularProgressIndicator()),
                                  )
                                else ...[
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                    child: _buildDataTable(
                                      filterProvider.routeDataList,
                                      filterProvider.totalRowData,
                                      context,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                ],
                              ],
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
              if (filterProvider.routeDataList.isNotEmpty) ...[
                const SizedBox(height: 10),
                _buildPaginationRow(currentPg, totalPages),
              ],
            ],
          ),
        ),
      );
    });
  }

  Widget _buildPaginationRow(int currentPg, int totalPages) {
    return ReportPaginationWidget(
      currentPage: currentPg,
      totalPages: totalPages,
      rowsPerPage: rowsPerPage,
      onPageChanged: (page) {
        setState(() {
          currentPage = page;
        });
        Provider.of<StoreManagerWebProvider>(context, listen: false)
            .fetchDeliveryOrderAtPage(page, limit: rowsPerPage);
      },
      onRowsPerPageTap: (details) {
        _showRowsPerPageMenu(context, details);
      },
    );
  }

  void _showRowsPerPageMenu(BuildContext context, TapDownDetails details) {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromLTWH(
          details.globalPosition.dx, details.globalPosition.dy - 160, 0, 0),
      Offset.zero & overlay.size,
    );

    showMenu<int>(
      context: context,
      position: position,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Colors.white,
      elevation: 4,
      items: [10, 20, 50, 100].map((int value) {
        final isSelected = rowsPerPage == value;
        return PopupMenuItem<int>(
          value: value,
          height: 38,
          child: Row(
            children: [
              Text(
                "$value rows",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? const Color(0xFF304BA5) : Colors.black87,
                ),
              ),
              if (isSelected) ...[
                const Spacer(),
                const Icon(Icons.check, size: 16, color: Color(0xFF304BA5)),
              ],
            ],
          ),
        );
      }).toList(),
    ).then((int? newValue) {
      if (!mounted) return;
      if (newValue != null && newValue != rowsPerPage) {
        setState(() {
          rowsPerPage = newValue;
          currentPage = 1;
        });
        Provider.of<StoreManagerWebProvider>(context, listen: false)
            .fetchDeliveryOrderAtPage(1, limit: newValue);
      }
    });
  }
}

class RouteSelection2Widget extends StatefulWidget {
  final double width;

  const RouteSelection2Widget({Key? key, required this.width})
      : super(key: key);

  @override
  State<RouteSelection2Widget> createState() => _RouteSelection2WidgetState();
}

class _RouteSelection2WidgetState extends State<RouteSelection2Widget> {
  bool _routesLoaded = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_routesLoaded) {
        final provider =
            Provider.of<StoreManagerWebProvider>(context, listen: false);
        String userRegion = provider.currentStaffDetails?.staffRegion ?? "";
        if (userRegion.isNotEmpty) {
          provider.loadRoutesForRegion(userRegion);
          _routesLoaded = true;
        } else {
          print("No user region found. Routes not loaded.");
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.grey.withOpacity(0.23),
          width: 1,
        ),
      ),
      child: Consumer<StoreManagerWebProvider>(
        builder: (context, provider, child) {
          return Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              if (provider.assignedRoutes.isEmpty) {
                return ['No assigned routes'];
              }
              return provider.assignedRoutes
                  .map((route) =>
                      route.toString().replaceAll('[', '').replaceAll(']', ''))
                  .toSet()
                  .where((String route) => route
                      .toLowerCase()
                      .contains(textEditingValue.text.toLowerCase()))
                  .toList();
            },
            displayStringForOption: (String option) => option,
            fieldViewBuilder: (BuildContext context,
                TextEditingController fieldTextEditingController,
                FocusNode fieldFocusNode,
                VoidCallback onFieldSubmitted) {
              final parentValue =
                  Provider.of<StoreManagerWebProvider>(context, listen: false);
              parentValue.routeController = fieldTextEditingController;
              if (parentValue.selectedForStock.isEmpty &&
                  fieldTextEditingController.text.isNotEmpty) {
                fieldTextEditingController.clear();
              }

              return TextField(
                textAlign: TextAlign.left,
                focusNode: fieldFocusNode,
                controller: fieldTextEditingController,
                onChanged: (v) {
                  if (v.isEmpty) {
                    provider.selectType('');
                    fieldTextEditingController.clear();
                    provider.lastRouteDocument = null;
                    provider.hasMoreRoutes = true;
                    fieldFocusNode.unfocus();
                  } else {
                    provider.selectType(v);
                  }
                },
                onTap: () {
                  if (fieldTextEditingController.text.isEmpty) {
                    fieldFocusNode.requestFocus();
                  }
                },
                decoration: InputDecoration(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide: BorderSide.none,
                  ),
                  hintText: " Routes",
                  hintStyle: TextStyle(
                    color: grey5454,
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: wt500,
                    height: 0,
                  ),
                  suffixIcon: provider.selectedForStock.isEmpty
                      ? GestureDetector(
                          onTap: () => fieldFocusNode.requestFocus(),
                          child: const Icon(Icons.keyboard_arrow_down,
                              color: grey5454),
                        )
                      : GestureDetector(
                          onTap: () {
                            provider.selectType('');
                            fieldTextEditingController.clear();
                            provider.lastRouteDocument = null;
                            provider.hasMoreRoutes = true;
                            fieldFocusNode.unfocus();
                          },
                          child: const Icon(Icons.clear,
                              size: 19, color: grey5454),
                        ),
                ),
                style: TextStyle(fontWeight: wt400, fontSize: 14),
              );
            },
            onSelected: (String selection) {
              provider.selectType(selection);

              DateTime startDate;
              DateTime endDate;

              if (provider.fromDateDelivery != null &&
                  provider.toDateDelivery != null) {
                startDate = provider.fromDateDelivery!;
                endDate = provider.toDateDelivery!;
              } else {
                final today = DateTime.now();
                startDate = DateTime(today.year, today.month, today.day);
                endDate = startDate;
                provider.fromDateDelivery = startDate;
                provider.toDateDelivery = endDate;
              }
              FocusScope.of(context).unfocus();
            },
            optionsViewBuilder: (BuildContext context,
                AutocompleteOnSelected<String> onSelected,
                Iterable<String> options) {
              return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: Colors.white,
                    ),
                    width: widget.width - 20,
                    height: 200,
                    child: ListView.builder(
                      padding: const EdgeInsets.all(10.0),
                      itemCount: options.length,
                      itemBuilder: (BuildContext context, int index) {
                        final String option = options.elementAt(index);
                        return GestureDetector(
                          onTap: () {
                            onSelected(option);
                          },
                          child: Container(
                            color: Colors.white,
                            height: 50,
                            width: widget.width - 30,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  option,
                                  style: TextStyle(
                                      fontWeight: wt500, color: grey5454),
                                ),
                                const SizedBox(height: 10),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class RouteSelectionWidget extends StatefulWidget {
  final double width;

  const RouteSelectionWidget({Key? key, required this.width}) : super(key: key);

  @override
  State<RouteSelectionWidget> createState() => _RouteSelectionWidgetState();
}

class _RouteSelectionWidgetState extends State<RouteSelectionWidget> {
  bool _routesLoaded = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_routesLoaded) {
        final provider =
            Provider.of<StoreManagerWebProvider>(context, listen: false);
        String userRegion = provider.currentStaffDetails?.staffRegion ?? "";
        if (userRegion.isNotEmpty) {
          provider.loadRoutesForRegion(userRegion);
          _routesLoaded = true;
        } else {
          print("No user region found. Routes not loaded.");
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.grey.withOpacity(0.23),
          width: 1,
        ),
      ),
      child: Consumer<StoreManagerWebProvider>(
        builder: (context, provider, child) {
          return Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              if (provider.assignedRoutes.isEmpty) {
                return ['No assigned routes'];
              }
              return provider.assignedRoutes
                  .map((route) =>
                      route.toString().replaceAll('[', '').replaceAll(']', ''))
                  .toSet()
                  .where((String route) => route
                      .toLowerCase()
                      .contains(textEditingValue.text.toLowerCase()))
                  .toList();
            },
            displayStringForOption: (String option) => option,
            fieldViewBuilder: (BuildContext context,
                TextEditingController fieldTextEditingController,
                FocusNode fieldFocusNode,
                VoidCallback onFieldSubmitted) {
              final parentValue =
                  Provider.of<StoreManagerWebProvider>(context, listen: false);
              parentValue.routeController = fieldTextEditingController;
              if (parentValue.selectedForStock.isEmpty &&
                  fieldTextEditingController.text.isNotEmpty) {
                fieldTextEditingController.clear();
              }

              return TextField(
                textAlign: TextAlign.left,
                focusNode: fieldFocusNode,
                controller: fieldTextEditingController,
                onChanged: (v) {
                  if (v.isEmpty) {
                    provider.selectType('');
                    fieldTextEditingController.clear();
                    provider.lastRouteDocument = null;
                    provider.hasMoreRoutes = true;
                    fieldFocusNode.unfocus();
                  } else {
                    provider.selectType(v);
                  }
                },
                onTap: () {
                  if (fieldTextEditingController.text.isEmpty) {
                    fieldFocusNode.requestFocus();
                  }
                },
                decoration: InputDecoration(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide: BorderSide.none,
                  ),
                  hintText: " Routes",
                  hintStyle: TextStyle(
                    color: grey5454,
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: wt500,
                    height: 0,
                  ),
                  suffixIcon: provider.selectedForStock.isEmpty
                      ? GestureDetector(
                          onTap: () => fieldFocusNode.requestFocus(),
                          child: const Icon(Icons.keyboard_arrow_down,
                              color: grey5454),
                        )
                      : GestureDetector(
                          onTap: () {
                            provider.selectType('');
                            fieldTextEditingController.clear();
                            provider.lastRouteDocument = null;
                            provider.hasMoreRoutes = true;
                            fieldFocusNode.unfocus();
                          },
                          child: const Icon(Icons.clear,
                              size: 19, color: grey5454),
                        ),
                ),
                style: TextStyle(fontWeight: wt400, fontSize: 14),
              );
            },
            onSelected: (String selection) {
              provider.selectType(selection);

              DateTime startDate;
              DateTime endDate;

              if (provider.fromDateProducts != null &&
                  provider.toDateProducts != null) {
                startDate = provider.fromDateProducts!;
                endDate = provider.toDateProducts!;
              } else {
                final today = DateTime.now();
                startDate = DateTime(today.year, today.month, today.day);
                endDate = startDate;
                provider.fromDateProducts = startDate;
                provider.toDateProducts = endDate;
              }

              provider.lastRouteDocument = null;
              provider.hasMoreRoutes = true;

              FocusScope.of(context).unfocus();
            },
            optionsViewBuilder: (BuildContext context,
                AutocompleteOnSelected<String> onSelected,
                Iterable<String> options) {
              return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: Colors.white,
                    ),
                    width: widget.width - 20,
                    height: 200,
                    child: ListView.builder(
                      padding: const EdgeInsets.all(10.0),
                      itemCount: options.length,
                      itemBuilder: (BuildContext context, int index) {
                        final String option = options.elementAt(index);
                        return GestureDetector(
                          onTap: () {
                            onSelected(option);
                          },
                          child: Container(
                            color: Colors.white,
                            height: 50,
                            width: widget.width - 30,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  option,
                                  style: TextStyle(
                                      fontWeight: wt500, color: grey5454),
                                ),
                                const SizedBox(height: 10),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

Widget _buildDateRangeFieldCurrentReport(String label, BuildContext context) {
  return GestureDetector(
    onTap: () async {
      final dateProvider =
          Provider.of<StoreManagerWebProvider>(context, listen: false);
      PickerDateRange? pickedRange;

      await showDialog(
        barrierDismissible: false,
        context: context,
        builder: (dialogContext) {
          bool isManual = false;

          final startController = TextEditingController(
            text: dateProvider.fromDateDelivery != null
                ? "${dateProvider.fromDateDelivery!.day.toString().padLeft(2, '0')}/${dateProvider.fromDateDelivery!.month.toString().padLeft(2, '0')}/${dateProvider.fromDateDelivery!.year}"
                : "",
          );
          final endController = TextEditingController(
            text: dateProvider.toDateDelivery != null
                ? "${dateProvider.toDateDelivery!.day.toString().padLeft(2, '0')}/${dateProvider.toDateDelivery!.month.toString().padLeft(2, '0')}/${dateProvider.toDateDelivery!.year}"
                : "",
          );

          String? startError;
          String? endError;

          return StatefulBuilder(
            builder: (context, setDialogState) {
              void autoFormat(TextEditingController controller, String value) {
                String digits = value.replaceAll('/', '');
                if (digits.length > 8) digits = digits.substring(0, 8);

                String formatted = '';
                for (int i = 0; i < digits.length; i++) {
                  if (i == 2 || i == 4) formatted += '/';
                  formatted += digits[i];
                }

                if (formatted != controller.text) {
                  controller.value = TextEditingValue(
                    text: formatted,
                    selection:
                        TextSelection.collapsed(offset: formatted.length),
                  );
                }
              }

              DateTime? parseDate(String text) {
                try {
                  final parts = text.trim().split('/');
                  if (parts.length != 3) return null;
                  final day = int.parse(parts[0]);
                  final month = int.parse(parts[1]);
                  final year = int.parse(parts[2]);
                  if (month < 1 || month > 12) return null;
                  if (day < 1 || day > 31) return null;
                  if (year < 2000 || year > 2100) return null;
                  return DateTime(year, month, day);
                } catch (_) {
                  return null;
                }
              }

              return AlertDialog(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isManual ? "Enter Dates" : "Select Date Range",
                      style: const TextStyle(fontSize: 16),
                    ),
                    IconButton(
                      icon: Icon(
                        isManual ? Icons.calendar_month : Icons.edit,
                        color: Colors.blue,
                      ),
                      onPressed: () {
                        setDialogState(() {
                          isManual = !isManual;
                          startError = null;
                          endError = null;
                        });
                      },
                    ),
                  ],
                ),
                content: SizedBox(
                  height: 300,
                  width: 320,
                  child: isManual
                      ? Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(height: 20),
                            TextField(
                              controller: startController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: "From Date (DD/MM/YYYY)",
                                hintText: "01/01/2025",
                                errorText: startError,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onChanged: (value) {
                                autoFormat(startController, value);
                                setDialogState(() => startError = null);
                              },
                            ),
                            const SizedBox(height: 20),
                            TextField(
                              controller: endController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: "To Date (DD/MM/YYYY)",
                                hintText: "30/01/2025",
                                errorText: endError,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onChanged: (value) {
                                autoFormat(endController, value);
                                setDialogState(() => endError = null);
                              },
                            ),
                          ],
                        )
                      : SfDateRangePicker(
                          selectionMode: DateRangePickerSelectionMode.range,
                          initialSelectedRange:
                              dateProvider.fromDateDelivery != null &&
                                      dateProvider.toDateDelivery != null
                                  ? PickerDateRange(
                                      dateProvider.fromDateDelivery!,
                                      dateProvider.toDateDelivery!)
                                  : null,
                          minDate: DateTime(2020),
                          maxDate: DateTime.now(),
                          onSelectionChanged:
                              (DateRangePickerSelectionChangedArgs args) {
                            setDialogState(() {
                              pickedRange = args.value;
                            });
                          },
                        ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: const Text("Cancel"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (isManual) {
                        final start = parseDate(startController.text);
                        final end = parseDate(endController.text);

                        bool hasError = false;

                        if (start == null) {
                          setDialogState(
                              () => startError = "Invalid date (DD/MM/YYYY)");
                          hasError = true;
                        }
                        if (end == null) {
                          setDialogState(
                              () => endError = "Invalid date (DD/MM/YYYY)");
                          hasError = true;
                        }
                        if (!hasError && end!.isBefore(start!)) {
                          setDialogState(() =>
                              endError = "End date must be after start date");
                          hasError = true;
                        }
                        if (!hasError && start!.isAfter(DateTime.now())) {
                          setDialogState(() =>
                              startError = "Start date cannot be future date");
                          hasError = true;
                        }

                        if (hasError) return;

                        Navigator.pop(dialogContext);

                        dateProvider.fromDateDelivery = start;
                        dateProvider.toDateDelivery = end;
                        dateProvider.notifyListeners();
                      } else {
                        if (pickedRange != null &&
                            pickedRange!.startDate != null) {
                          final selectedStart = pickedRange!.startDate!;
                          final selectedEnd =
                              pickedRange!.endDate ?? selectedStart;

                          Navigator.pop(dialogContext);

                          dateProvider.fromDateDelivery = selectedStart;
                          dateProvider.toDateDelivery = selectedEnd;
                          dateProvider.notifyListeners();
                        }
                      }
                    },
                    child: const Text("OK"),
                  ),
                ],
              );
            },
          );
        },
      );
    },
    child: Consumer<StoreManagerWebProvider>(
      builder: (context, dateProvider, child) {
        final dateFormatter = DateFormat('dd/MM/yy');
        String displayText = label;
        if (dateProvider.fromDateDelivery != null) {
          String start = dateFormatter.format(dateProvider.fromDateDelivery!);
          String end = dateProvider.toDateDelivery != null
              ? dateFormatter.format(dateProvider.toDateDelivery!)
              : start;

          displayText = '$start - $end';
        }

        return Container(
          height: 50,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                    40, 12, 10, 12), // Padding ശരിയാക്കി
                child: Text(
                  displayText,
                  style: TextStyle(
                    color: dateProvider.fromDateDelivery != null
                        ? Colors.black
                        : Colors.grey.shade600,
                    fontSize: 13,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Positioned(
                left: 12,
                top: 12,
                child: Icon(Icons.calendar_month_outlined,
                    size: 20, color: Colors.black),
              ),
              if (dateProvider.fromDateDelivery != null)
                Positioned(
                  right: 12,
                  top: 12,
                  child: GestureDetector(
                    onTap: () {
                      dateProvider.fromDateDelivery = DateTime.now();
                      dateProvider.toDateDelivery = DateTime.now();
                      dateProvider.lastRouteDocument = null;
                      dateProvider.hasMoreRoutes = true;

                      dateProvider.routeDataList.clear();
                      dateProvider.totalRowData = null;
                      dateProvider.notifyListeners();
                    },
                    child:
                        const Icon(Icons.clear, size: 20, color: Colors.grey),
                  ),
                ),
            ],
          ),
        );
      },
    ),
  );
}

Widget _buildDateRangeFieldProductsReport(String label, BuildContext context) {
  return GestureDetector(
    onTap: () async {
      final dateProvider =
          Provider.of<StoreManagerWebProvider>(context, listen: false);

      PickerDateRange? pickedRange;

      await showDialog(
        barrierDismissible: false,
        context: context,
        builder: (dialogContext) {
          bool isManual = false;

          final startController = TextEditingController(
            text: dateProvider.fromDateProducts != null
                ? "${dateProvider.fromDateProducts!.day.toString().padLeft(2, '0')}/${dateProvider.fromDateProducts!.month.toString().padLeft(2, '0')}/${dateProvider.fromDateProducts!.year}"
                : "",
          );
          final endController = TextEditingController(
            text: dateProvider.toDateProducts != null
                ? "${dateProvider.toDateProducts!.day.toString().padLeft(2, '0')}/${dateProvider.toDateProducts!.month.toString().padLeft(2, '0')}/${dateProvider.toDateProducts!.year}"
                : "",
          );

          String? startError;
          String? endError;

          return StatefulBuilder(
            builder: (context, setDialogState) {
              void autoFormat(TextEditingController controller, String value) {
                String digits = value.replaceAll('/', '');
                if (digits.length > 8) digits = digits.substring(0, 8);

                String formatted = '';
                for (int i = 0; i < digits.length; i++) {
                  if (i == 2 || i == 4) formatted += '/';
                  formatted += digits[i];
                }

                if (formatted != controller.text) {
                  controller.value = TextEditingValue(
                    text: formatted,
                    selection:
                        TextSelection.collapsed(offset: formatted.length),
                  );
                }
              }

              DateTime? parseDate(String text) {
                try {
                  final parts = text.trim().split('/');
                  if (parts.length != 3) return null;
                  final day = int.parse(parts[0]);
                  final month = int.parse(parts[1]);
                  final year = int.parse(parts[2]);
                  if (month < 1 || month > 12) return null;
                  if (day < 1 || day > 31) return null;
                  if (year < 2000 || year > 2100) return null;
                  return DateTime(year, month, day);
                } catch (_) {
                  return null;
                }
              }

              return AlertDialog(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isManual ? "Enter Dates" : "Select Date Range",
                      style: const TextStyle(fontSize: 16),
                    ),
                    IconButton(
                      icon: Icon(
                        isManual ? Icons.calendar_month : Icons.edit,
                        color: Colors.blue,
                      ),
                      onPressed: () {
                        setDialogState(() {
                          isManual = !isManual;
                          startError = null;
                          endError = null;
                        });
                      },
                    ),
                  ],
                ),
                content: SizedBox(
                  height: 300,
                  width: 320,
                  child: isManual
                      ? Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(height: 20),
                            TextField(
                              controller: startController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: "From Date (DD/MM/YYYY)",
                                hintText: "01/01/2025",
                                errorText: startError,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onChanged: (value) {
                                autoFormat(startController, value);
                                setDialogState(() => startError = null);
                              },
                            ),
                            const SizedBox(height: 20),
                            TextField(
                              controller: endController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: "To Date (DD/MM/YYYY)",
                                hintText: "30/01/2025",
                                errorText: endError,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onChanged: (value) {
                                autoFormat(endController, value);
                                setDialogState(() => endError = null);
                              },
                            ),
                          ],
                        )
                      : SfDateRangePicker(
                          selectionMode: DateRangePickerSelectionMode.range,
                          initialSelectedRange:
                              dateProvider.fromDateProducts != null &&
                                      dateProvider.toDateProducts != null
                                  ? PickerDateRange(
                                      dateProvider.fromDateProducts!,
                                      dateProvider.toDateProducts!)
                                  : null,
                          minDate: DateTime(2020),
                          maxDate: DateTime.now(),
                          onSelectionChanged:
                              (DateRangePickerSelectionChangedArgs args) {
                            setDialogState(() {
                              pickedRange = args.value;
                            });
                          },
                        ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: const Text("Cancel"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (isManual) {
                        final start = parseDate(startController.text);
                        final end = parseDate(endController.text);

                        bool hasError = false;

                        if (start == null) {
                          setDialogState(
                              () => startError = "Invalid date (DD/MM/YYYY)");
                          hasError = true;
                        }
                        if (end == null) {
                          setDialogState(
                              () => endError = "Invalid date (DD/MM/YYYY)");
                          hasError = true;
                        }
                        if (!hasError && end!.isBefore(start!)) {
                          setDialogState(() =>
                              endError = "End date must be after start date");
                          hasError = true;
                        }
                        if (!hasError && start!.isAfter(DateTime.now())) {
                          setDialogState(() =>
                              startError = "Start date cannot be future date");
                          hasError = true;
                        }

                        if (hasError) return;

                        Navigator.pop(dialogContext);

                        dateProvider.fromDateProducts = start;
                        dateProvider.toDateProducts = end;
                        dateProvider.notifyListeners();
                      } else {
                        if (pickedRange != null &&
                            pickedRange!.startDate != null) {
                          final selectedStart = pickedRange!.startDate!;
                          final selectedEnd =
                              pickedRange!.endDate ?? selectedStart;

                          Navigator.pop(dialogContext);

                          dateProvider.fromDateProducts = selectedStart;
                          dateProvider.toDateProducts = selectedEnd;
                          dateProvider.notifyListeners();
                        }
                      }
                    },
                    child: const Text("OK"),
                  ),
                ],
              );
            },
          );
        },
      );
    },
    child: Consumer<StoreManagerWebProvider>(
      builder: (context, dateProvider, child) {
        final dateFormatter = DateFormat('dd/MM/yy');

        String displayText = label;
        if (dateProvider.fromDateProducts != null) {
          String start = dateFormatter.format(dateProvider.fromDateProducts!);
          String end = dateProvider.toDateProducts != null
              ? dateFormatter.format(dateProvider.toDateProducts!)
              : start;
          displayText = '$start - $end';
        }

        return Container(
          height: 50,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(40, 12, 10, 12),
                child: Text(
                  displayText,
                  style: TextStyle(
                    color: dateProvider.fromDateProducts != null
                        ? Colors.black
                        : Colors.grey.shade600,
                    fontSize: 13,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Positioned(
                left: 12,
                top: 12,
                child: Icon(Icons.calendar_month_outlined,
                    size: 20, color: Colors.black),
              ),
              if (dateProvider.fromDateProducts != null)
                Positioned(
                  right: 12,
                  top: 12,
                  child: GestureDetector(
                    onTap: () {
                      dateProvider.fromDateProducts = DateTime.now();
                      dateProvider.toDateProducts = DateTime.now();
                      dateProvider.lastRouteDocument = null;
                      dateProvider.hasMoreRoutes = true;
                      dateProvider.notifyListeners();
                    },
                    child:
                        const Icon(Icons.clear, size: 20, color: Colors.grey),
                  ),
                ),
            ],
          ),
        );
      },
    ),
  );
}

class ProductsReportScreen extends StatefulWidget {
  const ProductsReportScreen({super.key});

  @override
  State<ProductsReportScreen> createState() => _ProductsReportScreenState();
}

class _ProductsReportScreenState extends State<ProductsReportScreen> {
  int currentPage = 1;
  int rowsPerPage = 10;

  Widget _buildDataTable(
    List<Map<String, dynamic>> productDataList,
    Map<String, dynamic>? totalRow,
    BuildContext context,
  ) {
    final double tableWidth = MediaQuery.of(context).size.width - 32;
    final provider = Provider.of<StoreManagerWebProvider>(context);
    List<String> productNames = provider.productNames ?? [];

    final selectedFilters = provider.selectedProductFilters;
    final List<String> displayProducts = selectedFilters.isEmpty
        ? productNames
        : productNames.where((p) => selectedFilters.contains(p)).toList();

    final List<Map<String, dynamic>> filteredProductData = productDataList;

    final String activeRoute = (provider.selectedRouteForCurrentReport != null &&
            provider.selectedRouteForCurrentReport!.isNotEmpty &&
            provider.selectedRouteForCurrentReport != 'No assigned routes')
        ? provider.selectedRouteForCurrentReport!
        : (provider.selectedForStock.isNotEmpty &&
                provider.selectedForStock != 'No assigned routes'
            ? provider.selectedForStock
            : '');
    final bool isRouteFilterActive = activeRoute.isNotEmpty;
    final bool isExecutiveFilterActive =
        provider.selectedSalesExecutiveIds.isNotEmpty;

    String primaryColumnHeader = 'Route';
    if (isRouteFilterActive && isExecutiveFilterActive) {
      primaryColumnHeader = 'Route/Executive';
    } else if (isExecutiveFilterActive) {
      primaryColumnHeader = 'Executive';
    } else if (!isRouteFilterActive && !isExecutiveFilterActive) {
      primaryColumnHeader = 'Route/Executive';
    }

    List<String> columns = [
      'SL',
      primaryColumnHeader,
    ];

    columns.addAll(displayProducts
        .expand((product) => product == 'Service Cooler'
            ? [product, 'Return']
            : [product, 'Return', 'Sales', 'Facility', 'Amount'])
        .toList());

    List<List<String>> rows = filteredProductData.map((routeData) {
      String routeName = routeData['routeName']?.toString() ?? '';
      List<String> row = [
        routeName,
      ];

      row.addAll(displayProducts
          .expand((product) => product == 'Service Cooler'
              ? [
                  routeData['issued_$product']?.toString() ?? '0',
                  routeData['return_$product']?.toString() ?? '0',
                ]
              : [
                  routeData['issued_$product']?.toString() ?? '0',
                  routeData['return_$product']?.toString() ?? '0',
                  routeData['sales_$product']?.toString() ?? '0',
                  routeData['facility_$product']?.toString() ?? '0',
                  (routeData['amount_$product'] as num?)?.toStringAsFixed(2) ??
                      '0.00',
                ])
          .toList());

      return row;
    }).toList();

    if (filteredProductData.isNotEmpty) {
      final Map<String, dynamic> calculatedTotalRow = {'routeName': 'Total'};

      for (String product in displayProducts) {
        if (totalRow != null) {
          calculatedTotalRow['issued_$product'] =
              totalRow['issued_$product'] ?? 0;
          calculatedTotalRow['return_$product'] =
              totalRow['return_$product'] ?? 0;
          calculatedTotalRow['sales_$product'] =
              totalRow['sales_$product'] ?? 0;
          calculatedTotalRow['facility_$product'] =
              totalRow['facility_$product'] ?? 0;
          calculatedTotalRow['amount_$product'] =
              totalRow['amount_$product'] ?? 0.0;
        } else {
          int issuedTotal = 0;
          int returnTotal = 0;
          int sales = 0;
          int facility = 0;
          num amount = 0.0;

          for (var routeData in filteredProductData) {
            issuedTotal += routeData['issued_$product'] as int? ?? 0;
            returnTotal += routeData['return_$product'] as int? ?? 0;
            sales += routeData['sales_$product'] as int? ?? 0;
            facility += routeData['facility_$product'] as int? ?? 0;
            amount += routeData['amount_$product'] as num? ?? 0;
          }

          calculatedTotalRow['issued_$product'] = issuedTotal;
          calculatedTotalRow['return_$product'] = returnTotal;
          calculatedTotalRow['sales_$product'] = sales;
          calculatedTotalRow['facility_$product'] = facility;
          calculatedTotalRow['amount_$product'] = amount;
        }
      }

      List<String> totalRowList = [
        'Total',
      ];

      totalRowList.addAll(
        displayProducts.expand<String>((product) => product == 'Service Cooler'
            ? [
                (calculatedTotalRow['issued_$product'] ?? 0).toString(),
                (calculatedTotalRow['return_$product'] ?? 0).toString(),
              ]
            : [
                (calculatedTotalRow['issued_$product'] ?? 0).toString(),
                (calculatedTotalRow['return_$product'] ?? 0).toString(),
                (calculatedTotalRow['sales_$product'] ?? 0).toString(),
                (calculatedTotalRow['facility_$product'] ?? 0).toString(),
                ((calculatedTotalRow['amount_$product'] ?? 0.0) as num)
                    .toStringAsFixed(2),
              ]),
      );

      rows.add(totalRowList);
    }

    if (rows.isEmpty) {
      return Center(
        child: Text(
          'No data available for the selected filters.',
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: tableWidth),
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
                headingRowColor:
                    MaterialStateProperty.all(const Color(0xFFE3F2FD)),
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
              columns: columns
                  .map((column) => DataColumn(
                        label: Text(
                          column,
                          style: const TextStyle(
                            color: Color(0xFF111111),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ))
                  .toList(),
              rows: List.generate(
                rows.length,
                (index) => DataRow(
                  color: MaterialStateProperty.all(
                    rows[index][0] == 'Total'
                        ? Colors.grey.shade200
                        : (index.isEven
                            ? Colors.white
                            : const Color(0xFFF5F5F5)),
                  ),
                  cells: [
                    DataCell(Text(
                      rows[index][0] == 'Total'
                          ? ''
                          : '${(provider.currentProductsReportPage - 1) * rowsPerPage + index + 1}',
                      style: TextStyle(
                        color: const Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: rows[index][0] == 'Total'
                            ? FontWeight.w700
                            : FontWeight.w600,
                      ),
                    )),
                    ...rows[index].map((cell) => DataCell(Text(
                          cell,
                          style: TextStyle(
                            color: const Color(0xFF545454),
                            fontSize: 14,
                            fontWeight: rows[index][0] == 'Total'
                                ? FontWeight.w700
                                : FontWeight.w600,
                          ),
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
    return Consumer<StoreManagerWebProvider>(
        builder: (context11, value11, child) {
      final totalPages = value11.totalProductsReportRoutesCount > 0
          ? ((value11.totalProductsReportRoutesCount / rowsPerPage).ceil() < 1
              ? 1
              : (value11.totalProductsReportRoutesCount / rowsPerPage).ceil())
          : 1;
      final currentPg =
          value11.currentProductsReportPage.clamp(1, totalPages);

      return Scaffold(
        appBar: Appbar_Widget(
          title: 'Products',
          onBackPressed: () async {
            back(context);
            value11.clearSelectedDateTable("route");
            value11.selectType('');
          },
        ),
        backgroundColor: const Color(0xFFF4F4F4),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12),
                            topRight: Radius.circular(12),
                          ),
                        ),
                        child: Consumer<StoreManagerWebProvider>(
                          builder: (context, provider, child) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 10),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 200,
                                            child: _buildDateRangeFieldProductsReport(
                                                'Select Date Range', context),
                                          ),
                                          const SizedBox(width: 10),
                                          const SizedBox(
                                            width: 300,
                                            child: RouteSelectionWidget(width: 800),
                                          ),
                                          const SizedBox(width: 10),
                                          _buildProductMultiSelectDropdown(context),
                                          const SizedBox(width: 10),
                                          _buildSalesExecutiveDropdown(
                                              context, 'products'),
                                          const Spacer(),
                                          InkWell(
                                            onTap: () {
                                              setState(() {
                                                currentPage = 1;
                                              });
                                              provider.lastRouteDocument = null;
                                              provider.hasMoreRoutes = true;
                                              provider.productDataList.clear();
                                              provider.productTotalRow = null;

                                              provider.getProductsReport(
                                                provider.fromDateProducts ?? DateTime.now(),
                                                provider.toDateProducts ?? DateTime.now(),
                                                page: 1,
                                                limit: rowsPerPage,
                                              );
                                            },
                                            child: Container(
                                              height: 40,
                                              padding: const EdgeInsets.symmetric(horizontal: 24),
                                              decoration: BoxDecoration(
                                                color: blue3F9D,
                                                borderRadius: BorderRadius.circular(35),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black.withOpacity(0.05),
                                                    blurRadius: 4,
                                                    offset: const Offset(0, 2),
                                                  ),
                                                ],
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(Icons.search, color: whiteFFFF, size: 20),
                                                  sizedBoxWT8,
                                                  Text(
                                                    "Search",
                                                    style: TextStyle(
                                                      color: whiteFFFF,
                                                      fontWeight: wt600,
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          InkWell(
                                            onTap: () {
                                              setState(() {
                                                currentPage = 1;
                                              });
                                              provider.clearProductsFilters();
                                            },
                                            child: Container(
                                              width: 40,
                                              height: 40,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: blue3F9D,
                                              ),
                                              child: Icon(
                                                Icons.replay,
                                                size: 25,
                                                color: whiteFFFF,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Consumer<StoreManagerWebProvider>(
                                              builder: (context, storeManagerPro, _) {
                                            return InkWell(
                                              onTap: () async {
                                                final bool isRouteFilterActive =
                                                    storeManagerPro.selectedForStock.isNotEmpty ||
                                                        (storeManagerPro.selectedRouteForCurrentReport != null &&
                                                            storeManagerPro.selectedRouteForCurrentReport!.isNotEmpty &&
                                                            storeManagerPro.selectedRouteForCurrentReport != 'No assigned routes');
                                                final bool isExecutiveFilterActive =
                                                    storeManagerPro.selectedSalesExecutiveIds.isNotEmpty;

                                                if (!isRouteFilterActive &&
                                                    !isExecutiveFilterActive &&
                                                    storeManagerPro.salesExecutiveIds.isEmpty) {
                                                  await storeManagerPro.fetchSalesExecutives();
                                                }

                                                await storeManagerPro
                                                    .getProductsReportForExport(
                                                        storeManagerPro
                                                                .fromDateProducts ??
                                                            DateTime.now(),
                                                        storeManagerPro
                                                                .toDateProducts ??
                                                            DateTime.now());
                                                await storeManagerPro
                                                    .generateProductsReportExcel();
                                              },
                                              child: Container(
                                                height: 40,
                                                width: 40,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  color: whiteFFFF,
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: const Color(0xFF000000)
                                                          .withOpacity(0.2),
                                                      offset: const Offset(0, 4),
                                                      blurRadius: 4,
                                                      spreadRadius: -1,
                                                    ),
                                                  ],
                                                ),
                                                child: Image.asset(
                                                  "assets/icons/excel.png",
                                                  scale: 5,
                                                ),
                                              ),
                                            );
                                          }),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                if (provider.isLoadingTable)
                                  const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 40),
                                    child: Center(child: CircularProgressIndicator()),
                                  )
                                else ...[
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                    child: _buildDataTable(
                                      provider.productDataList ?? [],
                                      provider.productTotalRow,
                                      context,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                ],
                              ],
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
              if (value11.productDataList.isNotEmpty) ...[
                const SizedBox(height: 10),
                _buildPaginationRow(currentPg, totalPages),
              ],
            ],
          ),
        ),
      );
    });
  }

  Widget _buildPaginationRow(int currentPg, int totalPages) {
    return ReportPaginationWidget(
      currentPage: currentPg,
      totalPages: totalPages,
      rowsPerPage: rowsPerPage,
      onPageChanged: (page) {
        setState(() {
          currentPage = page;
        });
        Provider.of<StoreManagerWebProvider>(context, listen: false)
            .fetchProductsReportAtPage(page, limit: rowsPerPage);
      },
      onRowsPerPageTap: (details) {
        _showRowsPerPageMenu(context, details);
      },
    );
  }

  void _showRowsPerPageMenu(BuildContext context, TapDownDetails details) {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromLTWH(
          details.globalPosition.dx, details.globalPosition.dy - 160, 0, 0),
      Offset.zero & overlay.size,
    );

    showMenu<int>(
      context: context,
      position: position,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Colors.white,
      elevation: 4,
      items: [10, 20, 50, 100].map((int value) {
        final isSelected = rowsPerPage == value;
        return PopupMenuItem<int>(
          value: value,
          height: 38,
          child: Row(
            children: [
              Text(
                "$value rows",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? const Color(0xFF304BA5) : Colors.black87,
                ),
              ),
              if (isSelected) ...[
                const Spacer(),
                const Icon(Icons.check, size: 16, color: Color(0xFF304BA5)),
              ],
            ],
          ),
        );
      }).toList(),
    ).then((int? newValue) {
      if (!mounted) return;
      if (newValue != null && newValue != rowsPerPage) {
        setState(() {
          rowsPerPage = newValue;
          currentPage = 1;
        });
        Provider.of<StoreManagerWebProvider>(context, listen: false)
            .fetchProductsReportAtPage(1, limit: newValue);
      }
    });
  }
}

Widget _buildProductMultiSelectDropdown(BuildContext context) {
  return Consumer<StoreManagerWebProvider>(
    builder: (context, provider, _) {
      final productNames = provider.productNames ?? [];
      final selected = provider.selectedProductFilters;

      return InkWell(
        onTap: () => _showProductFilterDialog(context, provider, productNames),
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Text(
                selected.isEmpty
                    ? 'Select Products'
                    : '${selected.length} selected',
                style: TextStyle(
                  fontSize: 15,
                  color: selected.isEmpty ? Colors.grey.shade600 : cl000000,
                  fontWeight:
                      selected.isEmpty ? FontWeight.w400 : FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.arrow_drop_down,
                color: Colors.grey.shade600,
                size: 23,
              ),
            ],
          ),
        ),
      );
    },
  );
}

void _showProductFilterDialog(
  BuildContext context,
  StoreManagerWebProvider provider,
  List<String> productNames,
) {
  List<String> tempSelected = List.from(provider.selectedProductFilters);

  showDialog(
    context: context,
    builder: (ctx) {
      return StatefulBuilder(
        builder: (ctx, setStateDialog) {
          return AlertDialog(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Select Products',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                TextButton(
                  onPressed: () {
                    setStateDialog(() {
                      tempSelected.clear();
                      provider.clearProductFilters();
                      finish(context);
                    });
                  },
                  child: const Text(
                    'Clear All',
                    style: TextStyle(
                      color: Colors.redAccent,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
            content: SizedBox(
              width: 300,
              child: productNames.isEmpty
                  ? const Center(
                      child: Text(
                        'No products available.\nPlease select a date range first.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: productNames.length,
                      itemBuilder: (_, index) {
                        final product = productNames[index];
                        final isSelected = tempSelected.contains(product);
                        return InkWell(
                          onTap: () {
                            setStateDialog(() {
                              if (isSelected) {
                                tempSelected.remove(product);
                              } else {
                                tempSelected.add(product);
                              }
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 4, horizontal: 2),
                            child: Row(
                              children: [
                                Checkbox(
                                  value: isSelected,
                                  activeColor: const Color(0xFF1565C0),
                                  onChanged: (val) {
                                    setStateDialog(() {
                                      if (val == true) {
                                        tempSelected.add(product);
                                      } else {
                                        tempSelected.remove(product);
                                      }
                                    });
                                  },
                                ),
                                Expanded(
                                  child: Text(
                                    product,
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  provider.updateSelectedProductFilters(tempSelected);
                  Navigator.pop(ctx);
                },
                child: const Text(
                  'Apply',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          );
        },
      );
    },
  );
}

Widget _buildSalesExecutiveDropdown(BuildContext context, String from) {
  return Consumer<StoreManagerWebProvider>(
    builder: (context, provider, _) {
      final names = provider.salesExecutiveNames;
      final ids = provider.salesExecutiveIds;
      final selected = provider.selectedSalesExecutiveIds;

      return InkWell(
        onTap: () => _showSalesExecutiveFilterDialog(
            context, provider, names, ids, from),
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                selected.isEmpty
                    ? 'Select Executive'
                    : '${selected.length} selected',
                style: TextStyle(
                  fontSize: 15,
                  color: selected.isEmpty
                      ? Colors.grey.shade600
                      : const Color(0xFF111111),
                  fontWeight:
                      selected.isEmpty ? FontWeight.w400 : FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.arrow_drop_down,
                  color: Colors.grey.shade600, size: 23),
            ],
          ),
        ),
      );
    },
  );
}

void _showSalesExecutiveFilterDialog(
  BuildContext context,
  StoreManagerWebProvider provider,
  List<String> names,
  List<String> ids,
  String from,
) {
  List<String> tempSelected = List.from(provider.selectedSalesExecutiveIds);
  showDialog(
    context: context,
    builder: (ctx) {
      return StatefulBuilder(
        builder: (ctx, setStateDialog) {
          return AlertDialog(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Select Executive',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Row(
                  children: [
                    TextButton(
                      onPressed: () {
                        setStateDialog(() {
                          tempSelected = List.from(ids);
                        });
                      },
                      child: const Text(
                        'Select All',
                        style:
                            TextStyle(color: Color(0xFF1565C0), fontSize: 13),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        setStateDialog(() {
                          tempSelected.clear();
                        });
                      },
                      child: const Text(
                        'Clear All',
                        style: TextStyle(color: Colors.redAccent, fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            content: SizedBox(
              width: 300,
              child: (names.isEmpty || ids.isEmpty)
                  ? const Center(
                      child: Text(
                        'No executives available.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: names.length < ids.length ? names.length : ids.length,
                      itemBuilder: (_, index) {
                        final id = ids[index];
                        final name = names[index];
                        final isSelected = tempSelected.contains(id);
                        return InkWell(
                          onTap: () {
                            setStateDialog(() {
                              if (isSelected) {
                                tempSelected.remove(id);
                              } else {
                                tempSelected.add(id);
                              }
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 4, horizontal: 2),
                            child: Row(
                              children: [
                                Checkbox(
                                  value: isSelected,
                                  activeColor: const Color(0xFF1565C0),
                                  onChanged: (val) {
                                    setStateDialog(() {
                                      if (val == true) {
                                        tempSelected.add(id);
                                      } else {
                                        tempSelected.remove(id);
                                      }
                                    });
                                  },
                                ),
                                Expanded(
                                  child: Text(
                                    name,
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  provider.selectedSalesExecutiveIds = tempSelected;
                  provider.notifyListeners();
                  Navigator.pop(ctx);
                },
                child:
                    const Text('Apply', style: TextStyle(color: Colors.white)),
              ),
            ],
          );
        },
      );
    },
  );
}
