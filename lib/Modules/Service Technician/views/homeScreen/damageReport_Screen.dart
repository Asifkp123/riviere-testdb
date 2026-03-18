// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';

// import '../../../../Constants/fontSize.dart';
// import '../../../../Constants/fontWeights.dart';
// import '../../../../Constants/myColors.dart';
// import '../../../../Constants/my_functions.dart';
// import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
// import '../../../../Widgets/textWidget/texts_Widget.dart';

// class DamageReportScreen extends StatelessWidget {
//   String userRoute;
//   String status;
//   String userRegion;
//   String userRegionId;

//   DamageReportScreen({
//     super.key,
//     required this.userRoute,
//     required this.status,
//     required this.userRegion,
//     required this.userRegionId,
//   });

//   List<String> allColumns = [
//     'SL',
//     'Serial Number',
//     'Region',
//     'Route',
//     'Customer Name',
//     'Customer ID',
//     'Main Issue',
//     'Complaint Status',
//     'Damage Remark',
//     'Technician Name',
//     'Created Date',
//     'Damage Date',
//   ];

//   List<DataColumn> buildDataColumns(List<String> columnLabels) {
//     return columnLabels.map((label) {
//       return DataColumn(
//         label: Text_Widget(
//           text: label,
//           fontSize: font15,
//           fontweight: wt500,
//           color: whiteFFFF,
//         ),
//       );
//     }).toList();
//   }

//   Widget _buildDataTable(List<String> columns, double width) {
//     return Consumer<Servicerequestcontrollers>(
//       builder: (context, requestPro, _) {
//         if (requestPro.isLoadingDamageReport) {
//           return const Padding(
//             padding: EdgeInsets.only(top: 80),
//             child: Center(
//               child: CircularProgressIndicator(color: blue7BD9),
//             ),
//           );
//         }

//         if (requestPro.filterDamageReports.isEmpty) {
//           return const Padding(
//             padding: EdgeInsets.all(100),
//             child: Text_Widget(
//               text: "No data found",
//               fontSize: 16,
//               color: Colors.black54,
//             ),
//           );
//         }

//         return SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: DataTable(
//             dividerThickness: 0,
//             border: TableBorder.all(color: whiteF7F7),
//             columns: buildDataColumns(columns),
//             rows: requestPro.filterDamageReports.asMap().entries.map((entry) {
//               final index = entry.key;
//               final report = entry.value;
//               return DataRow(
//                 cells: [
//                   // SL
//                   DataCell(Text_Widget(
//                       text: (index + 1).toString(),
//                       fontSize: font14,
//                       color: black2129)),
//                   // Serial Number
//                   DataCell(SizedBox(
//                     width: width * .4,
//                     child: Text_Widget(
//                         text: report.serialNumber,
//                         fontSize: font14,
//                         textOverflow: TextOverflow.ellipsis,
//                         maxLine: 2,
//                         color: black2129),
//                   )),
//                   // Region
//                   DataCell(Text_Widget(
//                       text: report.region, fontSize: font14, color: black2129)),
//                   // Route
//                   DataCell(Text_Widget(
//                       text: report.route, fontSize: font14, color: black2129)),
//                   // Customer Name
//                   DataCell(Text_Widget(
//                       text: report.customer,
//                       fontSize: font14,
//                       color: black2129)),
//                   // Customer ID
//                   DataCell(Text_Widget(
//                       text: report.customerId,
//                       fontSize: font14,
//                       color: black2129)),
//                   // Main Issue
//                   DataCell(SizedBox(
//                     width: width * .4,
//                     child: Text_Widget(
//                         text: report.complaint,
//                         fontSize: font14,
//                         color: black2129),
//                   )),
//                   // Complaint Status
//                   DataCell(Container(
//                     padding:
//                         const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                     decoration: BoxDecoration(
//                       color: Colors.red.shade100,
//                       borderRadius: BorderRadius.circular(6),
//                     ),
//                     child: Text_Widget(
//                         text: report.complaintStatus ?? "DAMAGE",
//                         fontSize: font14,
//                         color: Colors.red),
//                   )),
//                   // Damage Remark
//                   DataCell(SizedBox(
//                     width: width * .5,
//                     child: Text_Widget(
//                         text: report.damageRemark ?? "-",
//                         fontSize: font14,
//                         color: black2129),
//                   )),
//                   // Technician Name
//                   DataCell(Text_Widget(
//                       text: report.technicianName ?? "-",
//                       fontSize: font14,
//                       color: black2129)),
//                   // Created Date
//                   DataCell(Text_Widget(
//                       text: outputDateFormat.format(report.initiationDate),
//                       fontSize: font14,
//                       color: black2129)),
//                   // Damage Date
//                   DataCell(Text_Widget(
//                       text: report.damageDate != null
//                           ? outputDateFormat.format(report.damageDate!)
//                           : "-",
//                       fontSize: font14,
//                       color: black2129)),
//                 ],
//               );
//             }).toList(),
//             headingRowColor:
//                 WidgetStateProperty.resolveWith((states) => blue8ED0),
//             dataRowColor:
//                 WidgetStateProperty.resolveWith((states) => whiteFFFF),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.of(context).size.width;
//     final routeProvider =
//         Provider.of<Servicerequestcontrollers>(context, listen: false);

