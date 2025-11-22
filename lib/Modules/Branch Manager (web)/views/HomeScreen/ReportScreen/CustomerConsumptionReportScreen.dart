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

import '../../../../Customer Care (Web)/modalClass/modals.dart';
import '../../../Providers/branch_manager_provider.dart';



class CustomerConsumptionReportScreenBM extends StatelessWidget {
  CustomerConsumptionReportScreenBM({super.key});

  List<String> headingsForCustomerConsumption = [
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
    'Active Date'
  ];

  Widget _buildDataTable(
      List<String> columns, List<CustomerConsumptionReportModel> rows, BuildContext context) {
    final paginationProvider = Provider.of<PaginationProvider>(context);
    final adminPro = Provider.of<BranchManagerProvider>(context);
    final paginatedRows = paginationProvider.getPaginatedData(rows);

    final startIndex =
        (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;
    final DateFormat fmt = DateFormat('dd/MM/yyyy');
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
                const DataColumn(
                  label: Text(
                    'SL',
                    style: TextStyle(
                        color: black1111,
                        fontSize: 14,
                        fontWeight: FontWeight.w600),
                  ),
                ),
                ...columns.map((column) => DataColumn(
                  label: Text(
                    column,
                    style: const TextStyle(
                        color: black1111,
                        fontSize: 14,
                        fontWeight: FontWeight.w600),
                  ),
                )),
              ],
              rows: List.generate(
                paginatedRows.length,
                    (index) {
                  final model = paginatedRows[index];
                  return DataRow(
                    color: MaterialStateProperty.all(
                      index.isEven ? Colors.white : whiteF5F5,
                    ),
                    cells: [
                      // SL number
                      DataCell(Text(
                        '${startIndex + index + 1}',
                        style: const TextStyle(
                            color: Color(0xFF545454),
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      )),
                      DataCell(Text(model.region)),
                      DataCell(Text(model.route)),
                      DataCell(Text(model.totalConsumption.toString())),
                      DataCell(Text(model.customerType)),
                      DataCell(Text(model.customerName)),
                      DataCell(Text(model.customerID)),
                      DataCell(Text(model.customerPhone)),
                      DataCell(Text(model.serviceDay)),
                      DataCell(Text(model.dsrBottles.toString())),
                      DataCell(Text(model.buildingName)),
                      DataCell(Text(model.buildingNumber)),
                      DataCell(Text(model.floor)),
                      DataCell(Text(model.roomNumber)),
                      DataCell(Text(formatDate(model.activeDate,fmt))),
                    ].map((cell) => DataCell(
                      Text(
                        (cell.child as Text).data ?? '',
                        style: const TextStyle(
                            color: Color(0xFF545454),
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                    )).toList(),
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
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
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
                      Consumer<BranchManagerProvider>(
                          builder: (context,adPro,_) {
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
                                controller: adPro.customerConsumptionReportSearchQuery,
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
                          }
                      ),
                      sizedBoxWT10,
                      Expanded(
                        flex: 14,
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Consumer<BranchManagerProvider>(
                                  builder: (context,adPro,_) {
                                    return InkWell(
                                      onTap: () {
                                        adPro.selectFromDateCustomerReport(context);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12),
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
                                                  ? DateFormat('dd-MM-yyyy').format(adPro.fromCustomerReportDate!)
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
                                  }
                              ),
                            ),
                            const SizedBox(width: 16.0),
                            Consumer<BranchManagerProvider>(
                                builder: (context,adPro,_) {
                                  return  Expanded(
                                    flex: 1,
                                    child: InkWell(
                                      onTap: () {
                                        adPro.selectToDateCustomerReport(context);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12),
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
                                                  ? DateFormat('dd-MM-yyyy').format(adPro.toCustomerReportDate!)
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
                                  );
                                }
                            ),
                            const SizedBox(width: 16.0),
                            Expanded(
                                flex: 1,
                                child:  Consumer<BranchManagerProvider>(
                                    builder: (context,adminPro,_) {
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
                                        child:  DropdownButtonExample(
                                          options: adminPro.regionListForRepost,
                                          initialValue: adminPro.selectedRegionForCustomerReport,
                                          onChanged: (region) => adminPro.onRegionChangedServiceAgreement(region),
                                        ),
                                      );
                                    }
                                )),
                            const SizedBox(width: 16.0),
                            Expanded(
                                flex: 1,
                                child:  Consumer<BranchManagerProvider>(
                                    builder: (context,adminPro,_) {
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
                                            key: ValueKey(
                                                adminPro.selectedRegionForCustomerReport),
                                            showTitle: false,
                                            onChanged: (v){
                                              if(v!=null||v.isNotEmpty){
                                                adminPro. setSelectedRouteForCustomerReport(v);
                                              }else{

                                                adminPro. setSelectedRouteForCustomerReport('Route');
                                              }
                                            },
                                            title: "",
                                            hintText: "Routes",
                                            hintTextSize: 14,
                                            hintTextColor: black1111,
                                            options: adminPro.getRoutesByRegion(
                                                context,
                                                adminPro.selectedRegionForCustomerReport),
                                            onSelected: (String? selection) {
                                              if (selection != null) {
                                                adminPro.setSelectedRouteForCustomerReport(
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
                                                fontSize: 14
                                            ),
                                          )
                                      );
                                    }
                                )),
                          ],
                        ),
                      ),

                      const SizedBox(width: 10.0),
                      // Expanded(flex: 2, child: SizedBox()),
                      Row(
                        children: [
                          Consumer<BranchManagerProvider>(
                              builder: (context,adPro,_) {
                                return InkWell(
                                  onTap: (){
                                    adPro.fetchInitialCustomerConsumptionReport(
                                        queryText: adPro.customerConsumptionReportSearchQuery.text,
                                        customerTypeQuery:adPro.selectedCustomerTypeForReport,
                                        regionQuery: adPro.selectedRegionForCustomerReport,
                                        routeQuery: adPro.selectedRouteNoForReport,
                                        serviceDay: adPro.selectedServiceDayForReport,
                                        fromDate: adPro.fromCustomerReportDate,
                                        toDate: adPro.toCustomerReportDate,
                                        consumptionStatus: adPro.showConsumptionStatus
                                    );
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
                              }
                          ),
                          const SizedBox(width: 10.0),
                          Consumer<BranchManagerProvider>(
                              builder: (context,adPro,_) {
                                return InkWell(
                                  onTap: (){
                                    adPro.clearCustomerConsumptionReportModelReports();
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
                              }
                          ),
                        ],
                      ),
                      sizedBoxWT10,
                      Consumer<BranchManagerProvider>(
                          builder: (context,adminPro,_) {
                            return InkWell(
                              onTap: (){
                                if(adminPro.filterCustomerConsumptionReportList.isNotEmpty) {
                                  adminPro.downloadFilteredCustomerConsumptionReportModelReportAsExcel();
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
                          }
                      ),
                    ],
                  ),
                ),
                sizedBoxHT10,

                Padding(
                  padding: const EdgeInsets.only(
                      left: 16.0, bottom: 16.0, right: 16.0),
                  child: Row(
                    children: [
                      Consumer<BranchManagerProvider>(
                          builder: (context,adPro,_) {
                            return SizedBox(
                                width: width/8.7,
                                child: InkWell(
                                  onTap: () {
                                    adPro.setLowConsumptionButtonClicked();
                                  },
                                  child: Container(
                                      height: 50,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            color: adPro.showConsumptionStatus ==
                                                true
                                                ? blue8ED0
                                                : transparent),
                                        color: whiteF7F7,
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
                                      child: Center(
                                        child: Text_Widget(
                                          text: 'Low Consumption',
                                          fontSize: 12,
                                          color:
                                          adPro.showConsumptionStatus == true
                                              ? blue8ED0
                                              : grey5454,
                                        ),
                                      )),
                                ));
                          }
                      ),
                      sizedBoxWT10,
                      SizedBox(
                          width: width/8.7,
                          child:  Consumer<BranchManagerProvider>(
                              builder: (context,adminPro,_) {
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
                                  child:  DropdownServiceAgreement(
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
                                          adminPro.setSelecteedCustomerTypeForCustomerReport(
                                              selection);
                                        }}
                                  ),
                                );
                              }
                          )),
                      sizedBoxWT10,
                      SizedBox(
                          width: width/8.7,
                          child:  Consumer<BranchManagerProvider>(
                              builder: (context,adminPro,_) {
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
                                          adminPro.setSelectedServiceDayForCustomerReport(
                                              selection);
                                        }
                                      }
                                  ),
                                );
                              }
                          )),
                    ],
                  ),
                ),

                // Data Table
                Expanded(
                  child: SingleChildScrollView(
                    child: Container(
                      child: Consumer<BranchManagerProvider>(
                          builder: (context,adPro,_) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: _buildDataTable(headingsForCustomerConsumption, adPro.filterCustomerConsumptionReportList, context),
                            );
                          }
                      ),
                    ),
                  ),
                ),

                Center(
                  child: Consumer<BranchManagerProvider>(
                      builder: (context,adPro,_) {
                        return adPro.filterCustomerConsumptionReportList.isNotEmpty?
                        Padding(
                          padding: EdgeInsets.only(top: 10),
                          child: paginationWidget(),
                        ):SizedBox();
                      }
                  ),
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
    return Consumer<BranchManagerProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.customerConsumptionReportDocCount,
          pageSize: provider.customerConsumptionReportPageSize,
          currentPageIndex: provider.customerConsumptionReportCurrentPageIndex,
          isLoading: provider.isLoadingCustomerConsumptionReport,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchCustomerConsumptionReportAtPage(
                pageIndex,
                customerTypeQuery:provider.selectedCustomerTypeForReport,
                queryText: provider.customerConsumptionReportSearchQuery.text,
                regionQuery: provider.selectedRegionForCustomerReport,
                routeQuery: provider.selectedRouteNoForReport,
                serviceDay: provider.selectedServiceDayForReport,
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
                customerTypeQuery:provider.selectedCustomerTypeForReport,
                queryText: provider.customerConsumptionReportSearchQuery.text,
                regionQuery: provider.selectedRegionForCustomerReport,
                routeQuery: provider.selectedRouteNoForReport,
                serviceDay: provider.selectedServiceDayForReport,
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
                customerTypeQuery:provider.selectedCustomerTypeForReport,
                queryText: provider.customerConsumptionReportSearchQuery.text,
                regionQuery: provider.selectedRegionForCustomerReport,
                routeQuery: provider.selectedRouteNoForReport,
                serviceDay: provider.selectedServiceDayForReport,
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
