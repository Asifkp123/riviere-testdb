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
import 'allCustomersScreen.dart';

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
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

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

    final List<double> colWidths = [];
    for (var col in columns) {
      if (col == 'SL')
        colWidths.add(60);
      else if (col == 'Region')
        colWidths.add(120);
      else if (col == 'Route')
        colWidths.add(100);
      else if (col == 'Total Consumption')
        colWidths.add(160);
      else if (col == 'Customer Type')
        colWidths.add(140);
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
        colWidths.add(140);
      else if (col == 'Floor')
        colWidths.add(100);
      else if (col == 'Room Number')
        colWidths.add(120);
      else if (col == 'Active Date')
        colWidths.add(150);
      else if (col == 'Products')
        colWidths.add(250);
      else if (col == 'Quantity')
        colWidths.add(150);
      else
        colWidths.add(150);
    }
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
                        style: const TextStyle(
                          color: black1111,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: rows.length,
                  itemBuilder: (context, index) {
                    final model = rows[index];
                    final rowColor = index.isEven ? Colors.white : whiteF5F5;

                    return IntrinsicHeight(
                      child: Container(
                        decoration: BoxDecoration(
                          color: rowColor,
                          border: const Border(
                            bottom: BorderSide(color: Colors.white, width: 1.5),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildCell(
                                colWidths[0],
                                0,
                                Text(model.serialNumber.toString(),
                                    style: tableTextStyle)),
                            _buildCell(colWidths[1], 1,
                                Text(model.region, style: tableTextStyle)),
                            _buildCell(colWidths[2], 2,
                                Text(model.route, style: tableTextStyle)),
                            _buildCell(
                                colWidths[3],
                                3,
                                Text(model.totalConsumption.toString(),
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[4],
                                4,
                                Text(model.customerType,
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[5],
                                5,
                                Text(model.customerName,
                                    style: tableTextStyle)),
                            _buildCell(colWidths[6], 6,
                                Text(model.customerID, style: tableTextStyle)),
                            _buildCell(
                                colWidths[7],
                                7,
                                Text(model.customerPhone,
                                    style: tableTextStyle)),
                            _buildCell(colWidths[8], 8,
                                Text(model.serviceDay, style: tableTextStyle)),
                            _buildCell(
                                colWidths[9],
                                9,
                                Text(model.dsrBottles.toString(),
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[10],
                                10,
                                Text(model.buildingName,
                                    style: tableTextStyle)),
                            _buildCell(
                                colWidths[11],
                                11,
                                Text(model.buildingNumber,
                                    style: tableTextStyle)),
                            _buildCell(colWidths[12], 12,
                                Text(model.floor, style: tableTextStyle)),
                            _buildCell(colWidths[13], 13,
                                Text(model.roomNumber, style: tableTextStyle)),
                            _buildCell(
                                colWidths[14],
                                14,
                                Text(model.activeDate ?? "",
                                    style: tableTextStyle)),
                            _buildCell(colWidths[15], 15,
                                _buildProductsColumn(model, tableTextStyle)),
                            _buildCell(colWidths[16], 16,
                                _buildQuantityColumn(model, tableTextStyle)),
                          ],
                        ),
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

  Widget _buildCell(double width, int index, Widget child) {
    return Container(
      width: width + 20,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          right: const BorderSide(color: Colors.white, width: 1.5),
          left: index == 0
              ? const BorderSide(color: Colors.white, width: 1.5)
              : BorderSide.none,
        ),
      ),
      alignment: Alignment.centerLeft,
      child: child,
    );
  }

  Widget _buildProductsColumn(
      CustomerConsumptionReportModel model, TextStyle tableTextStyle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        if ((model.fiveGallonBottle?.totalCount ?? 0) > 0 ||
            (model.totalConsumption ?? 0) > 0) ...[
          Text("Five Gallon(${model.agreementType})",
              style: tableTextStyle.copyWith(height: 1)),
          const SizedBox(height: 10),
        ],
        if (model.focBottles > 0) ...[
          Text("Foc", style: tableTextStyle.copyWith(height: 1)),
          const SizedBox(height: 10),
        ],
        if (model.mFocBottles > 0) ...[
          Text("M Foc", style: tableTextStyle.copyWith(height: 1)),
          const SizedBox(height: 10),
        ],
        ...model.products.where((p) => (p.foc ?? 0) == 0).expand((p) => [
              Text(p.name.trim(), style: tableTextStyle.copyWith(height: 1)),
              const SizedBox(height: 10),
            ]),
        ...model.products.where((p) => p.foc > 0).expand((p) => [
              Text(p.name.trim(), style: tableTextStyle.copyWith(height: 1)),
              const SizedBox(height: 10),
            ]),
        ...model.coupons.expand((c) => [
              Text(c.name.trim(), style: tableTextStyle.copyWith(height: 1)),
              const SizedBox(height: 10),
            ]),
      ],
    );
  }

  Widget _buildQuantityColumn(
      CustomerConsumptionReportModel model, TextStyle tableTextStyle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        Builder(
          builder: (_) {
            final int fiveGallonCount = model.fiveGallonBottle?.totalCount ?? 0;
            final int totalConsumption = model.totalConsumption ?? 0;
            final int displayValue =
                fiveGallonCount > 0 ? fiveGallonCount : totalConsumption;
            if (displayValue <= 0) return const SizedBox();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(displayValue.toString(),
                    style: tableTextStyle.copyWith(height: 1)),
                const SizedBox(height: 10),
              ],
            );
          },
        ),
        if (model.focBottles > 0) ...[
          Text(model.focBottles.toString(),
              style: tableTextStyle.copyWith(height: 1)),
          const SizedBox(height: 10),
        ],
        if (model.mFocBottles > 0) ...[
          Text(model.mFocBottles.toString(),
              style: tableTextStyle.copyWith(height: 1)),
          const SizedBox(height: 10),
        ],
        ...model.products.expand((p) => [
              Text(p.quantity.toString(),
                  style: tableTextStyle.copyWith(height: 1)),
              const SizedBox(height: 10),
            ]),
        ...model.products.where((p) => p.foc > 0).expand((p) => [
              Text(p.foc.toString(), style: tableTextStyle.copyWith(height: 1)),
              const SizedBox(height: 10),
            ]),
        ...model.coupons.expand((c) => [
              Text(c.quantity.toString(),
                  style: tableTextStyle.copyWith(height: 1)),
              const SizedBox(height: 10),
            ]),
      ],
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
                                      'assets/web/arrow-right-double.png',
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
                Expanded(
                  child: Container(
                    child: Consumer<AdminProvider>(
                      builder: (context, adminPro, child) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Wrap(
                                spacing: 12,
                                runSpacing: 12,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Container(
                                    width: width / 7,
                                    decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(
                                        Radius.circular(30.0),
                                      ),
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
                                      controller: adminPro
                                          .customerConsumptionReportSearchQuery,
                                      decoration: InputDecoration(
                                        fillColor: whiteFFFF,
                                        filled: true,
                                        hintText:
                                            'Search Name,ID,Building Name',
                                        prefixIcon: const Padding(
                                          padding: EdgeInsets.only(left: 10.0),
                                          child: Icon(Icons.search),
                                        ),
                                        border: OutlineInputBorder(
                                          borderSide:
                                              const BorderSide(color: grey),
                                          borderRadius:
                                              BorderRadius.circular(30.0),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide:
                                              const BorderSide(color: grey),
                                          borderRadius:
                                              BorderRadius.circular(30.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(30.0),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Consumer<AdminProvider>(
                                    builder: (context, adminPro, _) {
                                      return GestureDetector(
                                        onTap: () async {
                                          adminPro
                                              .selectCustomerReportDateFilter(
                                                  context);
                                        },
                                        child: Container(
                                          width: 220,
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 12,
                                            horizontal: 16,
                                          ),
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
                                                MainAxisAlignment.center,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  adminPro.fromCustomerReportDate !=
                                                              null &&
                                                          adminPro.toCustomerReportDate !=
                                                              null
                                                      ? (DateFormat('dd-MM-yyyy')
                                                                  .format(adminPro
                                                                      .fromCustomerReportDate!) ==
                                                              DateFormat(
                                                                      'dd-MM-yyyy')
                                                                  .format(adminPro
                                                                      .toCustomerReportDate!)
                                                          ? DateFormat(
                                                                  'dd-MM-yyyy')
                                                              .format(adminPro
                                                                  .fromCustomerReportDate!)
                                                          : '${DateFormat('dd-MM-yyyy').format(adminPro.fromCustomerReportDate!)} - ${DateFormat('dd-MM-yyyy').format(adminPro.toCustomerReportDate!)}')
                                                      : 'Select Date Range',
                                                  style: const TextStyle(
                                                    fontSize: 15,
                                                    color: grey5454,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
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
                                    },
                                  ),
                                  Container(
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
                                      options: adminPro.regionListForRepost,
                                      initialValue: adminPro
                                          .selectedRegionForCustomerReport,
                                      onChanged: (region) => adminPro
                                          .onRegionChangedServiceAgreement(
                                              region),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 180,
                                    child: CustomAutocomplete(
                                      key: ValueKey(adminPro
                                          .selectedRegionForCustomerReport),
                                      showTitle: false,
                                      onChanged: (v) {
                                        if (v.isNotEmpty) {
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
                                        }
                                      },
                                      borderRadius: 30,
                                      borderColor: grey9B9B,
                                      showShadow: true,
                                      titleStyle: const TextStyle(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14),
                                    ),
                                  ),
                                  SizedBox(
                                      width: width / 8.7,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.5),
                                              spreadRadius: 1,
                                              blurRadius: 2,
                                              offset: const Offset(0, 1),
                                            ),
                                          ],
                                        ),
                                        child: DropdownServiceAgreement(
                                            options: const [
                                              'Customer Type',
                                              'Residence Customer',
                                              'Corporate customer',
                                              'Watchman',
                                              'Shop',
                                            ],
                                            value: adminPro
                                                .selectedCustomerTypeForReport,
                                            onChanged: (String? selection) {
                                              if (selection != null) {
                                                adminPro
                                                    .setSelecteedCustomerTypeForCustomerReport(
                                                        selection);
                                              }
                                            }),
                                      )),
                                  SizedBox(
                                    width: 180,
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
                                      child: DropdownServiceAgreement(
                                        options: const [
                                          'Staff Type',
                                          'SALES MAN',
                                          'SALES EXECUTIVE',
                                          'DRIVER',
                                        ],
                                        value: adminPro.selectedStaffTypeReport,
                                        onChanged: (String? selection) {
                                          if (selection != null) {
                                            adminPro.setSelectedStaffTypeReport(
                                                selection);
                                            adminPro.updateSelectedValue('');
                                          }
                                        },
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 220,
                                    child: CustomAutocompleteCustomerReport(
                                      initialValue:
                                          adminPro.selectedValueforreport,
                                      options: adminPro
                                          .filterCustomerConsumptionReportList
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
                                  SizedBox(
                                      width: width / 8.7,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.5),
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
                                            value: adminPro
                                                .selectedServiceDayForReport,
                                            onChanged: (String? selection) {
                                              if (selection != null) {
                                                adminPro
                                                    .setSelectedServiceDayForCustomerReport(
                                                        selection);
                                              }
                                            }),
                                      )),
                                  Container(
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
                                      initialValue:
                                          adminPro.selectedProductFilter,
                                      onChanged: (value) =>
                                          adminPro.onPdtChanged(value),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      adminPro.toggleFoc();

                                      adminPro
                                          .fetchInitialCustomerConsumptionReport(
                                        productCategory:
                                            adminPro.selectedProductFilter,
                                        fromPetBottle:
                                            adminPro.isPetBottleFilterClicked
                                                ? "Yes"
                                                : null,
                                        fromPetBottleFoc:
                                            adminPro.isPetBottleFocFilterClicked
                                                ? "All"
                                                : null,
                                        foc: adminPro.selectedFocForReport,
                                        mFoc: adminPro.selectedMFocForReport,
                                        queryText: adminPro
                                            .customerConsumptionReportSearchQuery
                                            .text,
                                        customerTypeQuery: adminPro
                                            .selectedCustomerTypeForReport,
                                        regionQuery: adminPro
                                            .selectedRegionForCustomerReport,
                                        routeQuery:
                                            adminPro.selectedRouteNoForReport,
                                        serviceDay: adminPro
                                            .selectedServiceDayForReport,
                                        fromDate:
                                            adminPro.fromCustomerReportDate,
                                        toDate: adminPro.toCustomerReportDate,
                                        consumptionStatus:
                                            adminPro.showConsumptionStatus,
                                        staffType:
                                            adminPro.selectedStaffTypeReport,
                                        staffName:
                                            adminPro.selectedValueforreport,
                                      );
                                    },
                                    child: Container(
                                      width: 140,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 15,
                                      ),
                                      decoration: BoxDecoration(
                                        color: adminPro.isFocSelected
                                            ? blue3F9D
                                            : whiteFFFF,
                                        borderRadius: BorderRadius.circular(26),
                                        border: Border.all(color: grey9B9B),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.5),
                                            spreadRadius: 1,
                                            blurRadius: 2,
                                            offset: const Offset(0, 1),
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: Text_Widget(
                                          text: 'FOC',
                                          fontSize: 12,
                                          color: adminPro.isFocSelected
                                              ? whiteFFFF
                                              : Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      adminPro.toggleMFoc();

                                      adminPro
                                          .fetchInitialCustomerConsumptionReport(
                                        productCategory:
                                            adminPro.selectedProductFilter,
                                        fromPetBottle:
                                            adminPro.isPetBottleFilterClicked
                                                ? "Yes"
                                                : null,
                                        fromPetBottleFoc:
                                            adminPro.isPetBottleFocFilterClicked
                                                ? "All"
                                                : null,
                                        foc: adminPro.selectedFocForReport,
                                        mFoc: adminPro.selectedMFocForReport,
                                        queryText: adminPro
                                            .customerConsumptionReportSearchQuery
                                            .text,
                                        customerTypeQuery: adminPro
                                            .selectedCustomerTypeForReport,
                                        regionQuery: adminPro
                                            .selectedRegionForCustomerReport,
                                        routeQuery:
                                            adminPro.selectedRouteNoForReport,
                                        serviceDay: adminPro
                                            .selectedServiceDayForReport,
                                        fromDate:
                                            adminPro.fromCustomerReportDate,
                                        toDate: adminPro.toCustomerReportDate,
                                        consumptionStatus:
                                            adminPro.showConsumptionStatus,
                                        staffType:
                                            adminPro.selectedStaffTypeReport,
                                        staffName:
                                            adminPro.selectedValueforreport,
                                      );
                                    },
                                    child: Container(
                                      width: 140,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 15,
                                      ),
                                      decoration: BoxDecoration(
                                        color: adminPro.isMFocSelected
                                            ? blue3F9D
                                            : whiteFFFF,
                                        borderRadius: BorderRadius.circular(26),
                                        border: Border.all(color: grey9B9B),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.5),
                                            spreadRadius: 1,
                                            blurRadius: 2,
                                            offset: const Offset(0, 1),
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: Text_Widget(
                                          text: 'MFOC',
                                          fontSize: 12,
                                          color: adminPro.isMFocSelected
                                              ? whiteFFFF
                                              : Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      adminPro.setPetBottle();
                                      adminPro.fetchInitialCustomerConsumptionReport(
                                          productCategory:
                                              adminPro.selectedProductFilter,
                                          fromPetBottle:
                                              adminPro.isPetBottleFilterClicked
                                                  ? "Yes"
                                                  : null,
                                          fromPetBottleFoc: adminPro
                                                  .isPetBottleFocFilterClicked
                                              ? "All"
                                              : null,
                                          foc: adminPro.selectedFocForReport,
                                          mFoc: adminPro.selectedMFocForReport,
                                          queryText: adminPro
                                              .customerConsumptionReportSearchQuery
                                              .text,
                                          customerTypeQuery: adminPro
                                              .selectedCustomerTypeForReport,
                                          regionQuery: adminPro
                                              .selectedRegionForCustomerReport,
                                          routeQuery:
                                              adminPro.selectedRouteNoForReport,
                                          serviceDay: adminPro
                                              .selectedServiceDayForReport,
                                          fromDate:
                                              adminPro.fromCustomerReportDate,
                                          toDate: adminPro.toCustomerReportDate,
                                          consumptionStatus:
                                              adminPro.showConsumptionStatus,
                                          staffType:
                                              adminPro.selectedStaffTypeReport,
                                          staffName:
                                              adminPro.selectedValueforreport);
                                    },
                                    child: Container(
                                      width: 180,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 15),
                                      decoration: BoxDecoration(
                                        color: adminPro.isPetBottleFilterClicked
                                            ? blue3F9D
                                            : whiteFFFF,
                                        borderRadius: BorderRadius.circular(26),
                                        border: Border.all(color: grey9B9B),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.5),
                                            spreadRadius: 1,
                                            blurRadius: 2,
                                            offset: const Offset(0, 1),
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: Text_Widget(
                                          text: 'Pet bottle customers',
                                          fontSize: 12,
                                          color:
                                              adminPro.isPetBottleFilterClicked
                                                  ? whiteFFFF
                                                  : Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Consumer<AdminProvider>(
                                      builder: (context, adminPro, child) {
                                    return GestureDetector(
                                      onTap: () {
                                        adminPro.setPetBottleFoc();
                                        adminPro.fetchInitialCustomerConsumptionReport(
                                            productCategory:
                                                adminPro.selectedProductFilter,
                                            fromPetBottle:
                                                adminPro.isPetBottleFilterClicked
                                                    ? "Yes"
                                                    : null,
                                            fromPetBottleFoc: adminPro
                                                    .isPetBottleFocFilterClicked
                                                ? "All"
                                                : null,
                                            foc: adminPro.selectedFocForReport,
                                            mFoc:
                                                adminPro.selectedMFocForReport,
                                            queryText: adminPro
                                                .customerConsumptionReportSearchQuery
                                                .text,
                                            customerTypeQuery: adminPro
                                                .selectedCustomerTypeForReport,
                                            regionQuery: adminPro
                                                .selectedRegionForCustomerReport,
                                            routeQuery: adminPro
                                                .selectedRouteNoForReport,
                                            serviceDay: adminPro
                                                .selectedServiceDayForReport,
                                            fromDate:
                                                adminPro.fromCustomerReportDate,
                                            toDate:
                                                adminPro.toCustomerReportDate,
                                            consumptionStatus:
                                                adminPro.showConsumptionStatus,
                                            staffType: adminPro
                                                .selectedStaffTypeReport,
                                            staffName: adminPro
                                                .selectedValueforreport);
                                      },
                                      child: Container(
                                        width: 180,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 15),
                                        decoration: BoxDecoration(
                                          color: adminPro
                                                  .isPetBottleFocFilterClicked
                                              ? blue3F9D
                                              : whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(26),
                                          border: Border.all(color: grey9B9B),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.5),
                                              spreadRadius: 1,
                                              blurRadius: 2,
                                              offset: const Offset(0, 1),
                                            ),
                                          ],
                                        ),
                                        child: Center(
                                          child: Text_Widget(
                                            text: 'Pet bottle foc',
                                            fontSize: 12,
                                            color: adminPro
                                                    .isPetBottleFocFilterClicked
                                                ? whiteFFFF
                                                : Colors.black,
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                                  Consumer<AdminProvider>(
                                      builder: (context, adPro, _) {
                                    return InkWell(
                                      onTap: () {
                                        adPro.fetchInitialCustomerConsumptionReport(
                                            fromPetBottleFoc: adminPro
                                                    .isPetBottleFocFilterClicked
                                                ? "All"
                                                : null,
                                            productCategory:
                                                adPro.selectedProductFilter,
                                            fromPetBottle:
                                                adminPro.isPetBottleFilterClicked
                                                    ? "Yes"
                                                    : null,
                                            foc: adPro.selectedFocForReport,
                                            mFoc: adPro.selectedMFocForReport,
                                            queryText: adPro
                                                .customerConsumptionReportSearchQuery
                                                .text,
                                            customerTypeQuery: adPro
                                                .selectedCustomerTypeForReport,
                                            regionQuery: adPro
                                                .selectedRegionForCustomerReport,
                                            routeQuery:
                                                adPro.selectedRouteNoForReport,
                                            serviceDay: adPro
                                                .selectedServiceDayForReport,
                                            fromDate:
                                                adPro.fromCustomerReportDate,
                                            toDate: adPro.toCustomerReportDate,
                                            consumptionStatus:
                                                adPro.showConsumptionStatus,
                                            staffType:
                                                adPro.selectedStaffTypeReport,
                                            staffName:
                                                adPro.selectedValueforreport);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12, horizontal: 15),
                                        decoration: BoxDecoration(
                                            color: blue3F9D,
                                            borderRadius:
                                                BorderRadius.circular(27)),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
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
                                  Consumer<AdminProvider>(
                                      builder: (context, adPro, _) {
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
                                  Consumer<AdminProvider>(
                                      builder: (context, adminPro, _) {
                                    if (adminPro.isDownlodeCunsumptionExcel) {
                                      return const SizedBox(
                                        height: 50,
                                        width: 50,
                                        child: Center(
                                            child: Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: 12, horizontal: 12),
                                          child: CircularProgressIndicator(
                                            strokeWidth: 0.7,
                                          ),
                                        )),
                                      );
                                    }
                                    return InkWell(
                                      onTap: () {
                                        if (adminPro
                                            .filterCustomerConsumptionReportList
                                            .isNotEmpty) {
                                          adminPro
                                              .downloadFilteredCustomerConsumptionReportModelReportAsExcelApi();
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12, horizontal: 12),
                                        decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius:
                                                BorderRadius.circular(30),
                                            border:
                                                Border.all(color: blue3F9D)),
                                        child: Image.asset(
                                          'assets/icons/excel.png',
                                          scale: 4,
                                          color: blue3F9D,
                                        ),
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            // Data Table
                            Expanded(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                child: _buildDataTable(
                                    headingsForCustomerConsumption,
                                    adminPro
                                        .filterCustomerConsumptionReportList,
                                    context),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
                Consumer<AdminProvider>(builder: (context, va, child) {
                  return Padding(
                      padding: const EdgeInsets.all(16),
                      child:
                          // va.isLoadingCustomerConsumptionReport
                          //     ? const SizedBox(
                          //         width: 24,
                          //         height: 24,
                          //         child: Center(
                          //           child: CircularProgressIndicator(
                          //             color: blue0DED,
                          //           ),
                          //         ),
                          //       )
                          //     :
                          va.filterCustomerConsumptionReportList.isNotEmpty
                              ? const Align(
                                  child: Center(
                                      child: PaginationConsumptionWidget()))
                              : const SizedBox());
                }),
              ],
            );
          },
        ),
      ),
    );
  }
}

class PaginationConsumptionWidget extends StatelessWidget {
  const PaginationConsumptionWidget({super.key});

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
                fromPetBottle: provider.isPetBottleFilterClicked ? "Yes" : null,
                fromPetBottleFoc:
                    provider.isPetBottleFocFilterClicked ? "All" : null,
                customerTypeQuery: provider.selectedCustomerTypeForReport,
                queryText: provider.customerConsumptionReportSearchQuery.text,
                regionQuery: provider.selectedRegionForCustomerReport,
                routeQuery: provider.selectedRouteNoForReport,
                serviceDay: provider.selectedServiceDayForReport,
                productCategory: provider.selectedProductFilter,
                foc: provider.selectedFocForReport,
                mFoc: provider.selectedMFocForReport,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
                consumptionStatus: provider.showConsumptionStatus,
                staffType: provider.selectedStaffTypeReport,
                staffName: provider.selectedValueforreport);
          },
          onPreviousPage: () {
            provider.fetchCustomerConsumptionReportAtPage(
                provider.customerConsumptionReportCurrentPageIndex - 1,
                fromPetBottle: provider.isPetBottleFilterClicked ? "Yes" : null,
                fromPetBottleFoc:
                    provider.isPetBottleFocFilterClicked ? "All" : null,
                customerTypeQuery: provider.selectedCustomerTypeForReport,
                queryText: provider.customerConsumptionReportSearchQuery.text,
                regionQuery: provider.selectedRegionForCustomerReport,
                routeQuery: provider.selectedRouteNoForReport,
                serviceDay: provider.selectedServiceDayForReport,
                productCategory: provider.selectedProductFilter,
                foc: provider.selectedFocForReport,
                mFoc: provider.selectedMFocForReport,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
                consumptionStatus: provider.showConsumptionStatus,
                staffType: provider.selectedStaffTypeReport,
                staffName: provider.selectedValueforreport);
          },
          onNextPage: (callType) {
            provider.fetchCustomerConsumptionReportAtPage(
                provider.customerConsumptionReportCurrentPageIndex + 1,
                fromPetBottle: provider.isPetBottleFilterClicked ? "Yes" : null,
                fromPetBottleFoc:
                    provider.isPetBottleFocFilterClicked ? "All" : null,
                customerTypeQuery: provider.selectedCustomerTypeForReport,
                queryText: provider.customerConsumptionReportSearchQuery.text,
                regionQuery: provider.selectedRegionForCustomerReport,
                routeQuery: provider.selectedRouteNoForReport,
                serviceDay: provider.selectedServiceDayForReport,
                productCategory: provider.selectedProductFilter,
                foc: provider.selectedFocForReport,
                mFoc: provider.selectedMFocForReport,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
                consumptionStatus: provider.showConsumptionStatus,
                staffType: provider.selectedStaffTypeReport,
                staffName: provider.selectedValueforreport);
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
