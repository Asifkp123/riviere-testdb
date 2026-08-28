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
import 'allCustomersScreen.dart';

class DepositReportScreen extends StatelessWidget {
  DepositReportScreen({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> headingsForDepositReport = [
    'Region',
    'Route',
    'Deposit Amount',
    'Quantity',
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
    'Active Date'
  ];
  Widget _buildDataTable(List<String> columns, List<DepositReportModel> rows,
      BuildContext context) {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    if (adminPro.isLoadingDepositReport) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
        ),
      );
    }

    if (adminPro.filterDepositReportList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
      );
    }

    final List<String> allColumns = ['SL', ...columns];
    final List<double> colWidths = [];
    for (var col in allColumns) {
      if (col == 'SL')
        colWidths.add(60);
      else if (col == 'Region')
        colWidths.add(120);
      else if (col == 'Route')
        colWidths.add(100);
      else if (col == 'Deposit Amount')
        colWidths.add(150);
      else if (col == 'Quantity')
        colWidths.add(100);
      else if (col == 'Customer Type')
        colWidths.add(150);
      else if (col == 'Customer Name')
        colWidths.add(200);
      else if (col == 'Customer ID')
        colWidths.add(120);
      else if (col == 'Phone Number')
        colWidths.add(150);
      else if (col == 'Service Day')
        colWidths.add(120);
      else if (col == 'DSR Bottles')
        colWidths.add(100);
      else if (col == 'Building Name')
        colWidths.add(200);
      else if (col == 'Building Number')
        colWidths.add(150);
      else if (col == 'Floor')
        colWidths.add(100);
      else if (col == 'Room Number')
        colWidths.add(120);
      else if (col == 'Active Date')
        colWidths.add(150);
      else
        colWidths.add(150);
    }

    double totalWidth =
        colWidths.fold(0.0, (a, b) => a + b) + (allColumns.length * 20);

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
                  children: List.generate(allColumns.length, (index) {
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
                        allColumns[index],
                        style: const TextStyle(
                            color: black1111,
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                    );
                  }),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: adminPro.filterDepositReportList.length,
                  itemExtent: 52,
                  itemBuilder: (context, index) {
                    final model = adminPro.filterDepositReportList[index];
                    int safeInt(dynamic value) {
                      if (value == null) return 0;
                      if (value is int) return value;
                      if (value is double) return value.toInt();
                      if (value is String) return int.tryParse(value) ?? 0;
                      return 0;
                    }

                    int depositQty =
                        safeInt(model.fiveGallonBottle?["DEPOSIT"]);
                    int depositPrice =
                        safeInt(model.fiveGallonBottle?["DEPOSIT_PRICE"]);
                    int totalDepositAmount = depositQty * depositPrice;

                    final rowColor = index.isEven ? Colors.white : whiteF5F5;

                    final List<String> cellValues = [
                      model.serialNumber.toString(),
                      model.region,
                      model.route,
                      '$totalDepositAmount AED',
                      depositQty.toString(),
                      model.customerType,
                      model.customerName,
                      model.customerID,
                      model.customerPhone,
                      model.serviceDay,
                      model.dsrBottles.toString(),
                      model.buildingName,
                      model.buildingNumber,
                      model.floor,
                      model.roomNumber,
                      DateFormat('dd/MM/yyyy')
                          .format(model.activeDate ?? DateTime.now()),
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
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Text(
                                cellValues[colIndex],
                                style: const TextStyle(
                                  color: Color(0xFF545454),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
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

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    final homeProvider = Provider.of<AdminProviderTwo>(context);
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
                                      'assets/web/arrow-right-double.png',
                                      scale: 4,
                                    )),
                              ),
                            )
                          : const SizedBox(),
                      const SizedBox(width: 16),
                      Text_Widget(
                        text: "Deposit Report",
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
                      Consumer<AdminProvider>(builder: (context, adminPro, _) {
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
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: TextField(
                            controller: adminPro.depositReportSearchQuery,
                            decoration: const InputDecoration(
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
                            Expanded(
                              flex: 1,
                              child: Consumer<AdminProvider>(
                                  builder: (context, adPro, _) {
                                return GestureDetector(
                                  onTap: () async {
                                    adPro.selectCustomerReportDateFilter(
                                        context);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12),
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            adPro.fromCustomerReportDate !=
                                                        null &&
                                                    adPro.toCustomerReportDate !=
                                                        null
                                                ? (DateFormat('dd/MM/yyyy')
                                                            .format(adPro
                                                                .fromCustomerReportDate!) ==
                                                        DateFormat('dd/MM/yyyy')
                                                            .format(adPro
                                                                .toCustomerReportDate!)
                                                    ? DateFormat('dd/MM/yyyy')
                                                        .format(adPro
                                                            .fromCustomerReportDate!)
                                                    : '${DateFormat('dd/MM/yyyy').format(adPro.fromCustomerReportDate!)} - ${DateFormat('dd/MM/yyyy').format(adPro.toCustomerReportDate!)}')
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
                                );
                              }),
                            ),
                            const SizedBox(width: 16.0),
                            Expanded(
                                flex: 1,
                                child: Consumer<AdminProvider>(
                                    builder: (context, adminPro, _) {
                                  return Container(
                                    width: 210,
                                    height: 50,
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
                                      width: 210,
                                      height: 50,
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
                      Consumer<AdminProvider>(builder: (context, adminPro, _) {
                        return Container(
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
                              value: adminPro.selectedCustomerTypeForReport,
                              onChanged: (String? selection) {
                                if (selection != null) {
                                  adminPro
                                      .setSelecteedCustomerTypeForCustomerReport(
                                          selection);
                                }
                              }),
                        );
                      }),
                    ],
                  ),
                ),
                sizedBoxHT10,

                Padding(
                  padding: const EdgeInsets.only(
                      left: 16.0, bottom: 16.0, right: 16.0),
                  child:
                      Consumer<AdminProvider>(builder: (context, adminPro, _) {
                    return Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Consumer<AdminProvider>(
                            builder: (context, adminPro, _) {
                          return Container(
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
                                  'Service Day',
                                  'Monday',
                                  'Tuesday',
                                  'Wednesday',
                                  'Thursday',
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
                        }),
                        Consumer<AdminProvider>(
                            builder: (context, adminPro, _) {
                          return SizedBox(
                            width: 210,
                            height: 50,
                            child: CustomAutocompleteForRoute(
                              title: '',
                              showTitle: false,
                              borderColor: Colors.grey,
                              borderRadius: 30,
                              width: 250,
                              hintText: 'Building Name',
                              hintTextColor: grey5454,
                              hintTextSize: 16,
                              hintTextWeight: wt400,
                              options: adminPro.depositReportBuildingNameList,
                              controller: adminPro
                                  .buildingNameForDepositReportController,
                              onSelected: (val) {
                                adminPro.buildingNameForDepositReportController
                                    .text = val;
                              },
                              onChanged: (val) {
                                if (val.isEmpty) {
                                  adminPro
                                      .buildingNameForDepositReportController
                                      .clear();
                                }
                              },
                              showShadow: true,
                            ),
                          );
                        }),
                        Consumer<AdminProvider>(
                            builder: (context, adminPro, _) {
                          return SizedBox(
                            width: 210,
                            height: 50,
                            child: CustomAutocompleteForRoute(
                              title: '',
                              showTitle: false,
                              borderColor: Colors.grey,
                              borderRadius: 30,
                              width: 250,
                              hintText: 'Building Number',
                              hintTextColor: grey5454,
                              hintTextSize: 16,
                              hintTextWeight: wt400,
                              options: adminPro.depositReportBuildingNumberList,
                              controller: adminPro
                                  .buildingNumberForDepositReportController,
                              onSelected: (val) {
                                adminPro
                                    .buildingNumberForDepositReportController
                                    .text = val;
                              },
                              onChanged: (val) {
                                if (val.isEmpty) {
                                  adminPro
                                      .buildingNumberForDepositReportController
                                      .clear();
                                }
                              },
                              showShadow: true,
                            ),
                          );
                        }),
                        Consumer<AdminProvider>(
                          builder: (context, adPro, _) {
                            return Container(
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
                                  'Staff Type',
                                  'Sales Man',
                                  'Sales Executive',
                                  'Driver',
                                  'Customer Care',
                                ],
                                value: adPro.selectedStaffTypeReport,
                                onChanged: (String? selection) {
                                  if (selection != null) {
                                    adPro.setSelectedStaffTypeReport(selection);
                                  }
                                },
                              ),
                            );
                          },
                        ),
                        SizedBox(
                          width: 220,
                          child: CustomAutocompleteCustomerReport(
                            initialValue: adminPro.selectedValueforreport,
                            options: adminPro.filterDepositReportList
                                .map((e) => e.customerName)
                                .where((name) => name.isNotEmpty)
                                .toSet()
                                .toList()
                              ..sort(),
                            onChanged: (String value) {
                              adminPro.updateSelectedValue(value);
                            },
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Consumer<AdminProvider>(
                                builder: (context, adPro, _) {
                              return InkWell(
                                onTap: () {
                                  adPro.fetchInitialDepositReport(
                                      queryText:
                                          adPro.depositReportSearchQuery.text,
                                      customerTypeQuery:
                                          adPro.selectedCustomerTypeForReport,
                                      regionQuery:
                                          adPro.selectedRegionForCustomerReport,
                                      routeQuery:
                                          adPro.selectedRouteNoForReport,
                                      serviceDay:
                                          adPro.selectedServiceDayForReport,
                                      buildingName: adPro
                                          .buildingNameForDepositReportController
                                          .text,
                                      buildingNumber: adPro
                                          .buildingNumberForDepositReportController
                                          .text,
                                      fromDate: adPro.fromCustomerReportDate,
                                      toDate: adPro.toCustomerReportDate,
                                      staffType: adPro.selectedStaffTypeReport,
                                      staffName:
                                          adminPro.selectedValueforreport);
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
                            Consumer<AdminProvider>(
                                builder: (context, adminPro, _) {
                              return InkWell(
                                onTap: () {
                                  adminPro.clearDepositReportModelReports();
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
                            const SizedBox(width: 10.0),
                            Consumer<AdminProvider>(
                                builder: (context, adminPro, _) {
                              return InkWell(
                                onTap: () {
                                  if (adminPro
                                      .filterDepositReportList.isNotEmpty) {
                                    adminPro
                                        .downloadFilteredDepositReportModelReportAsExcelApi(
                                      queryText: adminPro
                                          .depositReportSearchQuery.text,
                                      customerTypeQuery: adminPro
                                          .selectedCustomerTypeForReport,
                                      regionQuery: adminPro
                                          .selectedRegionForCustomerReport,
                                      routeQuery:
                                          adminPro.selectedRouteNoForReport,
                                      serviceDay:
                                          adminPro.selectedServiceDayForReport,
                                      buildingNameQuery: adminPro
                                          .buildingNameForDepositReportController
                                          .text,
                                      buildingNumberQuery: adminPro
                                          .buildingNumberForDepositReportController
                                          .text,
                                      fromDate: adminPro.fromCustomerReportDate,
                                      toDate: adminPro.toCustomerReportDate,
                                      staffType:
                                          adminPro.selectedStaffTypeReport,
                                      staffName:
                                          adminPro.selectedValueforreport,
                                    );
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
                      ],
                    );
                  }),
                ),

                // Data Table
                Expanded(
                  child: Consumer<AdminProvider>(builder: (context, adPro, _) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: _buildDataTable(headingsForDepositReport,
                          adPro.filterDepositReportList, context),
                    );
                  }),
                ),

                Center(
                  child:
                      Consumer<AdminProvider>(builder: (context, adminPro, _) {
                    return adminPro.filterDepositReportList.isNotEmpty
                        ? const Padding(
                            padding: EdgeInsets.all(16),
                            child: paginationWidget(),
                          )
                        : const SizedBox();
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
          totalDocCount: provider.depositReportDocCount,
          pageSize: provider.depositReportPageSize,
          currentPageIndex: provider.depositReportCurrentPageIndex,
          isLoading: provider.isLoadingDepositReport,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchDepositReportAtPage(pageIndex,
                customerTypeQuery: provider.selectedCustomerTypeForReport,
                queryText: provider.depositReportSearchQuery.text,
                regionQuery: provider.selectedRegionForCustomerReport,
                routeQuery: provider.selectedRouteNoForReport,
                serviceDay: provider.selectedServiceDayForReport,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
                staffType: provider.selectedStaffTypeReport,
                staffName: provider.selectedValueforreport);
          },
          onPreviousPage: () {
            provider.fetchDepositReportAtPage(
                provider.depositReportCurrentPageIndex - 1,
                customerTypeQuery: provider.selectedCustomerTypeForReport,
                queryText: provider.depositReportSearchQuery.text,
                regionQuery: provider.selectedRegionForCustomerReport,
                routeQuery: provider.selectedRouteNoForReport,
                serviceDay: provider.selectedServiceDayForReport,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
                staffType: provider.selectedStaffTypeReport,
                staffName: provider.selectedValueforreport);
          },
          onNextPage: (callType) {
            provider.fetchDepositReportAtPage(
                provider.depositReportCurrentPageIndex + 1,
                customerTypeQuery: provider.selectedCustomerTypeForReport,
                queryText: provider.depositReportSearchQuery.text,
                regionQuery: provider.selectedRegionForCustomerReport,
                routeQuery: provider.selectedRouteNoForReport,
                serviceDay: provider.selectedServiceDayForReport,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
                staffType: provider.selectedStaffTypeReport,
                staffName: provider.selectedValueforreport);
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
