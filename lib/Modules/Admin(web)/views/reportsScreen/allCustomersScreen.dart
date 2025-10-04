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

import '../../controllers/admin_controllers.dart';
import '../../models/adminModels.dart';

class AllCustomersScreen extends StatelessWidget {
  AllCustomersScreen({super.key});

  // List<String> generateRoutes() {
  //   return List.generate(
  //     55,
  //     (index) => 'Route-${101 + index}',
  //   );
  // }

  List<String> headingsForCustomerConsumption = [
    'SL',
    'Region',
    'Route',
    'Customer Type',
    'Customer Name',
    'Customer ID',
    'Phone Number',
    'Service Day',
    'DSR Bottles',
    'Address',
    'Building Name',
    'Building Number',
    'Floor',
    'Room Number',
    'Sales Executive',
    'Active Date',
    'Deposit Gallon Bottle',
    'Facility Gallon Bottle',

    'Facility Hot & Cool Dispenser',

  ];


  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {


      if (rows.isEmpty) {
        return SizedBox(
          width: double.infinity,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                'No Data Found',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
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
                rows.length,
                (index) => DataRow(
                  color: MaterialStateProperty.all(
                    index.isEven ? Colors.white : whiteF5F5,
                  ),
                  cells: [

                    ...rows[index].map((cell) => DataCell(Text(
                          cell,
                          style: const TextStyle(
                              color: Color(0xFF545454),
                              fontSize: 14,
                              fontWeight: FontWeight.w600),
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
    final sidebarProvider = Provider.of<DashboardScreenProviderForAdmin>(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: SingleChildScrollView(
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: Consumer2<AdminWebProvider,AdminProvider>(
            builder: (context, filterProvider,adminPro, child) {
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
                            : SizedBox(),
                        SizedBox(width: 16),
                        Text_Widget(
                          text: "All Customers Report",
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
                        Container(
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
                          child:  TextField(
                            controller: adminPro.searchControllerforCustomerReport,
                            // onChanged: (val) {
                            //   adminPro.searchCustomerReport(val);
                            // },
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
                        ),
                        sizedBoxWT10,
                        Expanded(
                          flex: 14,
                          child: Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: InkWell(
                                  onTap: () {
                                    adminPro.selectFromDateCustomerReport(context);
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
                                          adminPro.fromCustomerReportDate != null
                                              ? DateFormat('dd-MM-yyyy').format(adminPro.fromCustomerReportDate!)
                                              : 'Select Date',
                                          style: const TextStyle(
                                            fontSize: 15,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(width: 5),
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
                                    adminPro.selectToDateCustomerReport(context);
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
                                          adminPro.toCustomerReportDate != null
                                              ? DateFormat('dd-MM-yyyy').format(adminPro.toCustomerReportDate!)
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
                                      initialValue: adminPro.selectedRegionForCustomerReport,
                                      onChanged: (region) => adminPro.onRegionChanged(region),
                                    ),
                                  )),
                              SizedBox(width: 16.0),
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
                                      onChanged: (v){
                                        if(v!=null||v.isNotEmpty){
                                          adminPro. setSelectedRouteForCustomerReport(v);
                                        }else{

                                          adminPro. setSelectedRouteForCustomerReport('Route');
                                        }
                                      },
                                      title: "",
                                      hintText: "Routes",
                                      hintTextSize: 16,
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
                                    )
                                  )),
                            ],
                          ),
                        ),

                        SizedBox(width: 10.0),
                        // Expanded(flex: 2, child: SizedBox()),
                        Row(
                          children: [
                            Consumer<AdminProvider>(
                              builder: (context1,adminPro,child) {
                                return InkWell(
                                  onTap: (){
                                    adminPro.fetchInitialCustomersReport(

                                      salesExecutiveQuery: adminPro.selectedValueforreport,
                                     routeNumber: adminPro.selectedRouteNoForReport,
                                      customerTypeQuery: adminPro.selectedCustomerTypeForReport,
                                      serviceDayQuery: adminPro.selectedServiceDayForReport,
                                      regionQuery: adminPro.selectedRegionForCustomerReport,
                                      queryText: adminPro.searchControllerforCustomerReport.text,
                                      fromDate:adminPro.fromCustomerReportDate,
                                      toDate:adminPro.toCustomerReportDate,
                                      dsrBottlesQuery:adminPro.dsrbottlecontroller.text,

                                    );
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 12, horizontal: 15),
                                    decoration: BoxDecoration(
                                        color: blue3F9D,
                                        borderRadius: BorderRadius.circular(27)),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.search,
                                          color: whiteFFFF,
                                        ),
                                        sizedBoxWT5,
                                        Text_Widget(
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
                            InkWell(
                              onTap: (){
                                adminPro.refreshCustomerReport(context);
                              },
                              child: Container(
                                  height: 50,
                                  width: 50,
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: grey),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.replay,
                                      size: 30,
                                      color: black0000,
                                    ),
                                  )),
                            ),
                          ],
                        ),
                        sizedBoxWT10,
                        InkWell(
                          onTap: (){
                            adminPro.downloadFilteredCustomerReportAsExcel();
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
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
                        ),
                      ],
                    ),
                  ),
                  sizedBoxHT10,

                  Padding(
                    padding: const EdgeInsets.only(
                        left: 16.0, bottom: 16.0, right: 16.0),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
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
                            child: DropdownButtonExample(
                              options: [
                                'Customer Type',
                                'Residency Customer',
                                'Corporate Customer',
                                'Watchman',
                                'shop',
                              ],
                              initialValue: 'Customer Type',
                        onChanged: (String? selection) {
                     if (selection != null) {
                           adminPro.setSelecteedCustomerTypeForCustomerReport(
                            selection);
                          print('Selected type: $selection');
                           }}
                            ),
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
                            child: DropdownNewButtonExample(
                              options: const [
                                'Service Day',
                                'Monday',
                                'Tuesday',
                                'Wednesday',
                                'Thursday',
                                'Saturday',
                                'Sunday',
                              ],
                              initialValue: 'Service Day',
                              onChanged: (String? selection) {
                                 if (selection != null) {
                          adminPro.setSelectedServiceDayForCustomerReport(
                            selection);
                                    print('Selected Route: $selection');
                                }
                              }
                            ),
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
                            child: DropdownButtonExample(
                              options: [
                                'Active',
                                'Inactive',
                                'Re Active',
                              ],
                              initialValue: 'Active',
                                onChanged: (String? selection) {
                                  if (selection != null) {
                                    adminPro.setSelectedCustomerStatusForReport(
                                        selection);
                                    print('Selected type: $selection');
                                  }}
                            ),
                          ),
                          sizedBoxWT10,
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
                                child: DropdownButtonReportExample(
                               initialValue: 'Sales Executive',
                                ),
                              );
                            }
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
                            child: TextField(
                               controller: adminPro.dsrbottlecontroller,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly
                              ],
                              maxLength: 6,
                              decoration: InputDecoration(
                                fillColor: whiteFFFF,
                                filled: true,
                                hintText: 'DSR Bottles',
                                counterText: '',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30.0),
                                  borderSide: BorderSide(color: Colors.grey),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30.0),
                                  borderSide: BorderSide(color: Colors.grey),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30.0),
                                  borderSide: BorderSide(color: Colors.grey),
                                ),
                              ),
                              keyboardType: TextInputType.phone,
                            ),
                          ),
                          sizedBoxWT10,
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        _buildDataTable(headingsForCustomerConsumption,
                            convertCustomerReportToRows(adminPro.filterCustomersReportList), context),
              Consumer<AdminProvider>(
                builder: (context,va,child) {
                  return Padding(
                  padding: const EdgeInsets.all(16),
                  child:  va.isLoadingCustomers?const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(color: blue0DED,
                      // constraints: BoxConstraints(minHeight: 24,minWidth: 24),
                    ),
                  )
                      :PaginationCustomerWidget()
                  );
                }
              ),
                      ],
                    ),
                  ),
                  // Consumer<AdminProvider>(
                  //   builder: (context, va, _) {
                  //     if(        va.customersDocCount <=0){
                  //       return SizedBox();
                  //     }
                  //     int totalPages = (va.customersDocCount / va.customersPageSize).ceil();
                  //     int startPage = (va.customersCurrentPageIndex - 4).clamp(1, totalPages);
                  //     int endPage = (startPage + 9).clamp(startPage, totalPages);
                  //
                  //     return Container(
                  //       height:100,
                  //       padding: EdgeInsets.only(left: width / 185),
                  //       decoration: BoxDecoration(
                  //         color: clwhite,
                  //         boxShadow: [
                  //           BoxShadow(
                  //             color: Colors.black.withOpacity(0.2),
                  //             offset: const Offset(0, -4),
                  //             blurRadius: 10,
                  //             spreadRadius: 2,
                  //           ),
                  //         ],
                  //       ),
                  //       child: Row(
                  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //         children: [
                  //           SizedBox(width: width / 10),
                  //           Row(
                  //             children: [
                  //               SizedBox(
                  //                 height: width / 50,
                  //                 width: width / 50,
                  //                 child: ElevatedButton(
                  //                   onPressed: va.isLoadingSubscribers ||
                  //                       va.subscriberCurrentPageIndex <= 0
                  //                       ? null
                  //                       : () => va.fetchSubscriberReportsAtPage(
                  //                       va.subscriberCurrentPageIndex - 1),
                  //                   style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
                  //                   child: Icon(
                  //                     Icons.arrow_back_ios_new_rounded,
                  //                     color: clblack,
                  //                     size: width / 142.51,
                  //                   ),
                  //                 ),
                  //               ),
                  //               const SizedBox(width: 10),
                  //               if (va.isLoadingSubscribers)
                  //                 const Padding(
                  //                   padding: EdgeInsets.symmetric(horizontal: 20),
                  //                   child: SizedBox(
                  //                     width: 25,
                  //                     height: 25,
                  //                     child: CircularProgressIndicator(),
                  //                   ),
                  //                 )
                  //               else
                  //                 Row(
                  //                   children: [
                  //                     for (int i = startPage; i <= endPage; i++)
                  //                       InkWell(
                  //                         onTap: () => va.fetchSubscriberReportsAtPage(i - 1),
                  //                         child: Container(
                  //                           margin: EdgeInsets.symmetric(horizontal: width / 350),
                  //                           padding: EdgeInsets.all(width / 220),
                  //                           decoration: BoxDecoration(
                  //                             border: Border.all(
                  //                               strokeAlign: 0.5,
                  //                               color: va.subscriberCurrentPageIndex + 1 == i
                  //                                   ? cl808080
                  //                                   : Colors.transparent,
                  //                               width: 0.5,
                  //                             ),
                  //                             borderRadius: BorderRadius.circular(5.0),
                  //                           ),
                  //                           child: Text(
                  //                             '$i',
                  //                             style: TextStyle(
                  //                               color: va.subscriberCurrentPageIndex + 1 == i
                  //                                   ? clblack
                  //                                   : cl808080,
                  //                               fontSize: width / 125,
                  //                               fontWeight: FontWeight.bold,
                  //                             ),
                  //                           ),
                  //                         ),
                  //                       ),
                  //                   ],
                  //                 ),
                  //               const SizedBox(width: 10),
                  //               SizedBox(
                  //                 height: width / 50,
                  //                 width: width / 50,
                  //                 child: ElevatedButton(
                  //                   onPressed: va.isLoadingSubscribers ||
                  //                       (va.subscriberCurrentPageIndex + 1) >= totalPages
                  //                       ? null
                  //                       : () => va.fetchSubscriberReportsAtPage(
                  //                       va.subscriberCurrentPageIndex + 1),
                  //                   style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
                  //                   child: Icon(
                  //                     Icons.arrow_forward_ios_rounded,
                  //                     color: clblack,
                  //                     size: width / 142.51,
                  //                   ),
                  //                 ),
                  //               ),
                  //             ],
                  //           ),
                  //           SizedBox(width: width / 10),
                  //         ],
                  //       ),
                  //     );
                  //   },
                  // ),

                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDateField(String label, bool isFromDate, BuildContext context) {
    return GestureDetector(
      onTap: () async {
        DateTime? selectedDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );

        if (selectedDate != null) {
          final dateProvider =
              Provider.of<AdminWebProvider>(context, listen: false);
          if (isFromDate) {
            dateProvider.setFromDate(selectedDate);
          } else {
            dateProvider.setToDate(selectedDate);
          }
        }
      },
      child: Consumer<AdminWebProvider>(
        builder: (context, dateProvider, child) {
          String displayText = label;
          final dateFormatter = DateFormat('MM/dd/yyyy');
          if (isFromDate && dateProvider.fromDate != null) {
            displayText = dateFormatter.format(dateProvider.fromDate!);
          } else if (!isFromDate && dateProvider.toDate != null) {
            displayText = dateFormatter.format(dateProvider.toDate!);
          }

          return Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(40, 12, 12, 12),
                  child: Text(
                    displayText,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                    ),
                  ),
                ),
                const Positioned(
                  left: 12,
                  top: 12,
                  child: Icon(Icons.calendar_month_outlined,
                      size: 20, color: Colors.black),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDropdown(String hint) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          hint: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              hint,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
          ),
          items: [],
          onChanged: (value) {},
          isExpanded: true,
          icon: const Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
          ),
        ),
      ),
    );
  }

  Widget _buildBalanceCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: blueEDFF,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: wt600,
                  color: black1111,
                ),
              )),
          sizedBoxHT3,
          Text(value,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: wt600,
                  color: black2129,
                ),
              )),
        ],
      ),
    );
  }
}
List<List<String>> convertCustomerReportToRows(List<CustomerReportModel> reports,) {

  return reports.map((report) {
    return [
      report.serialNo?.toString() ?? '-',
      report.region,
      report.route,
      report.customerCategory,
      report.customerName,
      report.customerId,
      report.customerPhone,
      report.serviceDay,
      report.dsrBottles.toString(),
      report.location,
      report.buildingName,
      report.buildingNumber,
      report.floor,
      report.roomNumber,
      report.salesexecutive,
      report.followUpDate != null
          ? DateFormat('dd-MM-yyyy').format(report.followUpDate!)
          : '-',
      report.depositCount.toString(),
      report.facilityCount.toString(),
      report.hotAndCoolDispenserCount.toString()
    ];
  }).toList();
}

