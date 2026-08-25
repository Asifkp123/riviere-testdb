import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart'
    hide FirestorePaginationWidget;
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import 'allCustomersScreen.dart';

class PerformanceReportScreen extends StatefulWidget {
  const PerformanceReportScreen({super.key});

  @override
  State<PerformanceReportScreen> createState() =>
      _PerformanceReportScreenState();
}

class _PerformanceReportScreenState extends State<PerformanceReportScreen> {
  @override
  void initState() {
    super.initState();
    // On entering screen, only fetch region for the filter
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      if (adminPro.regionListForRepost.length <= 1) {
        adminPro.fetchRegionsFromFirestore();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
        ),
        child: Consumer<AdminProvider>(
          builder: (context, adminPro, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header section
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset: const Offset(0, 4),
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
                                    'assets/web/arrow-right-double.png',
                                    scale: 4,
                                  ),
                                ),
                              ),
                            )
                          : const SizedBox(),
                      const SizedBox(width: 16),
                      Text_Widget(
                        text: "Performance Report",
                        fontSize: 22,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                ),
                sizedBoxHT10,

                // First row of filters
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      // Date Range Picker
                      GestureDetector(
                        onTap: () async {
                          adminPro.selectCustomerReportDateFilter(context);
                        },
                        child: Container(
                          width: 220,
                          padding: const EdgeInsets.symmetric(vertical: 12),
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
                                  adminPro.fromCustomerReportDate != null &&
                                          adminPro.toCustomerReportDate != null
                                      ? (DateFormat('dd/MM/yyyy').format(adminPro
                                                  .fromCustomerReportDate!) ==
                                              DateFormat('dd/MM/yyyy').format(
                                                  adminPro
                                                      .toCustomerReportDate!)
                                          ? DateFormat('dd/MM/yyyy').format(
                                              adminPro.fromCustomerReportDate!)
                                          : '${DateFormat('dd/MM/yyyy').format(adminPro.fromCustomerReportDate!)} - ${DateFormat('dd/MM/yyyy').format(adminPro.toCustomerReportDate!)}')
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
                      ),
                      const SizedBox(width: 16.0),

                      // Region Dropdown
                      Expanded(
                        flex: 1,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: DropdownButtonExample(
                            options: adminPro.regionListForRepost,
                            initialValue: adminPro.selectedPerformanceRegion,
                            onChanged: (region) {
                              adminPro.onPerformanceRegionChanged(region);
                            },
                          ),
                        ),
                      ),
                      const SizedBox(width: 16.0),

                      // Route Dropdown (Dynamically displays based on region)
                      Expanded(
                        flex: 1,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: CustomAutocomplete(
                            key: ValueKey(adminPro.selectedPerformanceRegion),
                            showTitle: false,
                            onChanged: (v) {
                              if (v.isNotEmpty) {
                                adminPro.setSelectedPerformanceRoute(v);
                              } else {
                                adminPro.setSelectedPerformanceRoute('Route');
                              }
                            },
                            title: "",
                            hintText: "Routes",
                            hintTextSize: 14,
                            hintTextColor: black1111,
                            options: adminPro.getRoutesByRegion(
                              context,
                              adminPro.selectedPerformanceRegion,
                            ),
                            onSelected: (String? selection) {
                              if (selection != null) {
                                adminPro.setSelectedPerformanceRoute(selection);
                              }
                            },
                            borderRadius: 30,
                            borderColor: grey9B9B,
                            showShadow: true,
                            titleStyle: const TextStyle(
                              color: black1111,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      sizedBoxWT10,

                      // Excel Download Button
                      InkWell(
                        onTap: () {
                          if (adminPro.allPerformanceReportRows.isEmpty &&
                              adminPro.paginatedPerformanceReportList.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    "Please search or filter data before exporting!"),
                                backgroundColor: Colors.orange,
                              ),
                            );
                            return;
                          }
                          adminPro.exportAllPerformanceReportExcelApi();
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 12),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: blue3F9D),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/icons/excel.png',
                                scale: 4,
                                color: blue3F9D,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                sizedBoxHT10,

                // Second row of filters
                Padding(
                  padding: const EdgeInsets.only(
                      left: 16.0, bottom: 16.0, right: 16.0),
                  child: Row(
                    children: [
                      // Staff Type dropdown
                      Container(
                        width: 180,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: DropdownServiceAgreement(
                          options: const [
                            'Staff Type',
                            'Salesman',
                            'Sales Executive',
                            'Driver',
                            'Customer Care'
                          ],
                          value: adminPro.selectedPerformanceStaffType,
                          onChanged: (String? selection) {
                            if (selection != null) {
                              adminPro.setSelectedPerformanceStaffType(selection);
                            }
                          },
                        ),
                      ),
                      sizedBoxWT10,

                      // Select Staff Autocomplete
                      SizedBox(
                        width: 220,
                        child: CustomAutocompleteCustomerReport(
                          options: adminPro.performanceStaffNamesList,
                          initialValue: adminPro.selectedPerformanceStaffName,
                          onChanged: (val) {
                            adminPro.updateSelectedPerformanceStaffName(val);
                          },
                        ),
                      ),
                      sizedBoxWT10,

                      // Action Buttons: Search & Clear/Reset
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              adminPro.fetchInitialPerformanceReport(
                                regionQuery:
                                    adminPro.selectedPerformanceRegion,
                                routeQuery: adminPro.selectedPerformanceRoute,
                                staffType:
                                    adminPro.selectedPerformanceStaffType,
                                staffName:
                                    adminPro.selectedPerformanceStaffName,
                                fromDate: adminPro.fromCustomerReportDate,
                                toDate: adminPro.toCustomerReportDate,
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 15),
                              decoration: BoxDecoration(
                                color: blue3F9D,
                                borderRadius: BorderRadius.circular(27),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.search,
                                    color: whiteFFFF,
                                  ),
                                  sizedBoxWT5,
                                  const Text_Widget(
                                    text: 'Search',
                                    fontSize: 15,
                                    fontweight: FontWeight.w500,
                                    color: whiteF4F4,
                                  )
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 10.0),
                          InkWell(
                            onTap: () {
                              adminPro.refreshPerformanceReport();
                            },
                            child: Container(
                              height: 50,
                              width: 50,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                border: Border.all(color: grey),
                                shape: BoxShape.circle,
                                color: whiteFFFF,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.3),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.replay,
                                  size: 30,
                                  color: black0000,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Data Table View
                Expanded(
                  child: PerformanceReportTable(adminPro: adminPro),
                ),

                // Pagination Row
                adminPro.paginatedPerformanceReportList.isNotEmpty
                    ? Container(
                        width: width,
                        color: clFFFFFF,
                        child: const Padding(
                          padding: EdgeInsets.only(top: 10.0, bottom: 10.0),
                          child: Center(child: PerformancePaginationWidget()),
                        ),
                      )
                    : const SizedBox(),
              ],
            );
          },
        ),
      ),
    );
  }
}

