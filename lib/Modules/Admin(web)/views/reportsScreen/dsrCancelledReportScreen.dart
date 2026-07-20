import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart'
    hide FirestorePaginationWidget;
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../controllers/admin_controllers.dart';
import '../../controllers/reports_provider.dart';
import 'allCustomersScreen.dart';

class DsrCancelledReportScreen extends StatefulWidget {
  const DsrCancelledReportScreen({super.key});

  @override
  State<DsrCancelledReportScreen> createState() =>
      _DsrCancelledReportScreenState();
}

class _DsrCancelledReportScreenState extends State<DsrCancelledReportScreen> {
  @override
  void initState() {
    super.initState();
    // Load all staff names on screen open so the dropdown is ready immediately
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      adminPro.fetchCancelledDsrStaffNames();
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
        child: Consumer2<ReportsProvider, AdminProvider>(
          builder: (context, reportsPro, adminPro, child) {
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
                        text: "DSR Cancelled Report",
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
                      // Search Bar
                      Container(
                        width: 250,
                        decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(30.0)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: TextField(
                          controller: reportsPro.cancelledDsrSearchQuery,
                          decoration: const InputDecoration(
                            fillColor: whiteFFFF,
                            filled: true,
                            hintText: 'Search Name, Code/ID, Phone',
                            prefixIcon: Padding(
                              padding: EdgeInsets.only(left: 10.0),
                              child: Icon(Icons.search),
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: grey),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(30.0)),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: grey),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(30.0)),
                            ),
                            disabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: grey),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(30.0)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(30.0)),
                            ),
                          ),
                        ),
                      ),
                      sizedBoxWT10,

                      // Date Range Picker (Same as other screens, with manual edit icon built-in)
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
                            initialValue:
                                adminPro.selectedRegionForCustomerReport,
                            onChanged: (region) => adminPro
                                .onRegionChangedServiceAgreement(region),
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
                            key: ValueKey(
                                adminPro.selectedRegionForCustomerReport),
                            showTitle: false,
                            onChanged: (v) {
                              if (v.isNotEmpty) {
                                adminPro.setSelectedRouteForCustomerReport(v);
                              } else {
                                adminPro
                                    .setSelectedRouteForCustomerReport('Route');
                              }
                            },
                            title: "",
                            hintText: "Routes",
                            hintTextSize: 14,
                            hintTextColor: black1111,
                            options: adminPro.getRoutesByRegion(context,
                                adminPro.selectedRegionForCustomerReport),
                            onSelected: (String? selection) {
                              if (selection != null) {
                                adminPro.setSelectedRouteForCustomerReport(
                                    selection);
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
                          if (!reportsPro.isUsingAlgoliaForCancelledDsrReport) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    "Please search or filter data before exporting!"),
                                backgroundColor: Colors.orange,
                              ),
                            );
                            return;
                          }
                          reportsPro.exportAllCancelledDsrExcelApi(
                            queryText:
                                reportsPro.cancelledDsrSearchQuery.text.trim(),
                            regionQuery:
                                adminPro.selectedRegionForCustomerReport,
                            routeQuery: adminPro.selectedRouteNoForReport,
                            customerTypeQuery:
                                adminPro.selectedCustomerTypeForReport,
                            serviceDayQuery:
                                reportsPro.selectedServiceDayForCancelledDsr,
                            fromDate: adminPro.fromCustomerReportDate,
                            toDate: adminPro.toCustomerReportDate,
                            staff: adminPro.selectedValueforreport,
                            staffType: adminPro.selectedStaffTypeReport,
                          );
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
                      // Service Days (All days except Friday)
                      Container(
                        width: 200,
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
                            'Service Day',
                            'Saturday',
                            'Sunday',
                            'Monday',
                            'Tuesday',
                            'Wednesday',
                            'Thursday',
                          ],
                          value: reportsPro.selectedServiceDayForCancelledDsr,
                          onChanged: (String? selection) {
                            if (selection != null) {
                              reportsPro.setSelectedServiceDayForCancelledDsr(
                                  selection);
                            }
                          },
                        ),
                      ),
                      sizedBoxWT10,

                      // Staff Type dropdown
                      Consumer<AdminProvider>(
                        builder: (ctx, p, child) {
                          return Container(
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
                              value: p.selectedStaffTypeReport,
                              onChanged: (String? selection) {
                                if (selection != null) {
                                  p.setSelectedStaffTypeReport(selection);
                                  p.setSelectedExecutive("");
                                }
                              },
                            ),
                          );
                        },
                      ),
                      sizedBoxWT10,

                      // Select Staff Autocomplete
                      Consumer<AdminProvider>(
                        builder: (context, adminController, _) {
                          return SizedBox(
                            width: 180,
                            child: CustomAutocompleteCustomerReport(
                              // Uses staff names fetched from STAFF_DETAILS;
                              // list is pre-loaded on init and re-filtered when
                              // Staff Type is changed — no prior search needed.
                              options: adminController.cancelledDsrStaffNames,
                              initialValue:
                                  adminController.selectedValueforreport ?? '',
                              onChanged: (val) {
                                adminController.updateSelectedValue(val);
                              },
                            ),
                          );
                        },
                      ),
                      sizedBoxWT10,

                      // Action Buttons: Search & Clear/Reset
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              reportsPro.fetchInitialCancelledDsrReport(
                                queryText: reportsPro
                                    .cancelledDsrSearchQuery.text
                                    .trim(),
                                regionQuery:
                                    adminPro.selectedRegionForCustomerReport,
                                routeQuery: adminPro.selectedRouteNoForReport,
                                customerTypeQuery:
                                    adminPro.selectedCustomerTypeForReport,
                                serviceDayQuery: reportsPro
                                    .selectedServiceDayForCancelledDsr,
                                fromDate: adminPro.fromCustomerReportDate,
                                toDate: adminPro.toCustomerReportDate,
                                staff: adminPro.selectedValueforreport,
                                staffType: adminPro.selectedStaffTypeReport,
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
                              reportsPro.refreshCancelledDsrReport(adminPro);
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
                  child: DsrCancelledReportTable(reportsPro: reportsPro),
                ),

                // Pagination Row
                reportsPro.filteredCancelledDsrReportList.isNotEmpty
                    ? Container(
                        width: width,
                        color: clFFFFFF,
                        child: const Padding(
                          padding: EdgeInsets.only(top: 10.0, bottom: 10.0),
                          child: Center(child: paginationWidget()),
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

class DsrCancelledReportTable extends StatelessWidget {
  final ReportsProvider reportsPro;
  const DsrCancelledReportTable({super.key, required this.reportsPro});

  @override
  Widget build(BuildContext context) {
    final DateFormat fmt = DateFormat('dd/MM/yyyy hh:mm a');

    if (reportsPro.isLoadingCancelledDsrReport) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
        ),
      );
    }

    if (!reportsPro.isUsingAlgoliaForCancelledDsrReport) {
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

    if (reportsPro.filteredCancelledDsrReportList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
      );
    }

    final List<String> columns = [
      'SL',
      'Cancelled Date',
      'Region',
      'Route',
      'Customer Code',
      'Customer ID',
      'Customer Name',
      'Customer Phone',
      'Location',
      'Building Name',
      'Building Number',
      'Room',
      'Service Day',
      'Cancelled Reason',
      'Cancelled Staff',
      'Follow Up Staff',
      'Follow Up Remark'
    ];

    final List<double> colWidths = [
      60, // SL
      180, // Cancelled Date
      120, // Region
      100, // Route
      120, // Customer Code
      120, // Customer ID
      180, // Customer Name
      120, // Customer Phone
      150, // Location
      150, // Building Name
      130, // Building Number
      80, // Room
      150, // Service Day
      220, // Cancelled Reason
      150, // Cancelled Staff
      150, // Follow Up Staff
      220, // Follow Up Remark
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
                  itemCount: reportsPro.filteredCancelledDsrReportList.length,
                  itemExtent: 52,
                  itemBuilder: (context, index) {
                    final req =
                        reportsPro.filteredCancelledDsrReportList[index];
                    final rowColor =
                        index.isEven ? Colors.white : const Color(0xFFF5F5F5);

                    final List<String> cellValues = [
                      '${(reportsPro.cancelledDsrReportCurrentPageIndex * reportsPro.cancelledDsrReportPageSize) + index + 1}',
                      fmt.format(req.cancelledDate),
                      req.region,
                      req.route,
                      req.customerCode,
                      req.customerId,
                      req.customerName,
                      req.customerPhone,
                      req.location,
                      req.buildingName,
                      req.buildingNumber,
                      req.room,
                      req.serviceDay.join(', '),
                      req.cancelledReason,
                      req.cancelledStaff,
                      req.followUpStaff,
                      req.followUpRemark,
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

class paginationWidget extends StatelessWidget {
  const paginationWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer2<ReportsProvider, AdminProvider>(
      builder: (context, provider, adminPro, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.cancelledDsrReportDocCount,
          pageSize: provider.cancelledDsrReportPageSize,
          currentPageIndex: provider.cancelledDsrReportCurrentPageIndex,
          isLoading: provider.isLoadingCancelledDsrReport,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchCancelledDsrReportAtPage(
              pageIndex,
              queryText: provider.cancelledDsrSearchQuery.text,
              regionQuery: adminPro.selectedRegionForCustomerReport,
              routeQuery: adminPro.selectedRouteNoForReport,
              customerTypeQuery: adminPro.selectedCustomerTypeForReport,
              serviceDayQuery: provider.selectedServiceDayForCancelledDsr,
              fromDate: adminPro.fromCustomerReportDate,
              toDate: adminPro.toCustomerReportDate,
              staff: adminPro.selectedValueforreport,
              staffType: adminPro.selectedStaffTypeReport,
            );
          },
          onPreviousPage: () {
            provider.fetchCancelledDsrReportAtPage(
              provider.cancelledDsrReportCurrentPageIndex - 1,
              queryText: provider.cancelledDsrSearchQuery.text,
              regionQuery: adminPro.selectedRegionForCustomerReport,
              routeQuery: adminPro.selectedRouteNoForReport,
              customerTypeQuery: adminPro.selectedCustomerTypeForReport,
              serviceDayQuery: provider.selectedServiceDayForCancelledDsr,
              fromDate: adminPro.fromCustomerReportDate,
              toDate: adminPro.toCustomerReportDate,
              staff: adminPro.selectedValueforreport,
              staffType: adminPro.selectedStaffTypeReport,
            );
          },
          onNextPage: (callType) {
            provider.fetchCancelledDsrReportAtPage(
              provider.cancelledDsrReportCurrentPageIndex + 1,
              queryText: provider.cancelledDsrSearchQuery.text,
              regionQuery: adminPro.selectedRegionForCustomerReport,
              routeQuery: adminPro.selectedRouteNoForReport,
              customerTypeQuery: adminPro.selectedCustomerTypeForReport,
              serviceDayQuery: provider.selectedServiceDayForCancelledDsr,
              fromDate: adminPro.fromCustomerReportDate,
              toDate: adminPro.toCustomerReportDate,
              staff: adminPro.selectedValueforreport,
              staffType: adminPro.selectedStaffTypeReport,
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
