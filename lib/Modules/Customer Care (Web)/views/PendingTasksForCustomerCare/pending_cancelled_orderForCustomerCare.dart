import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_task_location_task_widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Controllers/activityLogsProvider.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../../modalClass/modals.dart';
import '../PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';
import 'loadMoreForPendingTask.dart';

// Placeholder for undefined constants
const double standardPadding = 16.0;
const Color blueDDF3 = Color(0xFFDDF3FF); // Example color
const Color whiteF4F4 = Color(0xFFF4F4F4);
const Color whiteFFFF = Color(0xFFFFFFFF);
const Color blueECFF = Color(0xFFECFFFF);
const Color greenFFC7 = Color(0xFFFFC7C7);
const FontWeight wt500 = FontWeight.w500;
const double font12 = 12.0;
const Color black1111 = Color(0xFF111111);

// Placeholder for undefined providers and models
class PendingCancelledOrderforcustomercare extends StatefulWidget {
  const PendingCancelledOrderforcustomercare({super.key});

  @override

  State<PendingCancelledOrderforcustomercare> createState() => _PendingCancelledOrderforcustomercareState();
}

class _PendingCancelledOrderforcustomercareState extends State<PendingCancelledOrderforcustomercare> {
  @override

  void initState() {
    super.initState();
    // Fetch pending tasks after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchInitalPendingTasks("CANCELLED_ORDER", context);
    });
  }
  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;

    final height = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(standardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Consumer<PendingTasksProvider>(
            //     builder: (context,provider,child) {
            //       return Row(
            //         children: [
            //           Container(
            //             width: width / 7,
            //             height: height / 17,
            //             decoration: BoxDecoration(
            //               borderRadius: BorderRadius.circular(30),
            //               border: Border.all(color: Colors.grey), // Replace with `grey9B9B`
            //               boxShadow: [
            //                 BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
            //                 BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
            //               ],
            //             ),
            //             child: TextFormField(
            //               controller: provider.pendingSearchController,
            //               decoration: InputDecoration(
            //                 prefixIcon: Icon(Icons.search, color: Colors.grey, size: width / 70),
            //                 hintText: "Search Customer Name, ID",
            //                 hintStyle: TextStyle(color: Colors.grey, fontSize: width / 125),
            //                 filled: true,
            //                 fillColor: Colors.white,
            //                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
            //               ),
            //             ),
            //           ),
            //           const SizedBox(width: 5), // Replace with `sizedBoxWT5`
            //           Consumer<PendingTasksProvider>(
            //             builder: (context, value, child) {
            //               return ElevatedButton(
            //                 style: ElevatedButton.styleFrom(
            //                   elevation: 0,
            //                   padding: EdgeInsets.zero,
            //                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            //                 ),
            //                 onPressed: () => value.selectCusFromDate(context),
            //                 child: Container(
            //                   width: width / 9.3,
            //                   height: height / 17,
            //                   decoration: BoxDecoration(
            //                     color: Colors.white,
            //                     borderRadius: BorderRadius.circular(30),
            //                     border: Border.all(color: Colors.grey),
            //                     boxShadow: [
            //                       BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
            //                       BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
            //                     ],
            //                   ),
            //                   child: Row(
            //                     mainAxisAlignment: MainAxisAlignment.center,
            //                     children: [
            //                       Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
            //                       const SizedBox(width: 8),
            //                       Text(  formatDate(value.fromDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
            //                     ],
            //                   ),
            //                 ),
            //               );
            //             },
            //           ),
            //           const SizedBox(width: 5),
            //           Consumer<PendingTasksProvider>(
            //             builder: (context, value, child) {
            //               return ElevatedButton(
            //                 style: ElevatedButton.styleFrom(
            //                   elevation: 0,
            //                   padding: EdgeInsets.zero,
            //                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            //                 ),
            //                 onPressed: () => value.selectCusToDate(context),
            //                 child: Container(
            //                   width: width / 9.3,
            //                   height: height / 17,
            //                   decoration: BoxDecoration(
            //                     color: Colors.white,
            //                     borderRadius: BorderRadius.circular(30),
            //                     border: Border.all(color: Colors.grey),
            //                     boxShadow: [
            //                       BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
            //                       BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
            //                     ],
            //                   ),
            //                   child: Row(
            //                     mainAxisAlignment: MainAxisAlignment.center,
            //                     children: [
            //                       Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
            //                       const SizedBox(width: 8),
            //                       Text( formatDate(value.toDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
            //                     ],
            //                   ),
            //                 ),
            //               );
            //             },
            //           ),
            //           const SizedBox(width: 5),
            //
            //           Consumer<PendingTasksProvider>(
            //               builder: (context, cu, _) {
            //                 return Consumer<PendingTasksProvider>(
            //                     builder: (context, val, child) {
            //                       return Container(
            //                         width: width / 9.3,
            //                         height: height / 17,
            //                         decoration: BoxDecoration(
            //                           color: Colors.white,
            //                           borderRadius: BorderRadius.circular(30),
            //                           border: Border.all(color: Colors.grey),
            //                           boxShadow: [
            //                             BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
            //                             BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
            //                           ],
            //                         ),
            //                         child:  Padding(
            //                           padding: const EdgeInsets.symmetric(horizontal: 10),
            //                           child: Center(
            //                             child: Consumer<PendingTasksProvider>(
            //                               builder:
            //                                   (context, dropdownState, child) {
            //                                 if (dropdownState
            //                                     .dateRanges.isNotEmpty &&
            //                                     !dropdownState.dateRanges
            //                                         .contains(dropdownState
            //                                         .selectedWeek)) {
            //                                   dropdownState.selectCusWeekDate(dropdownState.dateRanges.first);
            //                                 }
            //                                 return DropdownButtonHideUnderline(
            //                                   child: DropdownButton2<dynamic>(
            //                                     iconStyleData: IconStyleData(
            //                                       icon: Icon(
            //                                         Icons
            //                                             .keyboard_arrow_down_outlined,
            //                                         color: cl000000,
            //                                         size: width / 123.42857,
            //                                       ),
            //                                     ),
            //                                     isExpanded: true,
            //                                     items: dropdownState.dateRanges
            //                                         .map((item) {
            //                                       return DropdownMenuItem(
            //                                         value: item,
            //                                         child: Column(
            //                                           mainAxisAlignment:
            //                                           MainAxisAlignment
            //                                               .spaceBetween,
            //                                           crossAxisAlignment:
            //                                           CrossAxisAlignment
            //                                               .start,
            //                                           children: [
            //                                             Text(
            //                                               item,
            //                                               style: TextStyle(
            //                                                 fontSize: width / 125,
            //                                                 color: cl000000,
            //                                               ),
            //                                             ),
            //                                             const Divider(
            //                                               color: clF2F2F2,
            //                                               thickness: 1,
            //                                             ),
            //                                           ],
            //                                         ),
            //                                       );
            //                                     }).toList(),
            //                                     value: dropdownState.selectedWeek,
            //                                     onChanged: (value) {
            //                                       dropdownState.selectCusWeekDate(value);
            //                                       dropdownState.weekClear();
            //                                     },
            //                                     buttonStyleData: ButtonStyleData(
            //                                       // height: height / 18,
            //                                       width: width / 8,
            //                                     ),
            //                                     dropdownStyleData:
            //                                     DropdownStyleData(
            //                                       maxHeight: height / 3,
            //                                     ),
            //                                     menuItemStyleData:
            //                                     MenuItemStyleData(
            //                                       height: height / 12,
            //                                     ),
            //                                     selectedItemBuilder:
            //                                         (BuildContext context) {
            //                                       return dropdownState.dateRanges
            //                                           .map((item) {
            //                                         return Container(
            //                                           // height: height /
            //                                           //     18,
            //                                           // Ensuring the selected item text height matches
            //                                           alignment:
            //                                           Alignment.centerLeft,
            //                                           child: Text(
            //                                             item,
            //                                             style:
            //                                             GoogleFonts.poppins(
            //                                               color: dropdownState
            //                                                   .selectedWeek ==
            //                                                   "Select Week"
            //                                                   ? clB4B4B4
            //                                                   : cl000000,
            //                                               fontWeight:
            //                                               FontWeight.w500,
            //                                               fontSize: width / 125,
            //                                             ),
            //                                           ),
            //                                         );
            //                                       }).toList();
            //                                     },
            //                                     onMenuStateChange: (isOpen) {
            //                                       if (!isOpen) {}
            //                                     },
            //                                   ),
            //                                 );
            //                               },
            //                             ),
            //                           ),
            //                         ),
            //                       );
            //                     });
            //               }),
            //
            //           const SizedBox(width: 5),
            //           Consumer<PendingTasksProvider>(
            //               builder: (context, cu, _) {
            //                 return Consumer<PendingTasksProvider>(
            //                     builder: (context, val, child) {
            //                       return  Container(
            //                           width: width / 9.3,
            //                           height: height / 17,
            //                           decoration: BoxDecoration(
            //                             color: Colors.white,
            //                             borderRadius: BorderRadius.circular(30),
            //                             border: Border.all(color: Colors.grey),
            //                             boxShadow: [
            //                               BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
            //                               BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
            //                             ],
            //                           ),
            //                           child:  Padding(
            //                             padding: const EdgeInsets.symmetric(horizontal: 10),
            //                             child: Center(
            //                               child:Consumer<PendingTasksProvider>(
            //                                 builder:
            //                                     (context, dropdownState, child) {
            //                                   List<String> months = [
            //                                     "Select Month",
            //                                     "January",
            //                                     "February",
            //                                     "March",
            //                                     "April",
            //                                     "May",
            //                                     "June",
            //                                     "July",
            //                                     "August",
            //                                     "September",
            //                                     "October",
            //                                     "November",
            //                                     "December"
            //                                   ];
            //                                   if (months.isNotEmpty &&
            //                                       !months.contains(dropdownState
            //                                           .selectedMonth)) {
            //                                     dropdownState
            //                                         .selectMonth(months.first);
            //                                   }
            //                                   return DropdownButtonHideUnderline(
            //                                     child: DropdownButton2<dynamic>(
            //                                       iconStyleData: IconStyleData(
            //                                         icon: Icon(
            //                                           Icons
            //                                               .keyboard_arrow_down_outlined,
            //                                           color: cl000000,
            //                                           size: width / 120,
            //                                         ),
            //                                       ),
            //                                       isExpanded: true,
            //                                       items: months.map((item) {
            //                                         return DropdownMenuItem(
            //                                           value: item,
            //                                           child: Column(
            //                                             mainAxisAlignment:
            //                                             MainAxisAlignment
            //                                                 .spaceBetween,
            //                                             crossAxisAlignment:
            //                                             CrossAxisAlignment
            //                                                 .start,
            //                                             children: [
            //                                               Text(
            //                                                 item,
            //                                                 style: TextStyle(
            //                                                   fontSize: width / 125,
            //                                                   color: cl000000,
            //                                                 ),
            //                                               ),
            //                                               const Divider(
            //                                                 color: clF2F2F2,
            //                                                 thickness: 1,
            //                                               ),
            //                                             ],
            //                                           ),
            //                                         );
            //                                       }).toList(),
            //                                       value:
            //                                       dropdownState.selectedMonth,
            //                                       onChanged: (value) {
            //                                         dropdownState
            //                                             .selectMonth(value);
            //                                         dropdownState.monthClear();
            //                                       },
            //                                       buttonStyleData: ButtonStyleData(
            //                                         height: height / 5,
            //                                         width: width / 8,
            //                                       ),
            //                                       dropdownStyleData:
            //                                       DropdownStyleData(
            //                                         maxHeight: height / 3,
            //                                       ),
            //                                       menuItemStyleData:
            //                                       const MenuItemStyleData(
            //                                         // height: height / 18,
            //                                       ),
            //                                       selectedItemBuilder:
            //                                           (BuildContext context) {
            //                                         return months.map((item) {
            //                                           return Container(
            //                                             height: height /
            //                                                 18, // Ensuring the selected item text height matches
            //                                             alignment:
            //                                             Alignment.centerLeft,
            //                                             child: Text(
            //                                               item,
            //                                               style:
            //                                               GoogleFonts.poppins(
            //                                                 color: dropdownState
            //                                                     .selectedMonth == "Select Month"
            //                                                     ? clB4B4B4
            //                                                     : cl000000,
            //                                                 fontWeight: FontWeight.w500,
            //                                                 fontSize: width / 125,
            //                                               ),
            //                                             ),
            //                                           );
            //                                         }).toList();
            //                                       },
            //                                       onMenuStateChange: (isOpen) {
            //                                         if (!isOpen) {}
            //                                       },
            //                                     ),
            //                                   );
            //                                 },
            //                               ),
            //                             ),
            //                           ));
            //                     });
            //               }),
            //
            //           sizedBoxWT5,
            //           sizedBoxWT5,
            //           Consumer<PendingTasksProvider>(
            //             builder: (context, value100, child) {
            //               return buildDropdownField(
            //                 'Select region',
            //                 value100.regionModelList.map((e) => e.regionName).toList(),
            //                 value100.selectedPendingTaskRegion,
            //                     (value) {
            //                   value100.selectedPendingTaskRegion.value = value;
            //                   value100.fetchRoutesByRegion(value!);
            //                   print("Selected status: $value");
            //                 },
            //                 width / 9.3,
            //                 height / 17,
            //                 baseIconSize,
            //                 baseFontSize,
            //               );
            //             },
            //           ),
            //           sizedBoxWT5,
            //           Consumer<PendingTasksProvider>(
            //             builder: (context, value123, child) {
            //               return buildDropdownField(
            //                 'Select Route',
            //                 value123.routeList,
            //                 value123.selectedPendingTaskRoute, (value) {
            //                 value123.selectedPendingTaskRoute.value = value;
            //                 print("Selected status: $value");
            //               },
            //                 width / 9.3,
            //                 height / 17,
            //                 baseIconSize,
            //                 baseFontSize,
            //               );
            //             },
            //           ),
            //           sizedBoxWT5,
            //
            //
            //           const SizedBox(width: 5),
            //           Consumer<PendingTasksProvider>(
            //               builder: (context,value100,child) {
            //                 return ElevatedButton(
            //                   style: ElevatedButton.styleFrom(
            //                     elevation: 0,
            //                     padding: EdgeInsets.zero,
            //                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            //                   ),
            //                   onPressed: () {
            //                     value100.fetchInitalPendingTasks("CANCELLED_ORDER");
            //
            //                     // Implement search logic here using the filter values
            //                   },
            //                   child: Container(
            //                     width: width / 10.7,
            //                     height: height / 17,
            //                     decoration: BoxDecoration(
            //                       color: Colors.blue, // Replace with `blue3F9D`
            //                       borderRadius: BorderRadius.circular(28),
            //                       boxShadow: [
            //                         BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
            //                         BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
            //                       ],
            //                     ),
            //                     child: Row(
            //                       mainAxisAlignment: MainAxisAlignment.center,
            //                       children: [
            //                         Icon(Icons.search, color: Colors.white, size: width / 50),
            //                         const SizedBox(width: 5),
            //                         Text("Search", style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500, color: Colors.white)),
            //                       ],
            //                     ),
            //                   ),
            //                 );
            //               }
            //           ),
            //           const SizedBox(width: 5),
            //           Consumer<PendingTasksProvider>(
            //               builder: (context,value10,child) {
            //                 return ElevatedButton(
            //                   style: ElevatedButton.styleFrom(
            //                     elevation: 0,
            //                     padding: EdgeInsets.zero,
            //                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            //                   ),
            //                   onPressed: () {
            //
            //                     value10.resetAndFetchPendingTaskProvider("CANCELLED_ORDER");
            //                     // Reset filters or reload data
            //                   },
            //                   child: Container(
            //                     width: width / 38,
            //                     height: height / 17,
            //                     decoration: BoxDecoration(
            //                       shape: BoxShape.circle,
            //                       color: Colors.blue, // Replace with `blue3F9D`
            //                       boxShadow: [
            //                         BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
            //                         BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
            //                       ],
            //                     ),
            //                     child: Icon(Icons.replay, color: Colors.white, size: width / 50),
            //                   ),
            //                 );
            //               }
            //           ),
            //         ],
            //       );
            //     }
            // ),
            // const SizedBox(height: 20,),
      
      
            // Consumer<PendingTasksProvider>(
            //   builder: (context, val, _) {
            //     final headings = [
            //       "SL.No", "Region", "Route", "Customer Name",
            //       "Customer ID", "Phone Number", "Customer Message", "Date", "Time",
            //       "Forwarded By", "Reason",
            //     ];
            //
            //     // Map pendingTasks to table rows
            //     final List<TableRow> dataRows = [];
            //     for (int index = 0; index < val.pendingTaskList.length; index++) {
            //       final task = val.pendingTaskList[index];
            //       final rowData = [
            //         "${index + 1}", // SL.No
            //         task.customerRegion,
            //         task.customerRoute,
            //         task.customerName,
            //         task.customerId,
            //         task.customerMainPhoneNumber,
            //         task.customerMessage.isEmpty ? "----------" : task.customerMessage,
            //         task.date,
            //         task.time,
            //         task.agentName,
            //         task.cancellationReason, // Placeholder for Called By
            //     // Placeholder for Status
            //       ];
            //       dataRows.add(
            //         _buildTableRow(
            //           rowData,
            //           isHeading: false,
            //           isOddRow: index % 2 == 1,
            //             rowIndex: index
            //
            //         ),
            //       );
            //     }
            //
            //     return SingleChildScrollView(
            //       scrollDirection: Axis.horizontal,
            //       child: SingleChildScrollView(
            //         scrollDirection: Axis.vertical,
            //         child: Table(
            //           border: const TableBorder.symmetric(
            //             inside: BorderSide(color: Colors.transparent, width: 1),
            //           ),
            //           columnWidths: {
            //             for (int i = 0; i < headings.length; i++) i: const FixedColumnWidth(150),
            //           },
            //           children: [
            //             _buildTableRow(headings, isHeading: true),
            //             ...dataRows,
            //           ],
            //         ),
            //       ),
            //     );
            //   },
            // ),
            Flexible(
              fit: FlexFit.tight,
              child: Consumer3<PendingTasksProvider,CustomerCareWebMainProvider,ActivityLogsProvider>(
                builder: (context, val,val2,val3, child) {
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: tableblue,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          height: 54,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: width / 19,
                                child: Text(
                                  "SL.No",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 8,
                                child: Text(
                                  "Region",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 9,
                                child: Text(
                                  "Route",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 9,
                                child: Text(
                                  "Agent Name",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 7,
                                child: Text(
                                  "Customer type",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 10,
                                child: Text(
                                  "Customer Name",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 9,
                                child: Text(
                                  "Customer ID",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 9,
                                child: Text(
                                  "Mobile Number",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 9.5,
                                child: Text(
                                  "Service Day",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 9.5,
                                child: Text(
                                  "DSR Bottles",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 9,
                                child: Text(
                                  "Building Name",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 8,
                                child: Text(
                                  "Floor Number",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 9,
                                child: Text(
                                  "Room Number",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 6,
                                child: Text(
                                  "Products",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 6,
                                child: Text(
                                  "Quantity",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 10,
                                child: Text(
                                  "Payment Type",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 10,
                                child: Text(
                                  "Urgent Order",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 10,
                                child: Text(
                                  "Date Of Order",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 10,
                                child: Text(
                                  "Time Of Order",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 10,
                                child: Text(
                                  "Customer Message",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 10,
                                child: Text(
                                  "Assigned To",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 10,
                                child: Text(
                                  "Date Of Delivery",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 10,
                                child: Text(
                                  "Edit",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              // SizedBox(
                              //   width: width / 9,
                              //   child: Row(
                              //     mainAxisAlignment: MainAxisAlignment.start,
                              //     children: [
                              //       Text(
                              //         "Delivery Status",
                              //         style: GoogleFonts.poppins(
                              //           color: Colors.black,
                              //           fontWeight: FontWeight.w500,
                              //           fontSize: width / 120,
                              //         ),
                              //       ),
                              //       SizedBox(width: 8),
                              //       Image.asset(
                              //         "assets/images/sort icon.png",
                              //         scale: height / 125,
                              //       ),
                              //     ],
                              //   ),
                              // ),
                            ],
                          ),
                        ),
                        Flexible(
                          fit: FlexFit.tight,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.vertical,
                            child: Consumer<PendingTasksProvider>(
                              builder: (context, tValue, _) {
                                return Table(
                                  columnWidths: {
                                    0: FixedColumnWidth(width / 19), // SL.No
                                    1: FixedColumnWidth(width / 8), // Region
                                    2: FixedColumnWidth(width / 9), // Route
                                    3: FixedColumnWidth(width / 9), // Agent Name
                                    4: FixedColumnWidth(width / 7), // Customer type
                                    5: FixedColumnWidth(width / 10), // Customer Name
                                    6: FixedColumnWidth(width / 9), // Customer ID
                                    7: FixedColumnWidth(width / 9), // Mobile Number
                                    8: FixedColumnWidth(width / 9.5), // Service Day
                                    9: FixedColumnWidth(width / 9.5), // DSR Bottles
                                    10: FixedColumnWidth(width / 9), // Building Name
                                    11: FixedColumnWidth(width / 8), // Floor Number
                                    12: FixedColumnWidth(width / 9), // Room Number
                                    13: FixedColumnWidth(width / 6), // Products
                                    14: FixedColumnWidth(width / 6), // Quantity
                                    15: FixedColumnWidth(width / 10), // Payment Type
                                    16: FixedColumnWidth(width / 10), // Urgent Order
                                    17: FixedColumnWidth(width / 10), // Date Of Order
                                    18: FixedColumnWidth(width / 10), // Time Of Order
                                    19: FixedColumnWidth(width / 10), // Customer Message
                                    20: FixedColumnWidth(width / 10), // Assigned To
                                    21: FixedColumnWidth(width / 10), // Date Of Delivery
                                    22: FixedColumnWidth(width / 10), // Edit
                                    // 23: FixedColumnWidth(width / 9), // Delivery Status
                                  },
                                  children: List.generate(tValue.pendingTaskList.length, (index) {
                                    var activity = tValue.pendingTaskList[index];
                                    Color colorRow = index.isEven ? Colors.white : whiteF4F4;
      
                                    // Collect all products with non-zero quantities
                                    List<Map<String, dynamic>> productsList = [];
      
                                    // Accessories
                                    for (var product in val2.accessoriesListNew) {
                                      var matchedProduct = activity.productModel.firstWhere(
                                            (p) => p.productID == product.productId,
                                        orElse: () => SelectedProduct(productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                      );
                                      if (matchedProduct.quantity > 0) {
                                        productsList.add({
                                          'name': product.productName,
                                          'quantity': matchedProduct.quantity.toString(),
                                        });
                                      }
                                    }
      
                                    // Pet Bottles
                                    for (var product in val2.petBottlesListNew) {
                                      var matchedProduct = activity.productModel.firstWhere(
                                            (p) => p.productID == product.productId,
                                        orElse: () => SelectedProduct(productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                      );
                                      if (matchedProduct.quantity > 0) {
                                        productsList.add({
                                          'name': product.productName,
                                          'quantity': matchedProduct.quantity.toString(),
                                        });
                                      }
                                    }
      
                                    // Five Gallon
                                    for (var product in val2.fiveGallonListNew) {
                                      var matchedProduct = activity.productModel.firstWhere(
                                            (p) => p.productID == product.productId,
                                        orElse: () => SelectedProduct(productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                      );
                                      if (matchedProduct.quantity > 0) {
                                        productsList.add({
                                          'name': product.productName,
                                          'quantity': matchedProduct.quantity.toString(),
                                        });
                                      }
                                    }
      
                                    return TableRow(
                                      decoration: BoxDecoration(color: colorRow),
                                      children: [
                                        tableCellText((activity.sl).toString(), width, height, customHeight: height / 20),
                                        tableCellText(activity.customerRegion, width, height),
                                        tableCellText(activity.customerRoute, width, height),
                                        tableCellText(activity.agentName, width, height),
                                        tableCellText(activity.customerCategory, width, height),
                                        tableCellText(activity.customerName, width, height),
                                        tableCellText(activity.customerId, width, height),
                                        tableCellText(
                                          activity.customerPhoneNumber.isNotEmpty
                                              ? "${activity.customerPhoneNumber[0]}"
                                              : "N/A",
                                          width,
                                          height,
                                        ),
                                        tableCellText(activity.deliveryDay, width, height),
                                        tableCellText(activity.dsrBottles, width, height),
                                        tableCellText(activity.customerBuildingName, width, height),
                                        tableCellText(activity.customerFloorNo, width, height),
                                        tableCellText(activity.customerRoomNo, width, height),
                                        // Products Column with Vertical List
                                        TableCell(
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            height: activity.productModel.isNotEmpty ? null : height / 15, // Dynamic height for multiple products
                                            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                            child: productsList.isNotEmpty
                                                ? Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: productsList.map((product) {
                                                return Padding(
                                                  padding: EdgeInsets.symmetric(vertical: 2),
                                                  child: Text(
                                                    product['name'],
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: width / 140,
                                                    ),
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                );
                                              }).toList(),
                                            )
                                                : Text(
                                              "No Products",
                                              style: GoogleFonts.poppins(
                                                color: Colors.grey,
                                                fontWeight: FontWeight.w400,
                                                fontSize: width / 140,
                                              ),
                                            ),
                                          ),
                                        ),
                                        // Quantity Column with Vertical List
                                        TableCell(
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            height: productsList.isNotEmpty ? null : height / 15, // Dynamic height for multiple quantities
                                            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                            child: productsList.isNotEmpty
                                                ? Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: productsList.map((product) {
                                                return Padding(
                                                  padding: EdgeInsets.symmetric(vertical: 2),
                                                  child: Text(
                                                    product['quantity'],
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: width / 140,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                );
                                              }).toList(),
                                            )
                                                : Text(
                                              "—",
                                              style: GoogleFonts.poppins(
                                                color: Colors.grey,
                                                fontWeight: FontWeight.w400,
                                                fontSize: width / 140,
                                              ),
                                            ),
                                          ),
                                        ),
                                        tableCellText(activity.paymentType, width, height),
                                        tableCellText(activity.urgentOrder ? "Yes" : "No", width, height),
                                        tableCellText(activity.date, width, height),
                                        tableCellText(activity.time, width, height),
                                        tableCellText(activity.customerMessage, width, height),
                                        tableCellText(activity.assignedTo, width, height),
                                        tableCellText(
                                              () {
                                            if (activity.phoneOrderDeliveryDate == null || activity.phoneOrderDeliveryDate.isEmpty) {
                                              return "N/A";
                                            }
                                            try {
                                              final parsedDate = DateTime.parse(activity.phoneOrderDeliveryDate);
                                              return DateFormat('dd-MM-yyyy').format(parsedDate);
                                            } catch (e) {
                                              print('Error parsing date: ${activity.phoneOrderDeliveryDate}, Error: $e');
                                              return "Invalid Date";
                                            }
                                          }(),
                                          width,
                                          height,
                                        ),
                                        TableCell(
                                          child: InkWell(
                                            onTap: () async {
                                              val2.updatePhoneOrder(activity);
                                              val3.selectedCustomerRegion = activity.customerRegion;
                                              val3.selectedCustomerID = activity.customerId;
                                              val3.selectedCustomerRouteId = activity.customerRoute;

                                              var customers = await val2.fetchCustomerDetails(activity.customerMainPhoneNumber);
                                              callNext(
                                                PhoneOrderPage_CustomerCareWeb(
                                                  region: activity.customerRegion,
                                                  cusID: activity.customerId,
                                                  docID: activity.id,
                                                  isEdit: true, routeId: activity.customerRoute,
                                                ),
                                                context,
                                              );
                                            },
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Container(
                                                width: width / 18,
                                                height: height / 26,
                                                decoration: BoxDecoration(
                                                  color: Colors.blueAccent,
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: "Edit",
                                                    fontSize: width / 135,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        // TableCell(
                                        //   child: Container(
                                        //     alignment: Alignment.centerLeft,
                                        //     height: height / 15,
                                        //     child: Container(
                                        //       width: width / 18,
                                        //       height: height / 26,
                                        //       decoration: BoxDecoration(
                                        //         color: activity.customerStatus.trim().toLowerCase() == "delivered" ? webFC7 : webBC8,
                                        //         borderRadius: BorderRadius.circular(12),
                                        //       ),
                                        //       child: Center(
                                        //         child: Text_Widget(
                                        //           text: activity.customerStatus,
                                        //           fontSize: width / 135,
                                        //           color: Colors.black,
                                        //           fontweight: FontWeight.w500,
                                        //         ),
                                        //       ),
                                        //     ),
                                        //   ),
                                        // ),
                                      ],
                                    );
                                  }),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
      
          ///asa
            PaginationForPendingTaskWidget(callType: "SERVICE_REQUEST")
      
          ],
        ),
      ),
    );
  }

  Widget tableCellText(String text, double width, double height,
      {double? customHeight}) {
    return TableCell(
      child: Container(
        alignment: Alignment.centerLeft,
        height: customHeight ?? height / 15,
        child: Text(
          text,
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: width / 135,
          ),
        ),
      ),
    );
  }


  TableRow _buildTableRow(
      List<String> cells, {
        required bool isHeading,
        bool isOddRow = false,
        int? rowIndex, // Add rowIndex parameter
      }) {
    return TableRow(
      decoration: BoxDecoration(
        color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
      ),
      children: cells.asMap().entries.map((entry) {
        final cell = entry.value;
        final cellIndex = entry.key; // This is the column index
        Widget content;

        // Use Consumer at a higher level to handle both "Pending" and "Completed"
        content = Consumer<PendingTasksProvider>(
          builder: (context, value1, child) {
            // Use rowIndex to access the task

            final task = rowIndex != null ? value1.pendingTaskList[rowIndex] : null;
            if (cell == "Pending") {
              print("sdfsdfsdf");
              return InkWell(
                onTap: () {
                  print(task!.calledStatus);

                  if (task != null) {
                    value1.cancelledOrderAlert(context,task.calledStatus, task.id);

                    // value1.changeCallingStatusCancelledOrder(); // Assume id exists in task
                  }
                },
                child: Container(
                  width: 95,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                  decoration: BoxDecoration(
                    color: Color(0xff008ED0),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    cell,
                    style: GoogleFonts.poppins(
                      fontWeight: wt500,
                      fontSize: font12,
                      color: clF2F2F2,
                    ),
                  ),
                ),
              );
            } else if (cell == "Completed") {
              return InkWell(
                onTap: () {

                  print("asdffbcccc");

                  if (task != null) {
                    print("lllalaalla");

                    value1.changeCallingStatusCancelledOrder(task.calledStatus, task.id); // Allow status change
                  }
                },
                child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                  decoration: BoxDecoration(
                    color: Color(0xFFC7FFC7),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    cell,
                    style: GoogleFonts.poppins(
                      fontWeight: wt500,
                      fontSize: font12,
                      color: black1111,
                    ),
                  ),
                ),
              );
            } else if (cell == "Called") {
              return Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                decoration: BoxDecoration(
                  color: Color(0xFFADD8E6),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  cell,
                  style: GoogleFonts.poppins(
                    fontWeight: wt500,
                    fontSize: font12,
                    color: black1111,
                  ),
                ),
              );
            } else {
              return Text(
                cell,
                textAlign: TextAlign.center,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontWeight: wt500,
                  fontSize: font12,
                  color: black1111,
                ),
              );
            }
          },
        );

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: content,
        );
      }).toList(),
    );
  }

  // Placeholder implementations for undefined widgets
  Widget buildSearchField() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search...',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }

  List<Widget> buildDateFields(BuildContext context, MainProvider mProvider) {
    return [
      TextField(
        decoration: InputDecoration(
          hintText: 'Start Date',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),
      TextField(
        decoration: InputDecoration(
          hintText: 'End Date',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),
    ];
  }

  Widget buildDropdownField(
      String label,
      List<String> items,
      ValueNotifier<String?> selectedValueNotifier,
      Function(String?) onChanged,
      double width,
      double height,
      double fontSize,
      double iconSize,
      ) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: Colors.white,
        border: Border.all(color: const Color(0xFF9B9B9B)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 6,
            spreadRadius: -0.25,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: ValueListenableBuilder<String?>(
              valueListenable: selectedValueNotifier,
              builder: (context, selectedValue, child) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: DropdownButton<String>(
                    hint: Text(
                      label,
                      style: TextStyle(
                        fontSize: fontSize,
                        color: Colors.black,
                      ),
                    ),
                    value: selectedValue,
                    isExpanded: true,
                    underline: Container(),
                    icon: Icon(Icons.keyboard_arrow_down, size: iconSize),
                    onChanged: (value) {
                      selectedValueNotifier.value = value;
                      onChanged(value);
                    },
                    items: items.map((String item) {
                      return DropdownMenuItem<String>(
                        value: item,
                        child: Text(
                          item,
                          style: TextStyle(
                            fontSize: fontSize,
                            color: Colors.black,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSearchButton() {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      ),
      child: const Text('Search'),
    );
  }

  Widget buildReplayButton(MainProvider mProvider) {
    return IconButton(
      icon: const Icon(Icons.refresh),
      onPressed: () {
        // Reset filters or reload data
      },
    );
  }
}

class NoBouncingScrollBehavior extends ScrollBehavior {
  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const ClampingScrollPhysics(); // Clamps scrolling to content bounds
  }
}