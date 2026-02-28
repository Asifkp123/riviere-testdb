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
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';

import '../../../Customer Care (Web)/modalClass/modals.dart';
import '../../controllers/admin_controllers.dart';

class CustomerConsumptionReportScreen extends StatelessWidget {
  CustomerConsumptionReportScreen({super.key});

  List<String> headingsForCustomerConsumption = [
    'SL',
    'Region',
    'Route',
    'Total Consumption',
    'Customer Type',
    'Customer Name',
    'Customer ID',
    'Phone Number',
    'Service Day',
    'DSR Bottles',
    'Building Name',
    'Building Number',
    'Floor',
    'Room Number',
    'Active Date',
    'Products',
    'Quantity',
  ];

  Widget _buildDataTable(
      List<String> columns,
      List<CustomerConsumptionReportModel> rows,
      BuildContext context,
      ) {
    final paginationProvider = Provider.of<PaginationProvider>(context);
    final adminPro = Provider.of<AdminProvider>(context);
    final paginatedRows = paginationProvider.getPaginatedData(rows);

    final DateFormat fmt = DateFormat('dd/MM/yyyy');

    const tableTextStyle = TextStyle(
      color: Color(0xFF545454),
      fontSize: 14,
      fontWeight: FontWeight.w600,
    );

    if (adminPro.isLoadingCustomerConsumptionReport) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
        ),
      );
    }

    if (adminPro.filterCustomerConsumptionReportList.isEmpty) {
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
              decoration: const BoxDecoration(
                color: Colors.white,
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
              rows: List.generate(
                paginatedRows.length,
                    (index) {
                  final model = paginatedRows[index];

                  return DataRow(
                    color: MaterialStateProperty.all(
                      index.isEven ? Colors.white : whiteF5F5,
                    ),
                    cells: [
                      DataCell(Text(model.serialNumber.toString(),
                          style: tableTextStyle)),
                      DataCell(Text(model.region, style: tableTextStyle)),
                      DataCell(Text(model.route, style: tableTextStyle)),
                      DataCell(Text(model.totalConsumption.toString(),
                          style: tableTextStyle)),
                      DataCell(Text(model.customerType, style: tableTextStyle)),
                      DataCell(Text(model.customerName, style: tableTextStyle)),
                      DataCell(Text(model.customerID, style: tableTextStyle)),
                      DataCell(Text(model.customerPhone, style: tableTextStyle)),
                      DataCell(Text(model.serviceDay, style: tableTextStyle)),
                      DataCell(Text(model.dsrBottles.toString(),
                          style: tableTextStyle)),
                      DataCell(Text(model.buildingName, style: tableTextStyle)),
                      DataCell(Text(model.buildingNumber,
                          style: tableTextStyle)),
                      DataCell(Text(model.floor, style: tableTextStyle)),
                      DataCell(Text(model.roomNumber, style: tableTextStyle)),
                      DataCell(
                          Text(formatDate(model.activeDate, fmt),
                              style: tableTextStyle)),

                      /// Products Column
                      DataCell(
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 10),

                            if ((model.fiveGallonBottle?.totalCount ?? 0) > 0 ||
                                (model.totalConsumption ?? 0) > 0) ...[
                              Text(
                                "Five Gallon(${model.agreementType})",
                                style: tableTextStyle.copyWith(height: 1),
                              ),
                              const SizedBox(height: 10),
                            ],

                            if (model.focBottles > 0) ...[
                              Text(
                                "Foc",
                                style: tableTextStyle.copyWith(height: 1),
                              ),
                              const SizedBox(height: 10),
                            ],

                            if (model.mFocBottles > 0) ...[
                              Text(
                                "M Foc",
                                style: tableTextStyle.copyWith(height: 1),
                              ),
                              const SizedBox(height: 10),
                            ],

                            ...model.products.expand((p) => [
                              Text(
                                p.name.trim(),
                                style: tableTextStyle.copyWith(height: 1),
                              ),
                              const SizedBox(height: 10),
                            ]),

                            ...model.coupons.expand((c) => [
                              Text(
                                c.name.trim(),
                                style: tableTextStyle.copyWith(height: 1),
                              ),
                              const SizedBox(height: 10),
                            ]),
                          ],
                        ),
                      ),

                      /// Quantity Column
                      DataCell(
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,


                          children: [
                            const SizedBox(height: 10),
                            Builder(
                              builder: (_) {
                                final int fiveGallonCount =
                                    model.fiveGallonBottle?.totalCount ?? 0;

                                final int totalConsumption =
                                    model.totalConsumption ?? 0;

                                final int displayValue =
                                fiveGallonCount > 0 ? fiveGallonCount : totalConsumption;

                                if (displayValue <= 0) {
                                  return const SizedBox(); // show nothing if both are 0
                                }

                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      displayValue.toString(),
                                      style: tableTextStyle.copyWith(height: 1),
                                    ),
                                    const SizedBox(height: 10),
                                  ],
                                );
                              },
                            ),
                            if (model.focBottles > 0) ...[
                              Text(
                                model.focBottles.toString(),
                                style: tableTextStyle.copyWith(height: 1),
                              ),
                              const SizedBox(height: 10),
                            ],

                            if (model.mFocBottles > 0) ...[
                              Text(
                                model.mFocBottles.toString(),
                                style: tableTextStyle.copyWith(height: 1),
                              ),
                              const SizedBox(height: 10),
                            ],

                            ...model.products.expand((p) => [
                              Text(
                                p.quantity.toString(),
                                style: tableTextStyle.copyWith(height: 1),
                              ),
                              const SizedBox(height: 10),
                            ]),

                            ...model.coupons.expand((c) => [
                              Text(
                                c.quantity.toString(),
                                style: tableTextStyle.copyWith(height: 1),
                              ),
                              const SizedBox(height: 10),
                            ]),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  static String formatDate(DateTime? date, DateFormat fmt) {
    return date != null ? fmt.format(date) : '';
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    var width = MediaQuery.of(context).size.width;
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
                        text: "Customer Consumption Report",
                        fontSize: 22,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                ),
                sizedBoxHT10,
                // Filter Chips

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      Consumer<AdminProvider>(builder: (context, adPro, _) {
                        return Container(
                          width: width / 7,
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
                            controller:
                                adPro.customerConsumptionReportSearchQuery,
                            decoration: InputDecoration(
                              fillColor: whiteFFFF,
                              filled: true,
                              hintText: 'Search Name,ID,Building Name',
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
                                borderRadius:
                                    BorderRadius.all(Radius.circular(30.0)),
                              ),
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT10,
                      Expanded(
                        flex: 18,
                        child: Row(
                          children: [
                            Consumer<AdminProvider>(
                                builder: (context, adPro, _) {
                              return InkWell(
                                onTap: () {
                                  adPro.selectFromDateCustomerReport(context);
                                },
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    color: Colors.white,
                                    border: Border.all(color: Colors.grey),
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Text(
                                        adPro.fromCustomerReportDate != null
                                            ? DateFormat('dd-MM-yyyy').format(
                                                adPro.fromCustomerReportDate!)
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
                              );
                            }),
                            const SizedBox(width: 16.0),
                            Consumer<AdminProvider>(
                                builder: (context, adPro, _) {
                              return InkWell(
                                onTap: () {
                                  adPro.selectToDateCustomerReport(context);
                                },
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    color: Colors.white,
                                    border: Border.all(color: Colors.grey),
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Text(
                                        adPro.toCustomerReportDate != null
                                            ? DateFormat('dd-MM-yyyy').format(
                                                adPro.toCustomerReportDate!)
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
                              );
                            }),
                            const SizedBox(width: 16.0),
                            Expanded(
                                flex: 1,
                                child: Consumer<AdminProvider>(
                                    builder: (context, adminPro, _) {
                                  return Container(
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
                                      initialValue: adminPro
                                          .selectedRegionForCustomerReport,
                                      onChanged: (region) => adminPro
                                          .onRegionChangedServiceAgreement(
                                              region),
                                    ),
                                  );
                                })),
                            const SizedBox(width: 16.0),
                            Expanded(
                                flex: 1,
                                child: Consumer<AdminProvider>(
                                    builder: (context, adminPro, _) {
                                  return Container(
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
                                        key: ValueKey(adminPro
                                            .selectedRegionForCustomerReport),
                                        showTitle: false,
                                        onChanged: (v) {
                                          if (v != null || v.isNotEmpty) {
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
                                        onSelected: (String? selection) {
                                          if (selection != null) {
                                            adminPro
                                                .setSelectedRouteForCustomerReport(
                                                    selection);
                                            print('Selected Route: $selection');
                                          }
                                        },
                                        borderRadius: 30,
                                        borderColor: grey9B9B,
                                        showShadow: true,
                                        titleStyle: TextStyle(
                                            color: black1111,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14),
                                      ));
                                })),
                          ],
                        ),
                      ),

                      const SizedBox(width: 10.0),
                      // Expanded(flex: 2, child: SizedBox()),
                      Row(
                        children: [
                          Consumer<AdminProvider>(builder: (context, adPro, _) {
                            return InkWell(
                              onTap: () {
                                adPro.fetchInitialCustomerConsumptionReport(
                                  productCategory: adPro.selectedProductFilter,
                                  foc: adPro.selectedFocForReport,
                                    mFoc: adPro.selectedMFocForReport,
                                    queryText: adPro
                                        .customerConsumptionReportSearchQuery
                                        .text,
                                    customerTypeQuery:
                                        adPro.selectedCustomerTypeForReport,
                                    regionQuery:
                                        adPro.selectedRegionForCustomerReport,
                                    routeQuery: adPro.selectedRouteNoForReport,
                                    serviceDay:
                                        adPro.selectedServiceDayForReport,
                                    fromDate: adPro.fromCustomerReportDate,
                                    toDate: adPro.toCustomerReportDate,
                                    consumptionStatus:
                                        adPro.showConsumptionStatus);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 12, horizontal: 15),
                                decoration: BoxDecoration(
                                    color: blue3F9D,
                                    borderRadius: BorderRadius.circular(27)),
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
                            );
                          }),
                          const SizedBox(width: 10.0),
                          Consumer<AdminProvider>(builder: (context, adPro, _) {
                            return InkWell(
                              onTap: () {
                                adPro
                                    .clearCustomerConsumptionReportModelReports();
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
                      sizedBoxWT10,
                      Consumer<AdminProvider>(builder: (context, adminPro, _) {
                        return InkWell(
                          onTap: () {
                            if (adminPro.filterCustomerConsumptionReportList
                                .isNotEmpty) {
                              adminPro
                                  .downloadFilteredCustomerConsumptionReportModelReportAsExcel();
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 12, horizontal: 12),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(color: blue3F9D)),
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
                        );
                      }),
                    ],
                  ),
                ),
                sizedBoxHT10,

                Padding(
                  padding: const EdgeInsets.only(
                      left: 16.0, bottom: 16.0, right: 16.0),
                  child: Row(
                    children: [
                      ///commented in 22/11/2025 don't remove
                      // Consumer<AdminProvider>(
                      //     builder: (context,adPro,_) {
                      //     return SizedBox(
                      //         width: width/8.7,
                      //         child: InkWell(
                      //           onTap: () {
                      //             adPro.setLowConsumptionButtonClicked();
                      //           },
                      //           child: Container(
                      //               height: 50,
                      //               decoration: BoxDecoration(
                      //                 border: Border.all(
                      //                     color: adPro.showConsumptionStatus ==
                      //                             true
                      //                         ? blue8ED0
                      //                         : transparent),
                      //                 color: whiteF7F7,
                      //                 borderRadius: BorderRadius.circular(30),
                      //                 boxShadow: [
                      //                   BoxShadow(
                      //                     color: Colors.grey.withOpacity(0.5),
                      //                     spreadRadius: 1,
                      //                     blurRadius: 2,
                      //                     offset: const Offset(0, 1),
                      //                   ),
                      //                 ],
                      //               ),
                      //               child: Center(
                      //                 child: Text_Widget(
                      //                   text: 'Low Consumption',
                      //                   fontSize: 12,
                      //                   color:
                      //                   adPro.showConsumptionStatus == true
                      //                           ? blue8ED0
                      //                           : grey5454,
                      //                 ),
                      //               )),
                      //         ));
                      //   }
                      // ),
                      // sizedBoxWT10,
                      SizedBox(
                          width: width / 8.7,
                          child: Consumer<AdminProvider>(
                              builder: (context, adminPro, _) {
                            return Container(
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
                                  value: adminPro.selectedCustomerTypeForReport,
                                  onChanged: (String? selection) {
                                    if (selection != null) {
                                      adminPro
                                          .setSelecteedCustomerTypeForCustomerReport(
                                              selection);
                                    }
                                  }),
                            );
                          })),
                      sizedBoxWT10,
                      SizedBox(
                          width: width / 8.7,
                          child: Consumer<AdminProvider>(
                              builder: (context, adminPro, _) {
                            return Container(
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
                                    'Monday',
                                    'Tuesday',
                                    'Wednesday',
                                    'Thursday',
                                    'Friday',
                                    'Saturday',
                                    'Sunday',
                                  ],
                                  value: adminPro.selectedServiceDayForReport,
                                  onChanged: (String? selection) {
                                    if (selection != null) {
                                      adminPro
                                          .setSelectedServiceDayForCustomerReport(
                                              selection);
                                    }
                                  }),
                            );
                          })),
                      sizedBoxWT10,
                      Consumer<AdminProvider>(
                        builder: (context, adminPro, _) {
                          return Container(
                            width: width / 8.7,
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
                              options: adminPro.focListForReport,
                              initialValue: adminPro.selectedFocForReport,
                              onChanged: (value) =>
                                  adminPro.onFocChanged(value),
                            ),
                          );
                        },
                      ),
                      sizedBoxWT10,
                      Consumer<AdminProvider>(
                        builder: (context, adminPro, _) {
                          return Container(
                            width: width / 8.7,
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
                              options: adminPro.mFocListForReport,
                              initialValue: adminPro.selectedMFocForReport,
                              onChanged: (value) =>
                                  adminPro.onMFocChanged(value),
                            ),
                          );
                        },
                      ),  sizedBoxWT10,
                      Consumer<AdminProvider>(
                        builder: (context, adminPro, _) {
                          return Container(
                            width: width / 8.7,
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
                            child: DropdownButtonExampleNew(
                              options: adminPro.productFilterList,
                              initialValue: adminPro.selectedProductFilter,
                              onChanged: (value) =>
                                  adminPro.onPdtChanged(value),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                // Data Table
                Expanded(
                  child: SingleChildScrollView(
                    child: Container(
                      child:
                          Consumer<AdminProvider>(builder: (context, adPro, _) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildDataTable(
                              headingsForCustomerConsumption,
                              adPro.filterCustomerConsumptionReportList,
                              context),
                        );
                      }),
                    ),
                  ),
                ),

                Center(
                  child: Consumer<AdminProvider>(builder: (context, adPro, _) {
                    return adPro.filterCustomerConsumptionReportList.isNotEmpty
                        ? Padding(
                            padding: EdgeInsets.only(top: 10),
                            child: paginationWidget(),
                          )
                        : SizedBox();
                  }),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class paginationWidget extends StatelessWidget {
  const paginationWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.customerConsumptionReportDocCount,
          pageSize: provider.customerConsumptionReportPageSize,
          currentPageIndex: provider.customerConsumptionReportCurrentPageIndex,
          isLoading: provider.isLoadingCustomerConsumptionReport,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchCustomerConsumptionReportAtPage(pageIndex,
                customerTypeQuery: provider.selectedCustomerTypeForReport,
                queryText: provider.customerConsumptionReportSearchQuery.text,
                regionQuery: provider.selectedRegionForCustomerReport,
                routeQuery: provider.selectedRouteNoForReport,
                serviceDay: provider.selectedServiceDayForReport,
                productCategory: provider.selectedProductFilter,
                foc: provider.selectedFocForReport,
                mFoc: provider.selectedMFocForReport,
                // staffType: provider.selectedStaffTypeReport,
                // productName: cust.selectedProductName.value?.productId,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
                consumptionStatus: provider.showConsumptionStatus
                // serviceAgreementType:provider.selectedServiceAgreementFilter,
                );
          },
          onPreviousPage: () {
            provider.fetchCustomerConsumptionReportAtPage(
                provider.customerConsumptionReportCurrentPageIndex - 1,
                customerTypeQuery: provider.selectedCustomerTypeForReport,
                queryText: provider.customerConsumptionReportSearchQuery.text,
                regionQuery: provider.selectedRegionForCustomerReport,
                routeQuery: provider.selectedRouteNoForReport,
                serviceDay: provider.selectedServiceDayForReport,
                productCategory: provider.selectedProductFilter,

                foc: provider.selectedFocForReport,
                mFoc: provider.selectedMFocForReport,
                // staffType: provider.selectedStaffTypeReport,
                // productName: cust.selectedProductName.value?.productId,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
                consumptionStatus: provider.showConsumptionStatus
                // serviceAgreementType:provider.selectedServiceAgreementFilter,
                );
          },
          onNextPage: (callType) {
            provider.fetchCustomerConsumptionReportAtPage(
                provider.customerConsumptionReportCurrentPageIndex + 1,
                customerTypeQuery: provider.selectedCustomerTypeForReport,
                queryText: provider.customerConsumptionReportSearchQuery.text,
                regionQuery: provider.selectedRegionForCustomerReport,
                routeQuery: provider.selectedRouteNoForReport,
                serviceDay: provider.selectedServiceDayForReport,
                productCategory: provider.selectedProductFilter,

                foc: provider.selectedFocForReport,
                mFoc: provider.selectedMFocForReport,
                // staffType: provider.selectedStaffTypeReport,
                // productName: cust.selectedProductName.value?.productId,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
                consumptionStatus: provider.showConsumptionStatus
                // serviceAgreementType:provider.selectedServiceAgreementFilter,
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
String getDisplayProductName(String value) {
  switch (value) {
    case "FILLED_FIVE_GALLON_BOTTLE":
      return "Five Gallon";
    default:
      return value;
  }
}