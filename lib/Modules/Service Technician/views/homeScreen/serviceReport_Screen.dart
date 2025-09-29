import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/testPaginationProvider.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/controllers/Route_Controllers.dart';

class ServiceReportScreen extends StatefulWidget {
  String userRoute;
  String status;
  String userRegion;
  String userRegionId;

  ServiceReportScreen( {super.key, required this.userRoute,required this.status,required this.userRegion,
    required this.userRegionId});

  @override
  State<ServiceReportScreen> createState() => _ServiceReportScreenState();
}

class _ServiceReportScreenState extends State<ServiceReportScreen> {
  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> customer() {
    return [
      'Amina',
      'Omar',
      'Layla',
      'Zara',
      'Rashid',
      'Fatima',
      'Amina',
      'Omar',
      'Layla',
      'Rashid',
      // Add more places as needed
    ];
  }

  List<String> customerId() {
    return [
      'A1B2C3',
      'D4E5F6',
      'G7H8I9',
      'J0K1L2',
      'M3N4O5',
      'P6Q7R8',
      'S9T0U1',
      'V2W3X4',
      'Y5Z6A7',
      'B8C9D0',
      // Add more places as needed
    ];
  }

  List<String> allColumns = [
    'SL',
    'Serial number ',
    'Complaint',
    'Complaint Brief',
    'Customer',
    'Customer ID',
    'Region',
    'Route',
    'Salesman',
    'Initiation Date',
    'Serviced Date',
    'Returned Date',
  ];