//     return Scaffold(
//       backgroundColor: whiteF4F4,
//       appBar: Appbar_Widget(
//         title: "Damage Report",
//         fontSize: 16,
//         fontWeight: wt500,
//         onBackPressed: () {
//           Navigator.pop(context);
//         },
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             children: [
//               // Search Bar
//               Row(
//                 children: [
//                   Expanded(
//                     child: TextField(
//                       onChanged: (value) {
//                         // routeProvider.searchDamageReports(value);
//                       },
//                       decoration: InputDecoration(
//                         contentPadding: const EdgeInsets.only(bottom: 11),
//                         filled: true,
//                         fillColor: Colors.white,
//                         hintText: "Search Serial Number",
//                         hintStyle: GoogleFonts.poppins(
//                           textStyle: const TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w500,
//                             color: Colors.grey,
//                           ),
//                         ),
//                         prefixIcon: const Icon(
//                           Icons.search,
//                           color: Colors.black,
//                           size: 24,
//                         ),
//                         border: OutlineInputBorder(
//                           borderSide:
//                               const BorderSide(color: Colors.white, width: 1.0),
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         enabledBorder: OutlineInputBorder(
//                           borderSide:
//                               const BorderSide(color: Colors.white, width: 1.0),
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide:
//                               const BorderSide(color: Colors.white, width: 1),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               sizedBoxHT12,
//               // Date Filters
//               Consumer<Servicerequestcontrollers>(
//                 builder: (context2, routeProvider, child) {
//                   return Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       // From Date
//                       InkWell(
//                         onTap: () {
//                           selectDateDialogue(
//                             context: context,
//                             lastDate: DateTime.now(),
//                             firstDate: DateTime(2015),
//                             initialDate: DateTime.now(),
//                             iconColor: blue3F9D,
//                             onDateSelected: (DateTime selectedDate) async {
//                               DateTime firstDate = DateTime(selectedDate.year,
//                                   selectedDate.month, selectedDate.day);
//                               DateTime endDate = DateTime(
//                                   selectedDate.year,
//                                   selectedDate.month,
//                                   selectedDate.day,
//                                   23,
//                                   59,
//                                   59,
//                                   999);
//                               routeProvider.salesManagerFromDate(selectedDate);
//                               routeProvider.fetchDamageReport(
//                                   userRegionId, firstDate, endDate);
//                             },
//                           );
//                         },
//                         child: Container(
//                           width: width / 2.25,
//                           padding: const EdgeInsets.symmetric(
//                               vertical: 12, horizontal: 16),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(14),
//                           ),
//                           child: Row(
//                             children: [
//                               const Icon(Icons.calendar_month_outlined,
//                                   color: blue3F9D),
//                               const SizedBox(width: 5),
//                               routeProvider.selectedFromDateSalesManager != null
//                                   ? Text(
//                                       DateFormat('dd/MM/yyyy').format(
//                                           routeProvider
//                                               .selectedFromDateSalesManager!),
//                                     )
//                                   : Text(
//                                       "From Date",
//                                       style: GoogleFonts.poppins(
//                                         color: Colors.grey,
//                                         fontWeight: FontWeight.w500,
//                                         fontSize: 14,
//                                       ),
//                                     ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       // To Date
//                       InkWell(
//                         onTap: () {
//                           selectDateDialogue(
//                             context: context,
//                             lastDate: DateTime.now(),
//                             firstDate: DateTime(2015),
//                             initialDate: DateTime.now(),
//                             iconColor: blue3F9D,
//                             onDateSelected: (DateTime selectedDate) async {
//                               DateTime endDate = DateTime(
//                                   selectedDate.year,
//                                   selectedDate.month,
//                                   selectedDate.day,
//                                   23,
//                                   59,
//                                   59,
//                                   999);
//                               routeProvider.salesManagerToDate(selectedDate);
//                               routeProvider.fetchDamageReport(
//                                   userRegionId,
//                                   routeProvider.selectedFromDateSalesManager!,
//                                   endDate);
//                             },
//                           );
//                         },
//                         child: Container(
//                           width: width / 2.25,
//                           padding: const EdgeInsets.symmetric(
//                               vertical: 12, horizontal: 16),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(14),
//                           ),
//                           child: Row(
//                             children: [
//                               const Icon(Icons.calendar_month_outlined,
//                                   color: blue3F9D),
//                               const SizedBox(width: 5),
//                               routeProvider.selectedToDateSalesManager != null
//                                   ? Text(
//                                       DateFormat('dd/MM/yyyy').format(
//                                           routeProvider
//                                               .selectedToDateSalesManager!),
//                                     )
//                                   : Text(
//                                       "To Date",
//                                       style: GoogleFonts.poppins(
//                                         color: Colors.grey,
//                                         fontWeight: FontWeight.w500,
//                                         fontSize: 14,
//                                       ),
//                                     ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   );
//                 },
//               ),
//               sizedBoxHT20,
//               _buildDataTable(allColumns, width),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class DamageReportScreenServiceTechnician extends StatelessWidget {
  String userRoute;
  String status;
  String userRegion;
  String userRegionId;

  DamageReportScreenServiceTechnician({
    super.key,
    required this.userRoute,
    required this.status,
    required this.userRegion,
    required this.userRegionId,
  });
  List<String> allColumns = [
    'SL',
    'Serial Number',
    'Region',
    'Route',
    'Customer Name',
    'Customer ID',
    'Complaint',
    'Complaint Status',
    'Damage Remark',
    'Technician Name',
    'Created Date',
    'Damage Date',
  ];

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
        if (requestPro.isLoadingDamageReport) {
          return const Padding(
            padding: EdgeInsets.only(top: 80),
            child: Center(
              child: CircularProgressIndicator(color: blue7BD9),
            ),
          );
        }

        if (requestPro.filterDamageReports.isEmpty) {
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
            rows: requestPro.filterDamageReports.asMap().entries.map((entry) {
              final index = entry.key;
              final report = entry.value;
              return DataRow(
                cells: [
                  // SL
                  DataCell(Text_Widget(
                      text: (index + 1).toString(),
                      fontSize: font14,
                      color: black2129)),
                  // Serial Number
                  DataCell(SizedBox(
                    width: width * .4,
                    child: Text_Widget(
                        text: report.serialNumber,
                        fontSize: font14,
                        textOverflow: TextOverflow.ellipsis,
                        maxLine: 2,
                        color: black2129),
                  )),
                  // Region
                  DataCell(Text_Widget(
                      text: report.region, fontSize: font14, color: black2129)),
                  // Route
                  DataCell(Text_Widget(
                      text: report.route, fontSize: font14, color: black2129)),
                  // Customer Name
                  DataCell(Text_Widget(
                      text: report.customer,
                      fontSize: font14,
                      color: black2129)),
                  // Customer ID
                  DataCell(Text_Widget(
                      text: report.customerId,
                      fontSize: font14,
                      color: black2129)),
                  // Main Issue
                  DataCell(SizedBox(
                    width: width * .4,
                    child: Text_Widget(
                        text: report.complaint,
                        fontSize: font14,
                        color: black2129),
                  )),

                  DataCell(Text_Widget(
                      text: report.complaintStatus ?? "",
                      fontSize: font14,
                      color: black2129)),
                  // Damage Remark
                  DataCell(SizedBox(
                    width: width * .5,
                    child: Text_Widget(
                        text: report.damageRemark ?? "-",
                        fontSize: font14,
                        color: black2129),
                  )),
                  // Technician Name
                  DataCell(Text_Widget(
                      text: report.technicianName ?? "-",
                      fontSize: font14,
                      color: black2129)),
                  // Created Date
                  DataCell(Text_Widget(
                      text: outputDateFormat.format(report.initiationDate),
                      fontSize: font14,
                      color: black2129)),
                  // Damage Date
                  DataCell(Text_Widget(
                      text: report.damageDate != null
                          ? outputDateFormat.format(report.damageDate!)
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
    var width = MediaQuery.of(context).size.width;
    final routeProvider =
        Provider.of<Servicerequestcontrollers>(context, listen: false);

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: "Damage Report",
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
              // Search Bar
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: (value) {
                        // routeProvider.searchDamageReports(value);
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
                        border: OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: Colors.white, width: 1.0),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: Colors.white, width: 1.0),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              const BorderSide(color: Colors.white, width: 1),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              sizedBoxHT12,
              // Date Filter - UI Only
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // From Date - UI Only
                  Container(
                    width: width / 2.25,
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.calendar_month_outlined,
                            color: blue3F9D),
                        const SizedBox(width: 5),
                        Text(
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
                  // To Date - UI Only
                  Container(
                    width: width / 2.25,
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.calendar_month_outlined,
                            color: blue3F9D),
                        const SizedBox(width: 5),
                        Text(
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
                ],
              ),
              sizedBoxHT20,
              _buildDataTable(allColumns, width),
            ],
          ),
        ),
      ),
    );
  }
}
