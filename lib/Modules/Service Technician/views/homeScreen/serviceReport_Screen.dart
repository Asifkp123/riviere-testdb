import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/testPaginationProvider.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/damageReport_Screen.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/controllers/Route_Controllers.dart';

class ServiceReportScreen extends StatelessWidget {
  String userRoute;
  String status;
  String userRegion;
  String userRegionId;

  ServiceReportScreen(
      {super.key,
      required this.userRoute,
      required this.status,
      required this.userRegion,
      required this.userRegionId});

  List<String> allColumns = [
    'SL',
    'Serial number ',
    'Complaint',
    'Complaint Brief',
    'Customer',
    'Customer ID',
    'Region',
    'Route',
    'Initiation Date',
    'Serviced Date',
    'Returned Date',
  ];

  List<DataRow> buildDataRows(List<List<String>> rowData) {
    return rowData.map((row) {
      return DataRow(
        cells: row.map((cellData) {
          return DataCell(
            Text_Widget(
              text: cellData,
              fontSize: font14,
              color: black2129,
            ),
          );
        }).toList(),
      );
    }).toList();
  }

  List<DataColumn> buildDataColumns(List<String> columnLabels) {
    return columnLabels.map((label) {
      return DataColumn(
        label: Text_Widget(
          text: label,
          fontSize: font15,
          fontweight: wt500,
          color: whiteFFFF,
        ),
      );
    }).toList();
  }