  List<List<String>> allRows = [
    [
      '1',
      'RD2548796528',
      'Over Heating ',
      'I received a water gallon that is leaking, causing inconvenience.',
      'Amina',
      'A1B2C3',
      'Dubai',
      '102',
      'Amina',
      '29/04/2026',
      '15/04/2024',
      '20/10/2024'
    ],
    [
      '2',
      'RD2548796528',
      'Water Leaking',
      'The water gallon I got is leaking, which is really inconvenient.',
      'Omar',
      'D4E5F6',
      'Dubai',
      '102',
      'Omar',
      '16/09/2023',
      '30/12/2023',
      '26/12/2023'
    ],
    [
      '3',
      'RD2548796528',
      'Slow Water Flow',
      'I have a leaking water gallon that’s causing me some trouble.',
      'Layla',
      'G7H8I9',
      'Dubai',
      '102',
      'Layla',
      '21/07/2025',
      '11/06/2025',
      '01/05/2026'
    ],
    [
      '4',
      'RD2548796528',
      'Pipe Damaged',
      'I received a water gallon that’s leaking, and it’s quite bothersome.',
      'Zara',
      'J0K1L2',
      'Dubai',
      '102',
      'Zara',
      '03/03/2024',
      '02/01/2024',
      '15/01/2024'
    ],
    [
      '5',
      'RD2548796528',
      'Excessive Noise',
      'The water gallon I received is leaking, leading to some inconvenience.',
      'Rashid',
      'M3N4O5',
      'Dubai',
      '102',
      'Rashid',
      '14/12/2025',
      '17/11/2025',
      '29/03/2025'
    ],
    [
      '6',
      'RD2548796528',
      'Slow Cooling',
      'I got a water gallon that’s leaking, which is pretty inconvenient.',
      'Fatima',
      'P6Q7R8',
      'Dubai',
      '102',
      'Fatima',
      '05/08/2023',
      '28/02/2023',
      '22/07/2023'
    ],
    [
      '7',
      'RD2548796528',
      'Over Heating ',
      'I have a leaking water gallon, and it’s causing me some hassle.',
      'Amina',
      'S9T0U1',
      'Dubai',
      '102',
      'Amina',
      '27/01/2026',
      '10/07/2024',
      '09/11/2024'
    ],
    [
      '8',
      'RD2548796528',
      'Water Leaking',
      'The water gallon I received is leaking, and it’s quite annoying.',
      'Omar',
      'V2W3X4',
      'Dubai',
      '102',
      'Omar',
      '19/10/2024',
      '24/03/2026',
      '31/08/2025'
    ],
    [
      '9',
      'RD2548796528',
      'Slow Water Flow',
      'I received a water gallon that’s leaking, which is really inconvenient.',
      'Layla',
      'Y5Z6A7',
      'Dubai',
      '102',
      'Layla',
      '23/05/2023',
      '06/08/2023',
      '04/02/2023'
    ],
    [
      '10',
      'RD2548796528',
      'Excessive Noise',
      'I have a water gallon that is leaking, causing a bit of a hassle.',
      'Rashid',
      'B8C9D0',
      'Dubai',
      '102',
      'Rashid',
      '08/09/2025',
      '13/09/2025',
      '18/06/2026'
    ],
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

  Widget _buildDataTable(List<String> columns,) {
    return Consumer<Servicerequestcontrollers>(
      builder: (context, requestPro, _) {
        print("ddddddddddddddddddd ${requestPro.filterServiceReports}");

        if (requestPro.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (requestPro.filterServiceReports.isEmpty) {
          return Text("No data found");
        }

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            dividerThickness: 0,
            border: TableBorder.all(color: whiteF7F7),
            columns: buildDataColumns(columns),
            rows: requestPro.filterServiceReports.map((report) {
              print("dddddddddddddddd : ${report.serialNumber}");
              return DataRow(
                cells: [
                  DataCell(Text_Widget(
                      // text: report.sl,
                      text: '11',
                      fontSize: font14, color: black2129)),
                  DataCell(Text_Widget(
                      text: report.serialNumber,
                      fontSize: font14,
                      color: black2129)),
                  DataCell(Text_Widget(
                      text: report.complaint,
                      fontSize: font14,
                      color: black2129)),
                  DataCell(Text_Widget(
                      text: report.complaintBrief,
                      fontSize: font14,
                      color: black2129)),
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
                      text: report.salesman,
                      fontSize: font14,
                      color: black2129)),
                  DataCell(Text_Widget(
                      text: report.initiationDate,
                      fontSize: font14,
                      color: black2129)),
                  DataCell(Text_Widget(
                      text: report.servicedDate,
                      fontSize: font14,
                      color: black2129)),
                  DataCell(Text_Widget(
                      text: report.returnedDate,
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

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
          backgroundColor: whiteF4F4,
          appBar: Appbar_Widget(
            title: "Service  Report",
            fontSize: 16,
            fontWeight: wt500,
            onBackPressed: () {
              Navigator.pop(context);
            },
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Consumer<Servicerequestcontrollers>(
                      builder: (context2,routeProvider,child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            // onTap: () => routeProvider.selectFromDate(context),
                            onTap: (){
                              selectDateDialogue(
                                context: context,
                                lastDate: DateTime.now(),
                                firstDate: DateTime(2015),
                                initialDate: DateTime.now(),
                                iconColor: blue3F9D,
                                onDateSelected: (DateTime selectedDate) async {
                                  DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                                  DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                  routeProvider.salesManagerFromDate(selectedDate);
                                  routeProvider.fetchServiceReports(widget.userRegionId,firstDate,endDate);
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
                            onTap: (){
                              selectDateDialogue(
                                context: context,
                                lastDate: DateTime.now(),
                                firstDate: DateTime(2015),
                                initialDate: DateTime.now(),
                                iconColor: blue3F9D,
                                onDateSelected: (DateTime selectedDate) async {
                                  DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                  routeProvider.salesManagerToDate(selectedDate);
                                  routeProvider.fetchServiceReports(widget.userRegionId,routeProvider.selectedFromDateSalesManager!,endDate);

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
                    }
                  ),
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
                  _buildDataTable(allColumns),
                ],
              ),
            ),
          )),
    );
  }
}