Widget _buildPagination(double width, double height) {
  return Consumer<AdminProvider>(
    builder: (context, va, _) {
      if (va.customersDocCount <= 0) return const SizedBox();

      int totalPages = va.customersTotalPages;
      int currentPage = va.customersCurrentPageIndex + 1;
      int startPage = (currentPage - 2).clamp(1, totalPages);
      int endPage = (currentPage + 2).clamp(1, totalPages);

      return Container(
        height: height / 17,
        padding: EdgeInsets.symmetric(horizontal: width / 185, vertical: 8),
        decoration: BoxDecoration(
          color: clFFFFFF,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              offset: const Offset(0, -4),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Previous Page
            IconButton(
              icon: Icon(
                Icons.chevron_left,
                color: currentPage > 1 ? cl000000 : Colors.grey,
              ),
              onPressed: va.isLoadingCustomers || currentPage <= 1
                  ? null
                  : () => va.fetchCustomersReportAtPage(
                currentPage - 2,
                routeNumber: va.selectedRouteNoForReport,
                serviceDayQuery: va.selectedServiceDayForReport,
                regionQuery: va.selectedRegionForCustomerReport,
                dsrBottlesQuery:va.dsrbottlecontroller.text,
                queryText: va.searchControllerforCustomerReport.text,
                fromDate:  va.fromCustomerReportDate,
                toDate:  va.toCustomerReportDate,
              ),
            ),

            // First page
            if (totalPages > 0)
              _subscriberPageButton(1, currentPage, va, width),

            // Ellipsis before
            if (currentPage > 4)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Text('...', style: TextStyle(color: Colors.grey)),
              ),

            // Pages around current
            for (int i = startPage; i <= endPage; i++)
              if (i != 1 && i != totalPages)
                _subscriberPageButton(i, currentPage, va, width),

            // Ellipsis after
            if (currentPage < totalPages - 3)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Text('...', style: TextStyle(color: Colors.grey)),
              ),

            // // Last page
            // if (totalPages > 1)
            //   _subscriberPageButton(totalPages, currentPage, va, width),

            // Next Page
            IconButton(
              icon: Icon(
                Icons.chevron_right,
                color: currentPage < totalPages ? cl000000 : Colors.grey,
              ),
              onPressed: va.isLoadingCustomers || currentPage >= totalPages
                  ? null
                  : () => va.fetchCustomersReportAtPage(
                currentPage,
                routeNumber: va.selectedRouteNoForReport,
                serviceDayQuery: va.selectedServiceDayForReport,
                regionQuery: va.selectedRegionForCustomerReport,
                dsrBottlesQuery:va.dsrbottlecontroller.text,
                queryText: va.searchControllerforCustomerReport.text,
                fromDate:  va.fromCustomerReportDate,
                toDate:  va.toCustomerReportDate,),
            ),
          ],
        ),
      );
    },
  );
}


