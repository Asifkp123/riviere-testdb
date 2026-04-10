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

import '../../../Customer Care (Web)/modalClass/modals.dart';

class ServiceReportScreen extends StatelessWidget {
  ServiceReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    final homeProvider = Provider.of<AdminProviderTwo>(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Container(
        decoration: const BoxDecoration(
          // color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
        ),
        child: Consumer<AdminWebProvider>(
          builder: (context, filterProvider, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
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
                          : const SizedBox(),
                      const SizedBox(width: 16),
                      Text_Widget(
                        text: "Service Report",
                        fontSize: 22,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                ),
                sizedBoxHT10,
                // Filter Chips

                Container(
                  color: clFFFFFF,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          children: [
                            Consumer<AdminProvider>(
                                builder: (context, adPro, _) {
                              return Container(
                                width: 250,
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(30.0),
                                  ),
                                  // color: whiteFFFF,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.5),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(
                                          0, 1), // changes position of shadow
                                    ),
                                  ],
                                ),
                                child: TextField(
                                  controller: adPro.serviceRequestSearchQuery,
                                  decoration: const InputDecoration(
                                    fillColor: whiteFFFF,
                                    filled: true,
                                    hintText: 'Search Name,ID,Phone',
                                    prefixIcon: Padding(
                                      padding: EdgeInsets.only(left: 10.0),
                                      child: Icon(Icons.search),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(color: grey),
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(30.0),
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: grey),
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(30.0),
                                      ),
                                    ),
                                    disabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: grey),
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(30.0),
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(30.0)),
                                    ),
                                  ),
                                ),
                              );
                            }),
                            sizedBoxWT10,
                            Consumer<AdminProvider>(
                                builder: (context, adPro, _) {
                              return Expanded(
                                flex: 14,
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: InkWell(
                                        onTap: () {
                                          // homeProvider.selectFromDate(context);
                                          adPro.selectFromDateCustomerReport(
                                              context);
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 12),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(30),
                                            color: Colors.white,
                                            border:
                                                Border.all(color: Colors.grey),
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
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceAround,
                                            children: [
                                              Text(
                                                adPro.fromCustomerReportDate !=
                                                        null
                                                    ? DateFormat('dd-MM-yyyy')
                                                        .format(adPro
                                                            .fromCustomerReportDate!)
                                                    : 'Select Date',
                                                style: const TextStyle(
                                                  fontSize: 15,
                                                ),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              const SizedBox(width: 5),
                                              const Icon(
                                                Icons.calendar_month,
                                                color: grey5454,
                                                size: 24,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16.0),
                                    Expanded(
                                      flex: 1,
                                      child: InkWell(
                                        onTap: () {
                                          // homeProvider.selectToDate(context);
                                          adPro.selectToDateCustomerReport(
                                              context);
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 12),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(30),
                                            color: Colors.white,
                                            border:
                                                Border.all(color: Colors.grey),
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
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceAround,
                                            children: [
                                              Text(
                                                // homeProvider.formattedSelectedToDate,
                                                adPro.toCustomerReportDate !=
                                                        null
                                                    ? DateFormat('dd-MM-yyyy')
                                                        .format(adPro
                                                            .toCustomerReportDate!)
                                                    : 'Select Date',
                                                style: const TextStyle(
                                                  fontSize: 15,
                                                ),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              const SizedBox(width: 5),
                                              const Icon(
                                                Icons.calendar_month,
                                                color: grey5454,
                                                size: 24,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16.0),
                                    Consumer<AdminProvider>(
                                        builder: (context, adminPro, _) {
                                      return Expanded(
                                          flex: 1,
                                          child: Container(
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
                                            child: DropdownButtonExample(
                                              options:
                                                  adminPro.regionListForRepost,
                                              initialValue: adminPro
                                                  .selectedRegionForCustomerReport,
                                              onChanged: (region) => adminPro
                                                  .onRegionChangedServiceAgreement(
                                                      region),
                                            ),
                                          ));
                                    }),
                                    const SizedBox(width: 16.0),
                                    Consumer<AdminProvider>(
                                        builder: (context, adminPro, _) {
                                      return Expanded(
                                          flex: 1,
                                          child: Container(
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
                                              child: CustomAutocomplete(
                                                key: ValueKey(adminPro
                                                    .selectedRegionForCustomerReport),
                                                showTitle: false,
                                                onChanged: (v) {
                                                  if (v != null ||
                                                      v.isNotEmpty) {
                                                    adminPro
                                                        .setSelectedRouteForCustomerReport(
                                                            v);
                                                  } else {
                                                    adminPro
                                                        .setSelectedRouteForCustomerReport(
                                                            'Route');
                                                  }
                                                },
                                                title: "",
                                                hintText: "Routes",
                                                hintTextSize: 14,
                                                hintTextColor: black1111,
                                                options: adminPro.getRoutesByRegion(
                                                    context,
                                                    adminPro
                                                        .selectedRegionForCustomerReport),
                                                onSelected:
                                                    (String? selection) {
                                                  if (selection != null) {
                                                    adminPro
                                                        .setSelectedRouteForCustomerReport(
                                                            selection);
                                                    print(
                                                        'Selected Route: $selection');
                                                  }
                                                },
                                                borderRadius: 30,
                                                borderColor: grey9B9B,
                                                showShadow: true,
                                                titleStyle: const TextStyle(
                                                    color: black1111,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 14),
                                              )));
                                    }),
                                  ],
                                ),
                              );
                            }),

                            const SizedBox(width: 10.0),
                            // Expanded(flex: 2, child: SizedBox()),
                            Row(
                              children: [
                                Consumer<AdminProvider>(
                                    builder: (context, adPro, _) {
                                  return InkWell(
                                    onTap: () {
                                      adPro.fetchInitialServiceRequests(
                                          // queryText: adPro.serviceRequestSearchQuery.text.trim(),
                                          // fromDate: adPro.fromCustomerReportDate,
                                          // toDate: adPro.toCustomerReportDate,
                                          // regionQuery: adPro.selectedRegionForCustomerReport,
                                          // routeQuery: adPro.selectedRouteNoForReport,
                                          // customerTypeQuery:adPro.selectedCustomerTypeForReport,
                                          // complaintType: adPro.selectedComplaintTypeForReport,
                                          );
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 15),
                                      decoration: BoxDecoration(
                                          color: blue3F9D,
                                          borderRadius:
                                              BorderRadius.circular(27)),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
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
                                  );
                                }),
                                const SizedBox(width: 10.0),
                                Consumer<AdminProvider>(
                                    builder: (context, adPro, _) {
                                  return InkWell(
                                    onTap: () {
                                      adPro.clearServiceRequestReports();
                                    },
                                    child: Container(
                                        height: 50,
                                        width: 50,
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          border: Border.all(color: grey),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Center(
                                          child: Icon(
                                            Icons.replay,
                                            size: 30,
                                            color: black0000,
                                          ),
                                        )),
                                  );
                                }),
                              ],
                            ),
                            // sizedBoxWT10,
                            // Consumer<AdminProvider>(
                            //   builder: (context,adPro,_) {
                            //     return InkWell(
                            //       onTap: (){
                            //         adPro.downloadFilteredServiceReportAsExcel();
                            //       },
                            //       child: Container(
                            //         padding: const EdgeInsets.symmetric(
                            //             vertical: 12, horizontal: 12),
                            //         decoration: BoxDecoration(
                            //             color: whiteFFFF,
                            //             borderRadius: BorderRadius.circular(30),
                            //             border: Border.all(color: blue3F9D)),
                            //         child: Row(
                            //           mainAxisAlignment: MainAxisAlignment.center,
                            //           children: [
                            //             Image.asset(
                            //               'assets/icons/excel.png',
                            //               scale: 4,
                            //               color: blue3F9D,
                            //             ),
                            //           ],
                            //         ),
                            //       ),
                            //     );
                            //   }
                            // ),
                          ],
                        ),
                      ),
                      sizedBoxHT10,
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 16.0, bottom: 16.0, right: 16.0),
                        child: Consumer<AdminProvider>(
                            builder: (context, adminPro, _) {
                          return Row(
                            children: [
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
                                    options: [
                                      'Customer Type',
                                      'Residence Customer',
                                      'Corporate customer',
                                      'Watchman',
                                      'Shop',
                                    ],
                                    value:
                                        adminPro.selectedCustomerTypeForReport,
                                    onChanged: (String? selection) {
                                      if (selection != null) {
                                        adminPro
                                            .setSelecteedCustomerTypeForCustomerReport(
                                                selection);
                                        print('Selected type: $selection');
                                      }
                                    }),
                              ),
                              sizedBoxWT10,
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
                                child: DropdownServiceRequest(
                                    options: adminPro.complaintTypesList,
                                    value:
                                        adminPro.selectedComplaintTypeForReport,
                                    onChanged: (String? selection) {
                                      if (selection != null) {
                                        adminPro
                                            .setSelectedComplaintTypeForReport(
                                                selection);
                                      }
                                    }),
                              ),
                              Spacer(),
                              Consumer<AdminProvider>(
                                builder: (context, adPro, _) {
                                  return InkWell(
                                    onTap: adPro.isDownloadingServiceReport
                                        ? null
                                        : () => adPro
                                            .downloadFilteredServiceReportAsExceladmin(),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 12),
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(30),
                                        border: Border.all(color: blue3F9D),
                                      ),
                                      child: adPro.isDownloadingServiceReport
                                          ? const SizedBox(
                                              height: 20,
                                              width: 20,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: blue3F9D,
                                              ),
                                            )
                                          : Image.asset(
                                              'assets/icons/excel.png',
                                              scale: 4,
                                              color: blue3F9D,
                                            ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          );
                        }),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    child:
                        Consumer<AdminProvider>(builder: (context, adPro, _) {
                      return const ServiceRequestReportTable();
                    }),
                  ),
                ),

                Consumer<AdminProvider>(builder: (context, adPro, _) {
                  return
                      // adPro.serviceRequestReportList.isNotEmpty?
                      Container(
                    width: width,
                    color: clFFFFFF,
                    child: const Padding(
                      padding: EdgeInsets.only(top: 10.0),
                      child: Center(child: paginationWidget()),
                    ),
                  );
                  // :const SizedBox();
                }),
              ],
            );
          },
        ),
      ),
    );
  }
}