  Widget _buildDataTable(List<String> columns, double width) {
    return Consumer<Servicerequestcontrollers>(
      builder: (context, requestPro, _) {
        if (requestPro.serviceReportLoader) {
          return const Padding(
            padding: EdgeInsets.only(top: 80),
            child: Center(
                child: CircularProgressIndicator(
              color: blue7BD9,
            )),
          );
        }

        if (requestPro.filterServiceReports.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(100),
            child: Text_Widget(
              text: "No data found",
              fontSize: 16,
              color: Colors.black54,
            ),
          );
        }

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            dividerThickness: 0,
            border: TableBorder.all(color: whiteF7F7),
            columns: buildDataColumns(columns),
            rows: requestPro.filterServiceReports.asMap().entries.map((entry) {
              final index = entry.key; // gives you the index (0, 1, 2, ...)
              final report = entry.value;
              return DataRow(
                cells: [
                  DataCell(Text_Widget(
                      text: (index + 1).toString(),
                      fontSize: font14,
                      color: black2129)),
                  DataCell(SizedBox(
                    width: width * .4,
                    child: Text_Widget(
                        text: report.serialNumber,
                        fontSize: font14,
                        textOverflow: TextOverflow.ellipsis,
                        maxLine: 2,
                        color: black2129),
                  )),
                  DataCell(Text_Widget(
                      text: report.complaint,
                      fontSize: font14,
                      color: black2129)),
                  DataCell(SizedBox(
                    width: width * .5,
                    child: Text_Widget(
                        text: report.complaintBrief,
                        fontSize: font14,
                        color: black2129),
                  )),
                  DataCell(Text_Widget(
                      text: report.customer,
                      fontSize: font14,
                      color: black2129)),
                  DataCell(Text_Widget(
                      text: report.customerId,
                      fontSize: font14,
                      color: black2129)),
                  DataCell(Text_Widget(
                      text: report.region, fontSize: font14, color: black2129)),
                  DataCell(Text_Widget(
                      text: report.route, fontSize: font14, color: black2129)),
                  DataCell(Text_Widget(
                      text: outputDateFormat.format(report.initiationDate),
                      fontSize: font14,
                      color: black2129)),
                  DataCell(Text_Widget(
                      text: report.servicedDate != null
                          ? outputDateFormat.format(report.servicedDate!)
                          : "-",
                      fontSize: font14,
                      color: black2129)),
                  DataCell(Text_Widget(
                      text: report.returnedDate != null
                          ? outputDateFormat.format(report.returnedDate!)
                          : "-",
                      fontSize: font14,
                      color: black2129)),
                ],
              );
            }).toList(),
            headingRowColor:
                WidgetStateProperty.resolveWith((states) => blue8ED0),
            dataRowColor:
                WidgetStateProperty.resolveWith((states) => whiteFFFF),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final mainPro = Provider.of<MainProvider>(context);
    final routeProvider =
        Provider.of<Servicerequestcontrollers>(context, listen: false);

    return Scaffold(
        backgroundColor: whiteF4F4,
        appBar: Appbar_Widget(
          title: "Service Report",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            Navigator.pop(context);
          },
          actionIcon: Icons.warning,
          onActionTap: () {
            final routeProvider =
                Provider.of<Servicerequestcontrollers>(context, listen: false);

            DateTime now = DateTime.now();
            DateTime firstDate = DateTime(now.year, now.month, now.day);
            DateTime endDate =
                DateTime(now.year, now.month, now.day, 23, 59, 59, 999);

            routeProvider.salesManagerFromDate(now);
            routeProvider.salesManagerToDate(now);
            routeProvider.fetchDamageReport(userRegionId, firstDate, endDate);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DamageReportScreenServiceTechnician(
                  userRoute: userRoute,
                  status: status,
                  userRegion: userRegion,
                  userRegionId: userRegionId,
                ),
              ),
            ).then((_) {
              DateTime now = DateTime.now();
              DateTime firstDate = DateTime(now.year, now.month, now.day);
              DateTime endDate =
                  DateTime(now.year, now.month, now.day, 23, 59, 59, 999);

              routeProvider.salesManagerFromDate(now);
              routeProvider.salesManagerToDate(now);
              routeProvider.fetchDamageReport(userRegionId, firstDate, endDate);
            });
          },
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        readOnly: false, // default
                        focusNode: FocusNode(),
                        onChanged: (value) {
                          routeProvider.searchServiceReports(value);
                        },
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.only(bottom: 11),
                          filled: true,
                          fillColor: Colors.white,
                          hintText: "Search Serial Number",
                          hintStyle: GoogleFonts.poppins(
                            textStyle: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey,
                            ),
                          ),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: Colors.black,
                            size: 24,
                          ),
                          suffixIcon: null,
                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.white,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.white,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Colors.white,
                              width: 1,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                sizedBoxHT12,
                Consumer<Servicerequestcontrollers>(
                    builder: (context2, routeProvider, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        // onTap: () => routeProvider.selectFromDate(context),
                        onTap: () {
                          selectDateDialogue(
                            context: context,
                            lastDate: DateTime.now(),
                            firstDate: DateTime(2015),
                            initialDate: DateTime.now(),
                            iconColor: blue3F9D,
                            onDateSelected: (DateTime selectedDate) async {
                              DateTime firstDate = DateTime(selectedDate.year,
                                  selectedDate.month, selectedDate.day);
                              DateTime endDate = DateTime(
                                  selectedDate.year,
                                  selectedDate.month,
                                  selectedDate.day,
                                  23,
                                  59,
                                  59,
                                  999);
                              routeProvider.salesManagerFromDate(selectedDate);
                              routeProvider.fetchServiceReports(
                                  userRegionId, firstDate, endDate);
                            },
                          );
                        },
                        child: Container(
                          width: width / 2.25,
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const Icon(Icons.calendar_month_outlined,
                                  color: blue3F9D),
                              const SizedBox(width: 5),
                              routeProvider.selectedFromDateSalesManager != null
                                  ? Text(DateFormat('dd/MM/yyyy').format(
                                      routeProvider
                                          .selectedFromDateSalesManager!))
                                  : Text(
                                      "From Date",
                                      style: GoogleFonts.poppins(
                                        color: Colors.grey,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                      ),
                                    ),
                            ],
                          ),
                        ),
                      ),
                      InkWell(
                        // onTap: () => routeProvider.selectToDate(context),
                        onTap: () {
                          selectDateDialogue(
                            context: context,
                            lastDate: DateTime.now(),
                            firstDate: DateTime(2015),
                            initialDate: DateTime.now(),
                            iconColor: blue3F9D,
                            onDateSelected: (DateTime selectedDate) async {
                              DateTime endDate = DateTime(
                                  selectedDate.year,
                                  selectedDate.month,
                                  selectedDate.day,
                                  23,
                                  59,
                                  59,
                                  999);
                              routeProvider.salesManagerToDate(selectedDate);
                              routeProvider.fetchServiceReports(
                                  userRegionId,
                                  routeProvider.selectedFromDateSalesManager!,
                                  endDate);
                            },
                          );
                        },
                        child: Container(
                          width: width / 2.25,
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const Icon(Icons.calendar_month_outlined,
                                  color: blue3F9D),
                              const SizedBox(width: 5),
                              routeProvider.selectedToDateSalesManager != null
                                  ? Text(DateFormat('dd/MM/yyyy').format(
                                      routeProvider
                                          .selectedToDateSalesManager!))
                                  : Text(
                                      "To Date",
                                      style: GoogleFonts.poppins(
                                        color: Colors.grey,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                      ),
                                    ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                }),
                // const SizedBox(height: 16),
                // Customer Name and Customer ID Autocomplete
                // Row(
                //   children: [
                //     Expanded(
                //       child: Container(
                //         decoration: const BoxDecoration(
                //           borderRadius: BorderRadius.all(Radius.circular(8)),
                //           color: Colors.white,
                //         ),
                //         child: Autocomplete<String>(
                //           optionsBuilder: (value) {
                //             return routeProvider.customerNames
                //                 .where((name) => name
                //                     .toLowerCase()
                //                     .contains(value.text.toLowerCase()))
                //                 .toList();
                //           },
                //           displayStringForOption: (String option) => option,
                //           fieldViewBuilder: (BuildContext context,
                //               TextEditingController
                //                   fieldTextEditingController,
                //               FocusNode fieldFocusNode,
                //               VoidCallback onFieldSubmitted) {
                //             return TextField(
                //               textAlign: TextAlign.left,
                //               focusNode: fieldFocusNode,
                //               controller: fieldTextEditingController,
                //               decoration: InputDecoration(
                //                 contentPadding: const EdgeInsets.symmetric(
                //                     horizontal: 20, vertical: 12),
                //                 border: const OutlineInputBorder(
                //                   borderRadius:
                //                       BorderRadius.all(Radius.circular(8)),
                //                   borderSide: BorderSide.none,
                //                 ),
                //                 focusedBorder: const OutlineInputBorder(
                //                   borderRadius:
                //                       BorderRadius.all(Radius.circular(8)),
                //                   borderSide: BorderSide.none,
                //                 ),
                //                 enabledBorder: const OutlineInputBorder(
                //                   borderRadius:
                //                       BorderRadius.all(Radius.circular(8)),
                //                   borderSide: BorderSide.none,
                //                 ),
                //                 hintText: "Customer",
                //                 hintStyle: GoogleFonts.poppins(
                //                   color: Colors.grey,
                //                   fontSize: 13,
                //                   fontWeight: FontWeight.w500,
                //                 ),
                //                 suffixIcon: GestureDetector(
                //                   onTap: () {
                //                     fieldFocusNode.requestFocus();
                //                   },
                //                   child: const Icon(Icons.keyboard_arrow_down,
                //                       color: Colors.grey),
                //                 ),
                //               ),
                //               style: const TextStyle(
                //                   fontWeight: FontWeight.w400, fontSize: 14),
                //             );
                //           },
                //           onSelected: (String selection) {
                //             routeProvider.setSelectedCustomerName(selection);
                //           },
                //           optionsViewBuilder: (BuildContext context,
                //               AutocompleteOnSelected<String> onSelected,
                //               Iterable<String> options) {
                //             return Align(
                //               alignment: Alignment.topLeft,
                //               child: Material(
                //                 child: Container(
                //                   width: width - 30,
                //                   height: 200,
                //                   color: Colors.white,
                //                   child: ListView.builder(
                //                     padding: const EdgeInsets.all(10.0),
                //                     itemCount: options.length,
                //                     itemBuilder:
                //                         (BuildContext context, int index) {
                //                       final String option =
                //                           options.elementAt(index);
                //                       return GestureDetector(
                //                         onTap: () {
                //                           onSelected(option);
                //                         },
                //                         child: Container(
                //                           color: Colors.white,
                //                           height: 50,
                //                           width: width - 30,
                //                           child: Column(
                //                             crossAxisAlignment:
                //                                 CrossAxisAlignment.start,
                //                             children: [
                //                               Text(
                //                                 option,
                //                                 style: const TextStyle(
                //                                   fontWeight: FontWeight.w500,
                //                                   color: Colors.grey,
                //                                 ),
                //                               ),
                //                               const SizedBox(height: 10),
                //                             ],
                //                           ),
                //                         ),
                //                       );
                //                     },
                //                   ),
                //                 ),
                //               ),
                //             );
                //           },
                //         ),
                //       ),
                //     ),
                //     const SizedBox(width: 10),
                //     Expanded(
                //       child: Container(
                //         decoration: const BoxDecoration(
                //           borderRadius: BorderRadius.all(Radius.circular(8)),
                //           color: Colors.white,
                //         ),
                //         child: Autocomplete<String>(
                //           optionsBuilder: (value) {
                //             return routeProvider.customerIds
                //                 .where((id) => id
                //                     .toLowerCase()
                //                     .contains(value.text.toLowerCase()))
                //                 .toList();
                //           },
                //           displayStringForOption: (String option) => option,
                //           fieldViewBuilder: (BuildContext context,
                //               TextEditingController
                //                   fieldTextEditingController,
                //               FocusNode fieldFocusNode,
                //               VoidCallback onFieldSubmitted) {
                //             return TextField(
                //               textAlign: TextAlign.left,
                //               focusNode: fieldFocusNode,
                //               controller: fieldTextEditingController,
                //               decoration: InputDecoration(
                //                 contentPadding: const EdgeInsets.symmetric(
                //                     horizontal: 20, vertical: 12),
                //                 border: const OutlineInputBorder(
                //                   borderRadius:
                //                       BorderRadius.all(Radius.circular(8)),
                //                   borderSide: BorderSide.none,
                //                 ),
                //                 focusedBorder: const OutlineInputBorder(
                //                   borderRadius:
                //                       BorderRadius.all(Radius.circular(8)),
                //                   borderSide: BorderSide.none,
                //                 ),
                //                 enabledBorder: const OutlineInputBorder(
                //                   borderRadius:
                //                       BorderRadius.all(Radius.circular(8)),
                //                   borderSide: BorderSide.none,
                //                 ),
                //                 hintText: "Customer ID",
                //                 hintStyle: GoogleFonts.poppins(
                //                   color: Colors.grey,
                //                   fontSize: 13,
                //                   fontWeight: FontWeight.w500,
                //                 ),
                //                 suffixIcon: GestureDetector(
                //                   onTap: () {
                //                     fieldFocusNode.requestFocus();
                //                   },
                //                   child: const Icon(Icons.keyboard_arrow_down,
                //                       color: Colors.grey),
                //                 ),
                //               ),
                //               style: const TextStyle(
                //                   fontWeight: FontWeight.w400, fontSize: 14),
                //             );
                //           },
                //           onSelected: (String selection) {
                //             routeProvider.setSelectedCustomerId(selection);
                //           },
                //           optionsViewBuilder: (BuildContext context,
                //               AutocompleteOnSelected<String> onSelected,
                //               Iterable<String> options) {
                //             return Align(
                //               alignment: Alignment.topLeft,
                //               child: Material(
                //                 child: Container(
                //                   width: width - 30,
                //                   height: 200,
                //                   color: Colors.white,
                //                   child: ListView.builder(
                //                     padding: const EdgeInsets.all(10.0),
                //                     itemCount: options.length,
                //                     itemBuilder:
                //                         (BuildContext context, int index) {
                //                       final String option =
                //                           options.elementAt(index);
                //                       return GestureDetector(
                //                         onTap: () {
                //                           onSelected(option);
                //                         },
                //                         child: Container(
                //                           color: Colors.white,
                //                           height: 50,
                //                           width: width - 30,
                //                           child: Column(
                //                             crossAxisAlignment:
                //                                 CrossAxisAlignment.start,
                //                             children: [
                //                               Text(
                //                                 option,
                //                                 style: const TextStyle(
                //                                   fontWeight: FontWeight.w500,
                //                                   color: Colors.grey,
                //                                 ),
                //                               ),
                //                               const SizedBox(height: 10),
                //                             ],
                //                           ),
                //                         ),
                //                       );
                //                     },
                //                   ),
                //                 ),
                //               ),
                //             );
                //           },
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
                // const SizedBox(height: 16),
                // Route Autocomplete
                // Row(
                //   children: [
                //     Expanded(
                //       child: Container(
                //         decoration: const BoxDecoration(
                //           borderRadius: BorderRadius.all(Radius.circular(8)),
                //           color: Colors.white,
                //         ),
                //         child: Autocomplete<String>(
                //           optionsBuilder: (value) {
                //             return routeProvider.routeNumbers
                //                 .where((id) => id
                //                     .toLowerCase()
                //                     .contains(value.text.toLowerCase()))
                //                 .toList();
                //           },
                //           displayStringForOption: (String option) => option,
                //           fieldViewBuilder: (BuildContext context,
                //               TextEditingController
                //                   fieldTextEditingController,
                //               FocusNode fieldFocusNode,
                //               VoidCallback onFieldSubmitted) {
                //             return TextField(
                //               textAlign: TextAlign.left,
                //               focusNode: fieldFocusNode,
                //               controller: fieldTextEditingController,
                //               decoration: InputDecoration(
                //                 contentPadding: const EdgeInsets.symmetric(
                //                     horizontal: 20, vertical: 12),
                //                 border: const OutlineInputBorder(
                //                   borderRadius:
                //                       BorderRadius.all(Radius.circular(8)),
                //                   borderSide: BorderSide.none,
                //                 ),
                //                 focusedBorder: const OutlineInputBorder(
                //                   borderRadius:
                //                       BorderRadius.all(Radius.circular(8)),
                //                   borderSide: BorderSide.none,
                //                 ),
                //                 enabledBorder: const OutlineInputBorder(
                //                   borderRadius:
                //                       BorderRadius.all(Radius.circular(8)),
                //                   borderSide: BorderSide.none,
                //                 ),
                //                 hintText: "Select Route",
                //                 hintStyle: GoogleFonts.poppins(
                //                   color: Colors.grey,
                //                   fontSize: 13,
                //                   fontWeight: FontWeight.w500,
                //                 ),
                //                 suffixIcon: GestureDetector(
                //                   onTap: () {
                //                     fieldFocusNode.requestFocus();
                //                   },
                //                   child: const Icon(Icons.keyboard_arrow_down,
                //                       color: Colors.grey),
                //                 ),
                //               ),
                //               style: const TextStyle(
                //                   fontWeight: FontWeight.w400, fontSize: 14),
                //             );
                //           },
                //           onSelected: (String selection) {
                //             routeProvider.setSelectedRoute(
                //                 selection); // Fix: Use routeProvider
                //           },
                //           optionsViewBuilder: (BuildContext context,
                //               AutocompleteOnSelected<String> onSelected,
                //               Iterable<String> options) {
                //             return Align(
                //               alignment: Alignment.topLeft,
                //               child: Material(
                //                 child: Container(
                //                   width: width - 30,
                //                   height: 200,
                //                   color: Colors.white,
                //                   child: ListView.builder(
                //                     padding: const EdgeInsets.all(10.0),
                //                     itemCount: options.length,
                //                     itemBuilder:
                //                         (BuildContext context, int index) {
                //                       final String option =
                //                           options.elementAt(index);
                //                       return GestureDetector(
                //                         onTap: () {
                //                           onSelected(option);
                //                         },
                //                         child: Container(
                //                           color: Colors.white,
                //                           height: 50,
                //                           width: width - 30,
                //                           child: Column(
                //                             crossAxisAlignment:
                //                                 CrossAxisAlignment.start,
                //                             children: [
                //                               Text(
                //                                 option,
                //                                 style: const TextStyle(
                //                                   fontWeight: FontWeight.w500,
                //                                   color: Colors.grey,
                //                                 ),
                //                               ),
                //                               const SizedBox(height: 10),
                //                             ],
                //                           ),
                //                         ),
                //                       );
                //                     },
                //                   ),
                //                 ),
                //               ),
                //             );
                //           },
                //         ),
                //       ),
                //     ),
                //     SizedBox(width: 20,),
                //     Expanded(
                //       child: GestureDetector(
                //         onTap: () {
                //           // Fetch reports with selected filters and date range
                //           routeProvider.resetFilters();
                //         },
                //         child: Container(
                //           padding: const EdgeInsets.symmetric(
                //               horizontal: 10, vertical: 10),
                //           decoration: BoxDecoration(
                //             color: blue3F9D,
                //             borderRadius: BorderRadius.circular(8),
                //           ),
                //           child: Row(
                //             mainAxisAlignment: MainAxisAlignment.center,
                //             children: [
                //               const Icon(Icons.lock_reset, color: Colors.white),
                //               const SizedBox(width: 5),
                //               Text(
                //                 "Reset",
                //                 style: GoogleFonts.poppins(
                //                   fontSize: 16,
                //                   fontWeight: FontWeight.w500,
                //                   color: Colors.white,
                //                 ),
                //               ),
                //             ],
                //           ),
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
                // const SizedBox(height: 16),
                // Search Button
                // GestureDetector(
                //   onTap: () {
                //     // Fetch reports with selected filters and date range
                //     routeProvider.fetchServiceReports(widget.userRegionId); // Replace with actual salesmanRoute
                //     routeProvider.searchServiceReports();
                //   },
                //   child: Container(
                //     padding: const EdgeInsets.symmetric(
                //         horizontal: 10, vertical: 10),
                //     decoration: BoxDecoration(
                //       color:blue3F9D,
                //       borderRadius: BorderRadius.circular(8),
                //     ),
                //     child: Row(
                //       mainAxisAlignment: MainAxisAlignment.center,
                //       children: [
                //         const Icon(Icons.search_sharp, color: Colors.white),
                //         const SizedBox(width: 5),
                //         Text(
                //           "Search",
                //           style: GoogleFonts.poppins(
                //             fontSize: 16,
                //             fontWeight: FontWeight.w500,
                //             color: Colors.white,
                //           ),
                //         ),
                //       ],
                //     ),
                //   ),
                // ),
                sizedBoxHT20,
                _buildDataTable(allColumns, width),
              ],
            ),
          ),
        ));
  }
}