// Page Button Widget
Widget _subscriberPageButton(int page, int currentPage, AdminProvider va, double width) {
  bool isCurrent = page == currentPage;
  return InkWell(
    onTap: va.isLoadingCustomers
        ? null
        : () => va.fetchCustomersReportAtPage(
      page - 1,
      routeNumber: va.selectedRouteNoForReport,
      serviceDayQuery: va.selectedServiceDayForReport,
      regionQuery: va.selectedRegionForCustomerReport,
      dsrBottlesQuery:va.dsrbottlecontroller.text,
      queryText: va.searchControllerforCustomerReport.text,
      fromDate:  va.fromCustomerReportDate,
      toDate:  va.toCustomerReportDate,
    ),
    child: Container(
      margin: EdgeInsets.symmetric(horizontal: width / 350),
      padding: EdgeInsets.all(width / 220),
      decoration: BoxDecoration(
        border: Border.all(
          color: isCurrent ? clr818181 : Colors.transparent,
          width: 0.5,
        ),
        borderRadius: BorderRadius.circular(5.0),
      ),
      child: Text(
        '$page',
        style: TextStyle(
          color: isCurrent ? cl000000 : clr818181,
          fontSize: width / 125,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}

// class DropdownNewButtonExample extends StatefulWidget {
//   final List<String> options;
//   final String initialValue;
//   final ValueChanged<String?> onChanged;
//
//   const DropdownNewButtonExample({
//     Key? key,
//     required this.options,
//     required this.initialValue,
//     required this.onChanged,
//   }) : super(key: key);
//
//   @override
//   State<DropdownNewButtonExample> createState() => _DropdownNewButtonExampleState();
// }
//
// class _DropdownNewButtonExampleState extends State<DropdownNewButtonExample> {
//   late String selectedValue;
//
//   @override
//   void initState() {
//     super.initState();
//     selectedValue = widget.initialValue;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return DropdownButton<String>(
//       value: selectedValue,
//       items: widget.options.map((String option) {
//         return DropdownMenuItem<String>(
//           value: option,
//           child: Text(option),
//         );
//       }).toList(),
//       onChanged: (String? newValue) {
//         if (newValue != null) {
//           setState(() {
//             selectedValue = newValue;
//           });
//           widget.onChanged(newValue); // notify parent
//         }
//       },
//     );
//   }
// }

class DropdownNewButtonExample extends StatefulWidget {
  final List<String> options;
  final String initialValue;
  final ValueChanged<String?> onChanged;

  const DropdownNewButtonExample({
    Key? key,
    required this.options,
    required this.initialValue,
    required this.onChanged,
  }) : super(key: key);

  @override
  State<DropdownNewButtonExample> createState() => _DropdownNewButtonExampleState();
}

class _DropdownNewButtonExampleState extends State<DropdownNewButtonExample> {
  late String selectedValue;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.initialValue;
  }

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
        dropdownColor: whiteFFFF,
        value: selectedValue,
        underline: const SizedBox(),
        isExpanded: true,
        style: const TextStyle(color: Colors.black),
        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),

        // 🔹 Selected item builder (for consistent style)
        selectedItemBuilder: (BuildContext context) {
          return widget.options.map((String value) {
            return Align(
              alignment: Alignment.centerLeft,
              child: Text(
                selectedValue,
                style: const TextStyle(color: Colors.black),
              ),
            );
          }).toList();
        },

        items: widget.options.map((String option) {
          return DropdownMenuItem<String>(
            value: option,
            child: Text(option),
          );
        }).toList(),

        onChanged: (String? newValue) {
          if (newValue != null) {
            setState(() {
              selectedValue = newValue;
            });
            widget.onChanged(newValue); // notify parent
          }
        },
      ),
    );
  }
}