class ServiceRequestReportTable extends StatelessWidget {
  const ServiceRequestReportTable({super.key});

  @override
  Widget build(BuildContext context) {
    final serviceProvider = Provider.of<AdminProvider>(context);
    final DateFormat fmt = DateFormat('dd/MM/yyyy');

    if (serviceProvider.isLoadingServiceRequest) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
        ),
      );
    }

    if (serviceProvider.serviceRequestReportList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
      );
    }

    final List<String> columns = [
      'SL', 'Product', 'Serial No', 'Product Type', 'Complaint', 'Complaint Brief', 'Customer Name', 'Customer ID', 'Region', 'Route', 'Salesman', 'Technician', 'Pickup Date', 'Pending Date', 'Postponed Date', 'Returned Date', 'Serviced Date', 'Damage Date', 'Damage Reason', 'Spare Parts', 'Service Amount'
    ];
    final List<double> colWidths = [];
    for (var col in columns) {
      if (col == 'SL') colWidths.add(60);
      else if (col == 'Complaint Brief' || col == 'Customer Name') colWidths.add(200);
      else if (col == 'Complaint' || col == 'Spare Parts' || col == 'Product Type' || col == 'Product') colWidths.add(150);
      else if (col == 'Region' || col == 'Salesman' || col == 'Technician') colWidths.add(150);
      else if (col.contains('Date')) colWidths.add(120);
      else colWidths.add(120);
    }

    double totalWidth = colWidths.fold(0.0, (a, b) => a + b) + (columns.length * 20);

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
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                      decoration: BoxDecoration(
                        border: Border(
                          right: const BorderSide(color: Colors.white, width: 1.5),
                          left: index == 0 ? const BorderSide(color: Colors.white, width: 1.5) : BorderSide.none,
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
                child: Consumer<AdminProvider>(builder: (context, adPro, _) {
                  return ListView.builder(
                    itemCount: adPro.serviceRequestReportList.length,
                    itemExtent: 52,
                    itemBuilder: (context, index) {
                      final req = adPro.serviceRequestReportList[index];
                      final rowColor = index.isEven ? Colors.white : const Color(0xFFF5F5F5);

                      final spareParts = req.spareParts.isEmpty
                          ? '-'
                          : req.spareParts
                              .map((p) => '${p.productName} x${p.requestedQuantity}')
                              .join(', ');

                      final List<String> cellValues = [
                        '${(adPro.serviceRequestCurrentPageIndex * adPro.serviceRequestPageSize) + index + 1}',
                        req.products['PRODUCT_NAME'] ?? '',
                        req.productSerialNumber ?? '-',
                        req.products['SALE_TYPE'] ?? '',
                        req.complaint,
                        req.complaintBrief,
                        req.customerName,
                        req.customerId,
                        req.region,
                        req.route,
                        req.salesMan,
                        req.technicianName ?? '-',
                        _formatDate(req.pickupDate, fmt),
                        _formatDate(req.pendingDate, fmt),
                        _formatDate(req.postponedDate, fmt),
                        _formatDate(req.returnedDate, fmt),
                        _formatDate(req.servicedDate, fmt),
                        _formatDate(req.damageDate, fmt),
                        req.damageReason ?? '-',
                        spareParts,
                        req.serviceAmount ?? '-',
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
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(
                                border: Border(
                                  right: const BorderSide(color: Colors.white, width: 1.5),
                                  left: colIndex == 0 ? const BorderSide(color: Colors.white, width: 1.5) : BorderSide.none,
                                ),
                              ),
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
                  );
                }),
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

  static String _formatDate(DateTime? date, DateFormat fmt) {
    return date != null ? fmt.format(date) : '';
  }
}

class paginationWidget extends StatelessWidget {
  const paginationWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.serviceRequestDocCount,
          pageSize: provider.serviceRequestPageSize,
          currentPageIndex: provider.serviceRequestCurrentPageIndex,
          isLoading: provider.isLoadingServiceRequest,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchServiceRequestsAtPage(
              pageIndex,
            );
          },
          onPreviousPage: () {
            provider.fetchServiceRequestsAtPage(
              provider.serviceRequestCurrentPageIndex - 1,
            );
          },
          onNextPage: (callType) {
            provider.fetchServiceRequestsAtPage(
              provider.serviceRequestCurrentPageIndex + 1,
            );
          },
          // Optional: Customize colors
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

class DropdownServiceRequest extends StatelessWidget {
  final List<String> options;
  final String? value;
  final ValueChanged<String?> onChanged;

  const DropdownServiceRequest({
    Key? key,
    required this.options,
    required this.value,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: grey9B9B),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: DropdownButton<String>(
        value: value,
        isExpanded: true,
        underline: const SizedBox(),
        style: const TextStyle(color: Colors.black),
        hint: const Text(
          "Complaint Type",
          style: TextStyle(color: Colors.black),
        ),
        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
        items: options.map((String option) {
          return DropdownMenuItem<String>(
            value: option,
            child: Text(option),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