class PerformanceReportTable extends StatelessWidget {
  final AdminProvider adminPro;
  const PerformanceReportTable({super.key, required this.adminPro});

  @override
  Widget build(BuildContext context) {
    final DateFormat fmt = DateFormat('dd/MM/yyyy');

    if (adminPro.isLoadingPerformanceReport) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
        ),
      );
    }

    if (!adminPro.hasSearchedPerformanceReport) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: Text(
            'Apply filters and click Search to load report data.',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: grey5454,
            ),
          ),
        ),
      );
    }

    if (adminPro.paginatedPerformanceReportList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
      );
    }

    final List<String> columns = [
      'SL',
      'Date',
      'Region',
      'Route',
      'Staff Type',
      'Staff Name',
      'Added by Staff or Reference',
      'Total New Customer Count',
      'Coupon Customer Count',
    ];

    final List<double> colWidths = [
      60, // SL
      130, // Date
      140, // Region
      120, // Route
      160, // Staff Type
      180, // Staff Name
      220, // Added by Staff or Reference
      200, // Total New Customer Count
      190, // Coupon Customer Count
    ];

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
                        style: _headerStyle,
                      ),
                    );
                  }),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: adminPro.paginatedPerformanceReportList.length,
                  itemExtent: 52,
                  itemBuilder: (context, index) {
                    final item =
                        adminPro.paginatedPerformanceReportList[index];
                    final rowColor =
                        index.isEven ? Colors.white : const Color(0xFFF5F5F5);

                    final dateStr = item.date != null
                        ? fmt.format(item.date!)
                        : '-';

                    final List<String> cellValues = [
                      '${(adminPro.performanceReportCurrentPageIndex * adminPro.performanceReportPageSize) + index + 1}',
                      dateStr,
                      item.region,
                      item.route,
                      item.staffType,
                      item.staffName,
                      item.addedByStaffOrReference,
                      NumberFormat('#,###').format(item.totalNewCustomerCount),
                      NumberFormat('#,###').format(item.couponCustomerCount),
                    ];

                    return Container(
                      decoration: BoxDecoration(
                        color: rowColor,
                        border: const Border(
                          bottom: BorderSide(color: Colors.white, width: 1.5),
                        ),
                      ),
                      child: Row(
                        children: List.generate(cellValues.length, (colIndex) {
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
                            child: Text(
                              cellValues[colIndex],
                              style: _cellStyle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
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

  static const TextStyle _headerStyle = TextStyle(
    color: black1111,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle _cellStyle = TextStyle(
    color: Color(0xFF545454),
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
}

class PerformancePaginationWidget extends StatelessWidget {
  const PerformancePaginationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.performanceReportDocCount,
          pageSize: provider.performanceReportPageSize,
          currentPageIndex: provider.performanceReportCurrentPageIndex,
          isLoading: provider.isLoadingPerformanceReport,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchPerformanceReportAtPage(pageIndex);
          },
          onPreviousPage: () {
            provider.fetchPerformanceReportAtPage(
              provider.performanceReportCurrentPageIndex - 1,
            );
          },
          onNextPage: (callType) {
            provider.fetchPerformanceReportAtPage(
              provider.performanceReportCurrentPageIndex + 1,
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