class PaginationCustomerWidget extends StatelessWidget {
  const PaginationCustomerWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.customersDocCount,
          pageSize: provider.customersPageSize,
          currentPageIndex: provider.customersCurrentPageIndex,
          isLoading: provider.isLoadingCustomers,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchCustomersReportAtPage(
              pageIndex,
              routeNumber: provider.selectedRouteNoForReport,
              serviceDayQuery: provider.selectedServiceDayForReport,
              regionQuery: provider.selectedRegionForCustomerReport,
              dsrBottlesQuery: provider.dsrbottlecontroller.text,
              queryText: provider.searchControllerforCustomerReport.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
            );
          },
          onPreviousPage: () {
            provider.fetchCustomersReportAtPage(
              provider.customersCurrentPageIndex - 1,
              routeNumber: provider.selectedRouteNoForReport,

              serviceDayQuery: provider.selectedServiceDayForReport,
              regionQuery: provider.selectedRegionForCustomerReport,
              dsrBottlesQuery: provider.dsrbottlecontroller.text,
              queryText: provider.searchControllerforCustomerReport.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
            );
          },
          onNextPage: (callType) {
            provider.fetchCustomersReportAtPage(
              provider.customersCurrentPageIndex + 1,
              routeNumber: provider.selectedRouteNoForReport,

              serviceDayQuery: provider.selectedServiceDayForReport,
              regionQuery: provider.selectedRegionForCustomerReport,
              dsrBottlesQuery: provider.dsrbottlecontroller.text,
              queryText: provider.searchControllerforCustomerReport.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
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


class DropdownButtonReportExample extends StatelessWidget {
  final String initialValue;
  final ValueChanged<String>? onChanged;

  const DropdownButtonReportExample({
    Key? key,
    required this.initialValue,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, dropdownProvider, child) {
        return Container(
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: grey9B9B),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: DropdownButton<String>(
            dropdownColor: whiteFFFF,
            value: getValidDropdownValue(
              dropdownProvider.salesExecutiveNames,
              dropdownProvider.selectedValueforreport.isEmpty
                  ? initialValue
                  : dropdownProvider.selectedValueforreport,
              initialValue,
            ),
            onChanged: (String? value) {
              if (value != null) {
                dropdownProvider.updateSelectedValue(value);
                if (onChanged != null) {
                  onChanged!(value);
                }
              }
            },

            underline: const SizedBox(),
            isExpanded: true,
            style: const TextStyle(color: Colors.black),
            icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
            selectedItemBuilder: (BuildContext context) {
              return dropdownProvider.salesExecutiveNames.map((String value) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    dropdownProvider.selectedValueforreport.isEmpty
                        ? initialValue
                        : dropdownProvider.selectedValueforreport,
                  ),
                );
              }).toList();
            },
            items: dropdownProvider.salesExecutiveNames
                .toSet() // removes duplicates
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),

          ),
        );
      },
    );
  }
}
// String getValidDropdownValue(List<String> list, String value, String fallback) {
//   return list.contains(value) ? value : fallback;
// }
String getValidDropdownValue(
    List<String> items, String selectedValue, String fallback) {
  if (items.contains(selectedValue)) {
    return selectedValue;
  }
  // If fallback not in list, return first item or empty string
  if (items.contains(fallback)) {
    return fallback;
  }
  return items.isNotEmpty ? items.first : '';
}