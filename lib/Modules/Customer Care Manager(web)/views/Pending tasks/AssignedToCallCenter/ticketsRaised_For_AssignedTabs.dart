// import 'package:dropdown_button2/dropdown_button2.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import '../../../../../Constants/SizedBox.dart';
// import '../../../../../Constants/fontSize.dart';
// import '../../../../../Constants/fontWeights.dart';
// import '../../../../../Constants/myColors.dart';
// import '../../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
// import '../../../../Customer Care (Web)/Controllers/pendingTasksProvider.dart';
// import '../../../../Customer Care (Web)/Controllers/testPaginationProvider.dart';
// import '../../../../../Widgets/textWidget/texts_Widget.dart';
// import '../../../../Customer Care (Web)/views/PendingTasksForCustomerCare/pending_task_location_task_widget.dart';
// import '../../../widgets/widget_for_customer_care_manager.dart';
//
// class TicketsRaisedForAssignedToTabs extends StatefulWidget {
//   const TicketsRaisedForAssignedToTabs({super.key});
//
//   @override
//   _TicketsRaisedForAssignedToTabsState createState() => _TicketsRaisedForAssignedToTabsState();
// }
//
// class _TicketsRaisedForAssignedToTabsState extends State<TicketsRaisedForAssignedToTabs> {
//   @override
//   void initState() {
//     super.initState();
//     // Call fetchPendingTasks when the widget is first initialized
//
//   }
//
//   double calculateFontSize(double screenWidth) {
//     if (screenWidth > 1200) return 14;
//     if (screenWidth > 800) return 12;
//     if (screenWidth > 600) return 11;
//     return 10;
//   }
//
//   double calculateIconSize(double screenWidth) {
//     if (screenWidth > 1200) return 18;
//     if (screenWidth > 800) return 10;
//     if (screenWidth > 600) return 8;
//     return 10;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context);
//     var width=MediaQuery.of(context).size.width;
//
//     final height = MediaQuery.of(context).size.height;
//     double screenWidth = MediaQuery.of(context).size.width;
//     double screenHeight = MediaQuery.of(context).size.height;
//     double baseFontSize = (screenWidth / 1920) * 14;
//     double baseIconSize = (screenWidth / 1920) * 20;
//     double basePadding = (screenWidth / 1920) * 10;
//
//     return Column(
//       children: [
//         Consumer<PendingTasksProvider>(
//             builder: (context,provider,child) {
//               return Row(
//                 children: [
//                   Container(
//                     width: width / 5.5,
//                     height: height / 17,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(30),
//                       border: Border.all(color: Colors.grey), // Replace with `grey9B9B`
//                       boxShadow: [
//                         BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
//                         BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
//                       ],
//                     ),
//                     child: TextFormField(
//                       controller: provider.pendingSearchController,
//                       decoration: InputDecoration(
//                         prefixIcon: Icon(Icons.search, color: Colors.grey, size: width / 70),
//                         hintText: "Search Customer Name, ID",
//                         hintStyle: TextStyle(color: Colors.grey, fontSize: width / 125),
//                         filled: true,
//                         fillColor: Colors.white,
//                         border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 5), // Replace with `sizedBoxWT5`
//                   Consumer<PendingTasksProvider>(
//                     builder: (context, value, child) {
//                       return ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           elevation: 0,
//                           padding: EdgeInsets.zero,
//                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//                         ),
//                         onPressed: () => value.selectCusFromDate(context),
//                         child: Container(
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
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
//                               SizedBox(width: 8),
//                               Text(  formatDate(value.fromDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                   SizedBox(width: 5),
//                   Consumer<PendingTasksProvider>(
//                     builder: (context, value, child) {
//                       return ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           elevation: 0,
//                           padding: EdgeInsets.zero,
//                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//                         ),
//                         onPressed: () => value.selectCusToDate(context),
//                         child: Container(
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
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
//                               SizedBox(width: 8),
//                               Text( formatDate(value.toDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                   SizedBox(width: 5),
//
//                   Consumer<PendingTasksProvider>(
//                       builder: (context, cu, _) {
//                         return Consumer<PendingTasksProvider>(
//                             builder: (context, val, child) {
//                               return Container(
//                                 width: width / 9.3,
//                                 height: height / 17,
//                                 decoration: BoxDecoration(
//                                   color: Colors.white,
//                                   borderRadius: BorderRadius.circular(30),
//                                   border: Border.all(color: Colors.grey),
//                                   boxShadow: [
//                                     BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
//                                     BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
//                                   ],
//                                 ),
//                                 child:  Padding(
//                                   padding: const EdgeInsets.symmetric(horizontal: 10),
//                                   child: Center(
//                                     child: Consumer<PendingTasksProvider>(
//                                       builder:
//                                           (context, dropdownState, child) {
//                                         if (dropdownState
//                                             .dateRanges.isNotEmpty &&
//                                             !dropdownState.dateRanges
//                                                 .contains(dropdownState
//                                                 .selectedWeek)) {
//                                           dropdownState.selectCusWeekDate(dropdownState.dateRanges.first);
//                                         }
//                                         return DropdownButtonHideUnderline(
//                                           child: DropdownButton2<dynamic>(
//                                             iconStyleData: IconStyleData(
//                                               icon: Icon(
//                                                 Icons
//                                                     .keyboard_arrow_down_outlined,
//                                                 color: cl000000,
//                                                 size: width / 123.42857,
//                                               ),
//                                             ),
//                                             isExpanded: true,
//                                             items: dropdownState.dateRanges
//                                                 .map((item) {
//                                               return DropdownMenuItem(
//                                                 value: item,
//                                                 child: Column(
//                                                   mainAxisAlignment:
//                                                   MainAxisAlignment
//                                                       .spaceBetween,
//                                                   crossAxisAlignment:
//                                                   CrossAxisAlignment
//                                                       .start,
//                                                   children: [
//                                                     Text(
//                                                       item,
//                                                       style: TextStyle(
//                                                         fontSize: width / 125,
//                                                         color: cl000000,
//                                                       ),
//                                                     ),
//                                                     const Divider(
//                                                       color: clF2F2F2,
//                                                       thickness: 1,
//                                                     ),
//                                                   ],
//                                                 ),
//                                               );
//                                             }).toList(),
//                                             value: dropdownState.selectedWeek,
//                                             onChanged: (value) {
//                                               dropdownState.selectCusWeekDate(value);
//                                               dropdownState.weekClear();
//                                             },
//                                             buttonStyleData: ButtonStyleData(
//                                               // height: height / 18,
//                                               width: width / 8,
//                                             ),
//                                             dropdownStyleData:
//                                             DropdownStyleData(
//                                               maxHeight: height / 3,
//                                             ),
//                                             menuItemStyleData:
//                                             MenuItemStyleData(
//                                               height: height / 12,
//                                             ),
//                                             selectedItemBuilder:
//                                                 (BuildContext context) {
//                                               return dropdownState.dateRanges
//                                                   .map((item) {
//                                                 return Container(
//                                                   // height: height /
//                                                   //     18,
//                                                   // Ensuring the selected item text height matches
//                                                   alignment:
//                                                   Alignment.centerLeft,
//                                                   child: Text(
//                                                     item,
//                                                     style:
//                                                     GoogleFonts.poppins(
//                                                       color: dropdownState
//                                                           .selectedWeek ==
//                                                           "Select Week"
//                                                           ? clB4B4B4
//                                                           : cl000000,
//                                                       fontWeight:
//                                                       FontWeight.w500,
//                                                       fontSize: width / 125,
//                                                     ),
//                                                   ),
//                                                 );
//                                               }).toList();
//                                             },
//                                             onMenuStateChange: (isOpen) {
//                                               if (!isOpen) {}
//                                             },
//                                           ),
//                                         );
//                                       },
//                                     ),
//                                   ),
//                                 ),
//                               );
//                             });
//                       }),
//
//                   SizedBox(width: 5),
//                   Consumer<PendingTasksProvider>(
//                       builder: (context, cu, _) {
//                         return Consumer<PendingTasksProvider>(
//                             builder: (context, val, child) {
//                               return  Container(
//                                   width: width / 9.3,
//                                   height: height / 17,
//                                   decoration: BoxDecoration(
//                                     color: Colors.white,
//                                     borderRadius: BorderRadius.circular(30),
//                                     border: Border.all(color: Colors.grey),
//                                     boxShadow: [
//                                       BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
//                                       BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
//                                     ],
//                                   ),
//                                   child:  Padding(
//                                     padding: const EdgeInsets.symmetric(horizontal: 10),
//                                     child: Center(
//                                       child:Consumer<PendingTasksProvider>(
//                                         builder:
//                                             (context, dropdownState, child) {
//                                           List<String> months = [
//                                             "Select Month",
//                                             "January",
//                                             "February",
//                                             "March",
//                                             "April",
//                                             "May",
//                                             "June",
//                                             "July",
//                                             "August",
//                                             "September",
//                                             "October",
//                                             "November",
//                                             "December"
//                                           ];
//                                           if (months.isNotEmpty &&
//                                               !months.contains(dropdownState
//                                                   .selectedMonth)) {
//                                             dropdownState
//                                                 .selectMonth(months.first);
//                                           }
//                                           return DropdownButtonHideUnderline(
//                                             child: DropdownButton2<dynamic>(
//                                               iconStyleData: IconStyleData(
//                                                 icon: Icon(
//                                                   Icons
//                                                       .keyboard_arrow_down_outlined,
//                                                   color: cl000000,
//                                                   size: width / 120,
//                                                 ),
//                                               ),
//                                               isExpanded: true,
//                                               items: months.map((item) {
//                                                 return DropdownMenuItem(
//                                                   value: item,
//                                                   child: Column(
//                                                     mainAxisAlignment:
//                                                     MainAxisAlignment
//                                                         .spaceBetween,
//                                                     crossAxisAlignment:
//                                                     CrossAxisAlignment
//                                                         .start,
//                                                     children: [
//                                                       Text(
//                                                         item,
//                                                         style: TextStyle(
//                                                           fontSize: width / 125,
//                                                           color: cl000000,
//                                                         ),
//                                                       ),
//                                                       const Divider(
//                                                         color: clF2F2F2,
//                                                         thickness: 1,
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 );
//                                               }).toList(),
//                                               value:
//                                               dropdownState.selectedMonth,
//                                               onChanged: (value) {
//                                                 dropdownState
//                                                     .selectMonth(value);
//                                                 dropdownState.monthClear();
//                                               },
//                                               buttonStyleData: ButtonStyleData(
//                                                 height: height / 5,
//                                                 width: width / 8,
//                                               ),
//                                               dropdownStyleData:
//                                               DropdownStyleData(
//                                                 maxHeight: height / 3,
//                                               ),
//                                               menuItemStyleData:
//                                               const MenuItemStyleData(
//                                                 // height: height / 18,
//                                               ),
//                                               selectedItemBuilder:
//                                                   (BuildContext context) {
//                                                 return months.map((item) {
//                                                   return Container(
//                                                     height: height /
//                                                         18, // Ensuring the selected item text height matches
//                                                     alignment:
//                                                     Alignment.centerLeft,
//                                                     child: Text(
//                                                       item,
//                                                       style:
//                                                       GoogleFonts.poppins(
//                                                         color: dropdownState
//                                                             .selectedMonth == "Select Month"
//                                                             ? clB4B4B4
//                                                             : cl000000,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontSize: width / 125,
//                                                       ),
//                                                     ),
//                                                   );
//                                                 }).toList();
//                                               },
//                                               onMenuStateChange: (isOpen) {
//                                                 if (!isOpen) {}
//                                               },
//                                             ),
//                                           );
//                                         },
//                                       ),
//                                     ),
//                                   ));
//                             });
//                       }),
//
//                   sizedBoxWT5,
//                   sizedBoxWT5,
//                   Consumer<PendingTasksProvider>(
//                     builder: (context, value100, child) {
//                       return buildDropdownField(
//                         'Select region',
//                         value100.regionModelList.map((e) => e.regionName).toList(),
//                         value100.selectedPendingTaskRegion,
//                             (value) {
//                           value100.selectedPendingTaskRegion.value = value;
//                           value100.fetchRoutesByRegion(value!);
//                           print("Selected status: $value");
//                         },
//                         width / 9.3,
//                         height / 17,
//                         baseIconSize,
//                         baseFontSize,
//                       );
//                     },
//                   ),
//                   sizedBoxWT5,
//                   Consumer<PendingTasksProvider>(
//                     builder: (context, value123, child) {
//                       return buildDropdownField(
//                         'Select Route',
//                         value123.routeList,
//                         value123.selectedPendingTaskRoute, (value) {
//                         value123.selectedPendingTaskRoute.value = value;
//                         print("Selected status: $value");
//                       },
//                         width / 9.3,
//                         height / 17,
//                         baseIconSize,
//                         baseFontSize,
//                       );
//                     },
//                   ),
//                   sizedBoxWT5,
//
//
//                   SizedBox(width: 5),
//                   Consumer<PendingTasksProvider>(
//                       builder: (context,value100,child) {
//                         return ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             elevation: 0,
//                             padding: EdgeInsets.zero,
//                             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//                           ),
//                           onPressed: () {
//                             value100.fetchInitalPendingTasks("TICKET");
//
//                             // Implement search logic here using the filter values
//                           },
//                           child: Container(
//                             width: width / 10.7,
//                             height: height / 17,
//                             decoration: BoxDecoration(
//                               color: Colors.blue, // Replace with `blue3F9D`
//                               borderRadius: BorderRadius.circular(28),
//                               boxShadow: [
//                                 BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
//                                 BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
//                               ],
//                             ),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Icon(Icons.search, color: Colors.white, size: width / 50),
//                                 SizedBox(width: 5),
//                                 Text("Search", style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500, color: Colors.white)),
//                               ],
//                             ),
//                           ),
//                         );
//                       }
//                   ),
//                   SizedBox(width: 5),
//                   Consumer<PendingTasksProvider>(
//                       builder: (context,value10,child) {
//                         return ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             elevation: 0,
//                             padding: EdgeInsets.zero,
//                             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//                           ),
//                           onPressed: () {
//
//                             value10.resetAndFetchPendingTaskProvider("TICKET");
//                             // Reset filters or reload data
//                           },
//                           child: Container(
//                             width: width / 38,
//                             height: height / 17,
//                             decoration: BoxDecoration(
//                               shape: BoxShape.circle,
//                               color: Colors.blue, // Replace with `blue3F9D`
//                               boxShadow: [
//                                 BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
//                                 BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
//                               ],
//                             ),
//                             child: Icon(Icons.replay, color: Colors.white, size: width / 50),
//                           ),
//                         );
//                       }
//                   ),
//                 ],
//               );
//             }
//         ),
//             sizedBoxHT20,
//         Flexible(
//           fit: FlexFit.tight,
//           child: SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Consumer<PendingTasksProvider>( // Changed to PaginationProviderTest
//               builder: (context, val, _) {
//                 final headings = [
//                   "SL.No", "Region", "Route", "Forwarded by", "Customer Type",
//                   "Customer Name", "Customer ID", "Mobile Number", "Service Day", "Building Name", "Floor Number",
//                   "Room Number", "Ticket Raised Date", "Ticket Raised Time", "Complaint Category", "Complaint", "Customer Message",
//                   "Assigned to", "Remarks", "Edit",  "Agent", "Date", "Time"
//                 ];
//
//                 final List<TableRow> dataRows = [];
//                 for (int index = 0; index < val.filterpendingTaskList.length; index++) {
//                   final task = val.filterpendingTaskList[index];
//                   final rowData = [
//                     "${index + 1}", // SL.No
//                     task.customerRegion,
//                     task.customerRoute,
//                     task.forwardedByName,
//                     "Residence Customer", // Placeholder (update if customer type available)
//                     task.customerName,
//                     task.customerId,
//                     task.customerPhoneNumber,
//                     "Monday", // Placeholder (update if service day available)
//                     task.customerBuildingName.isEmpty ? "----------" : task.customerBuildingName,
//                     task.customerFloorNo.isEmpty ? "----------" : task.customerFloorNo,
//                     task.customerRoomNo.isEmpty ? "----------" : task.customerRoomNo,
//                     task.date,
//                     task.time,
//                     "Five Gallon Bottle", // Placeholder (update if category available)
//                     task.complaintBrief.isEmpty ? "----------" : task.complaintBrief, // Using complaintBrief for Complaint
//                     task.customerMessage.isEmpty ? "----------" : task.customerMessage,
//                     "Service Technician", // Placeholder (update if assigned to available)
//                     "----------", // Placeholder for Remarks
//                     "Edit", // Action button
//                     // "Pending", // Placeholder (update if status available)
//                     task.forwardedByName, // Using forwardedByName for Agent (update if separate data exists)
//                     task.date, // Reusing date (update if separate date available)
//                     task.time, // Reusing time (update if separate time available)
//                   ];
//                   dataRows.add(
//                     _buildTableRow(
//                       rowData,
//                       isHeading: false,
//                       isOddRow: index % 2 == 1,
//                     ),
//                   );
//                 }
//
//                 return SingleChildScrollView(
//                   scrollDirection: Axis.vertical,
//                   child: Table(
//                     border: const TableBorder.symmetric(
//                       inside: BorderSide(color: Colors.transparent, width: 1),
//                     ),
//                     columnWidths: {
//                       for (int i = 0; i < headings.length; i++) i: const FixedColumnWidth(150),
//                     },
//                     children: [
//                       _buildTableRow(headings, isHeading: true),
//                       ...dataRows,
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ),
//         ),
//         Consumer<PendingTasksProvider>(
//             builder: (context,val,child) {
//               int totalPages = (val.pendingTaskDocCount / val.pendingTaskPageSize).ceil();
//
//               return Container(
//                 height: height / 12,
//                 padding: EdgeInsets.only(left: height / 97),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     InkWell(
//                       onTap: () {
//                         print("Pevioussss");
//                         val.fetchPreviousActivity();
//                       },
//                       child: Icon(Icons.arrow_back_ios_rounded,size: 15,),
//                     ),
//                     SizedBox(width: 20),
//                     Row(
//                       children: [
//                         if (val.pendingTaskCurrentPageIndex > 1)
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                             child: Text(
//                               '1',
//                               style: TextStyle(
//                                 fontWeight: 1 == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
//                                 color: 1 == val.pendingTaskCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
//                               ),
//                             ),
//                           ),
//                         if (val.pendingTaskCurrentPageIndex > 2)
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                             child: Text(
//                               '2',
//                               style: TextStyle(
//                                 fontWeight: 2 == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
//                                 color: 2 == val.pendingTaskCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
//                               ),
//                             ),
//                           ),
//
//                         if (val.pendingTaskCurrentPageIndex > 3 && totalPages > 5)
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                             child: Text("..."),
//                           ),
//
//                         // This condition ensures we only show the previous pages relevant to the current page
//                         if (val.pendingTaskCurrentPageIndex > 3)
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                             child: Text(
//                               (val.pendingTaskCurrentPageIndex - 2).toString(),
//                               style: TextStyle(
//                                 fontWeight: (val.pendingTaskCurrentPageIndex - 2) == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
//                                 color: (val.pendingTaskCurrentPageIndex - 2) == val.pendingTaskCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
//                               ),
//                             ),
//                           ),
//                         if (val.pendingTaskCurrentPageIndex > 2)
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                             child: Text(
//                               (val.pendingTaskCurrentPageIndex - 1).toString(),
//                               style: TextStyle(
//                                 fontWeight: (val.pendingTaskCurrentPageIndex - 1) == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
//                                 color: (val.pendingTaskCurrentPageIndex - 1) == val.pendingTaskCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
//                               ),
//                             ),
//                           ),
//
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                           child: Text(
//                             val.pendingTaskCurrentPageIndex.toString(),
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               color: Color(0xffEE2724),
//                             ),
//                           ),
//                         ),
//
//                         // Make sure to check totalPages to prevent index out of bounds
//                         if (val.pendingTaskCurrentPageIndex < val.pendingTaskCurrentPageIndex)
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                             child: Text(
//                               (val.pendingTaskCurrentPageIndex + 1).toString(),
//                               style: TextStyle(
//                                 fontWeight: (val.pendingTaskCurrentPageIndex + 1) == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
//                                 color: (val.pendingTaskCurrentPageIndex + 1) == val.pendingTaskCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
//                               ),
//                             ),
//                           ),
//
//                         if (val.pendingTaskCurrentPageIndex < val.pendingTaskCurrentPageIndex - 1)
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                             child: Text(
//                               (val.pendingTaskCurrentPageIndex + 2).toString(),
//                               style: TextStyle(
//                                 fontWeight: (val.pendingTaskCurrentPageIndex + 2) == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
//                                 color: (val.pendingTaskCurrentPageIndex + 2) == val.pendingTaskCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
//                               ),
//                             ),
//                           ),
//
//                         if (val.pendingTaskCurrentPageIndex < totalPages - 3)
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                             child: Text("..."),
//                           ),
//                         if (val.pendingTaskCurrentPageIndex > 5)
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                             child: Text(
//                               val.pendingTaskCurrentPageIndex.toString(),
//                               style: TextStyle(
//                                 fontWeight: val.pendingTaskCurrentPageIndex == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
//                                 color: val.pendingTaskCurrentPageIndex == val.pendingTaskCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
//                               ),
//                             ),
//                           ),
//                       ],
//                     ),
//
//                     SizedBox(width: 20),
//
//                     InkWell(
//                       onTap: () {
//                         print("NEXTtTTTT");
//                         val.fetchNextActivity("TICKET");
//
//
//                       },
//                       child: Icon(Icons.arrow_forward_ios_outlined,size: 15,),
//                     ),
//                   ],
//                 ),
//               );
//             }
//         )
//       ],
//     );
//   }
//
//   TableRow _buildTableRow(
//       List<String> cells, {
//         required bool isHeading,
//         bool isOddRow = false,
//       }) {
//     return TableRow(
//       decoration: BoxDecoration(
//         color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
//       ),
//       children: cells.map((cell) {
//         Widget content;
//
//         if (isHeading) {
//           if (cell == "Delivery Status" || cell == "CC Team Status") {
//             content = Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   cell,
//                   style: GoogleFonts.poppins(
//                     fontWeight: wt500,
//                     fontSize: font12,
//                     color: black1111,
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Image.asset('assets/icons/filtericon.png', color: black1111, width: 16, height: 16),
//               ],
//             );
//           } else {
//             content = Text(
//               cell,
//               textAlign: TextAlign.center,
//               softWrap: false,
//               overflow: TextOverflow.ellipsis,
//               style: GoogleFonts.poppins(
//                 fontWeight: wt500,
//                 fontSize: font12,
//                 color: black1111,
//               ),
//             );
//           }
//         } else {
//           if (cell == "Pending") {
//             content = Container(
//               alignment: Alignment.center,
//               padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//               decoration: BoxDecoration(
//                 color: redD0CA,
//                 borderRadius: BorderRadius.circular(18),
//               ),
//               child: Text(
//                 cell,
//                 style: GoogleFonts.poppins(
//                   fontWeight: wt500,
//                   fontSize: font12,
//                   color: black1111,
//                 ),
//               ),
//             );
//           } else if (cell == "Completed") {
//             content = Container(
//               alignment: Alignment.center,
//               padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//               decoration: BoxDecoration(
//                 color: greenFFC7,
//                 borderRadius: BorderRadius.circular(18),
//               ),
//               child: Text(
//                 cell,
//                 style: GoogleFonts.poppins(
//                   fontWeight: wt500,
//                   fontSize: font12,
//                   color: black1111,
//                 ),
//               ),
//             );
//           } else if (cell == "Edit") {
//             content = Container(
//               alignment: Alignment.center,
//               padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//               decoration: BoxDecoration(
//                 color: Colors.blueAccent,
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Text(
//                 cell,
//                 style: GoogleFonts.poppins(
//                   fontWeight: wt500,
//                   fontSize: font12,
//                   color: whiteFFFF,
//                 ),
//               ),
//             );
//           } else if (cell == "CC Team Status") {
//             content = Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   cell,
//                   style: GoogleFonts.poppins(
//                     fontWeight: wt500,
//                     fontSize: font12,
//                     color: black1111,
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Image.asset('assets/icons/filtericon.png', color: black1111, width: 16, height: 16),
//               ],
//             );
//           } else {
//             content = Text(
//               cell,
//               textAlign: TextAlign.center,
//               softWrap: false,
//               overflow: TextOverflow.ellipsis,
//               style: GoogleFonts.poppins(
//                 fontWeight: wt500,
//                 fontSize: font12,
//                 color: black1111,
//               ),
//             );
//           }
//         }
//
//         return Padding(
//           padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
//           child: content,
//         );
//       }).toList(),
//     );
//   }
// }


import 'dart:math';
import 'dart:typed_data';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Customer Care (Web)/Controllers/pendingTasksProvider.dart';
import '../../../../Customer Care (Web)/Widgets/showDialogs/raise_a_ticket.dart';
import '../../../../Customer Care (Web)/views/PendingTasksForCustomerCare/pending_task_location_task_widget.dart';
import '../../../widgets/widget_for_customer_care_manager.dart';



class TicketsraisedForAssignedtabs extends StatelessWidget {
  TicketsraisedForAssignedtabs({super.key});
  final selectedRouteNotifier = ValueNotifier<String?>(null);
  ScrollController verticalScrollCT= ScrollController();
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return  Scaffold(
      backgroundColor: whiteF4F4,
      body: Consumer<PendingTasksProvider>(
          builder: (context,provider,child) {
            return Column(
              children: [
                Consumer<PendingTasksProvider>(
                    builder: (context,provider,child) {
                      return Row(
                        children: [
                          Container(
                            width: width / 5.5,
                            height: height / 17,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Colors.grey), // Replace with `grey9B9B`
                              boxShadow: [
                                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                              ],
                            ),
                            child: TextFormField(
                              controller: provider.pendingSearchController,
                              decoration: InputDecoration(
                                prefixIcon: Icon(Icons.search, color: Colors.grey, size: width / 70),
                                hintText: "Search Customer Name, ID",
                                hintStyle: TextStyle(color: Colors.grey, fontSize: width / 125),
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                              ),
                            ),
                          ),
                          SizedBox(width: 5), // Replace with `sizedBoxWT5`
                          Consumer<PendingTasksProvider>(
                            builder: (context, value, child) {
                              return ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  elevation: 0,
                                  padding: EdgeInsets.zero,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                ),
                                onPressed: () => value.selectCusFromDate(context),
                                child: Container(
                                  width: width / 9.3,
                                  height: height / 17,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(color: Colors.grey),
                                    boxShadow: [
                                      BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                      BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
                                      SizedBox(width: 8),
                                      Text(  formatDate(value.fromDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          SizedBox(width: 5),
                          Consumer<PendingTasksProvider>(
                            builder: (context, value, child) {
                              return ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  elevation: 0,
                                  padding: EdgeInsets.zero,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                ),
                                onPressed: () => value.selectCusToDate(context),
                                child: Container(
                                  width: width / 9.3,
                                  height: height / 17,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(color: Colors.grey),
                                    boxShadow: [
                                      BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                      BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
                                      SizedBox(width: 8),
                                      Text( formatDate(value.toDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          SizedBox(width: 5),

                          Consumer<PendingTasksProvider>(
                              builder: (context, cu, _) {
                                return Consumer<PendingTasksProvider>(
                                    builder: (context, val, child) {
                                      return Container(
                                        width: width / 9.3,
                                        height: height / 17,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(30),
                                          border: Border.all(color: Colors.grey),
                                          boxShadow: [
                                            BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                            BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                          ],
                                        ),
                                        child:  Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 10),
                                          child: Center(
                                            child: Consumer<PendingTasksProvider>(
                                              builder:
                                                  (context, dropdownState, child) {
                                                if (dropdownState
                                                    .dateRanges.isNotEmpty &&
                                                    !dropdownState.dateRanges
                                                        .contains(dropdownState
                                                        .selectedWeek)) {
                                                  dropdownState.selectCusWeekDate(dropdownState.dateRanges.first);
                                                }
                                                return DropdownButtonHideUnderline(
                                                  child: DropdownButton2<dynamic>(
                                                    iconStyleData: IconStyleData(
                                                      icon: Icon(
                                                        Icons
                                                            .keyboard_arrow_down_outlined,
                                                        color: cl000000,
                                                        size: width / 123.42857,
                                                      ),
                                                    ),
                                                    isExpanded: true,
                                                    items: dropdownState.dateRanges
                                                        .map((item) {
                                                      return DropdownMenuItem(
                                                        value: item,
                                                        child: Column(
                                                          mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                          crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                          children: [
                                                            Text(
                                                              item,
                                                              style: TextStyle(
                                                                fontSize: width / 125,
                                                                color: cl000000,
                                                              ),
                                                            ),
                                                            const Divider(
                                                              color: clF2F2F2,
                                                              thickness: 1,
                                                            ),
                                                          ],
                                                        ),
                                                      );
                                                    }).toList(),
                                                    value: dropdownState.selectedWeek,
                                                    onChanged: (value) {
                                                      dropdownState.selectCusWeekDate(value);
                                                      dropdownState.weekClear();
                                                    },
                                                    buttonStyleData: ButtonStyleData(
                                                      // height: height / 18,
                                                      width: width / 8,
                                                    ),
                                                    dropdownStyleData:
                                                    DropdownStyleData(
                                                      maxHeight: height / 3,
                                                    ),
                                                    menuItemStyleData:
                                                    MenuItemStyleData(
                                                      height: height / 12,
                                                    ),
                                                    selectedItemBuilder:
                                                        (BuildContext context) {
                                                      return dropdownState.dateRanges
                                                          .map((item) {
                                                        return Container(
                                                          // height: height /
                                                          //     18,
                                                          // Ensuring the selected item text height matches
                                                          alignment:
                                                          Alignment.centerLeft,
                                                          child: Text(
                                                            item,
                                                            style:
                                                            GoogleFonts.poppins(
                                                              color: dropdownState
                                                                  .selectedWeek ==
                                                                  "Select Week"
                                                                  ? clB4B4B4
                                                                  : cl000000,
                                                              fontWeight:
                                                              FontWeight.w500,
                                                              fontSize: width / 125,
                                                            ),
                                                          ),
                                                        );
                                                      }).toList();
                                                    },
                                                    onMenuStateChange: (isOpen) {
                                                      if (!isOpen) {}
                                                    },
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                      );
                                    });
                              }),

                          SizedBox(width: 5),
                          Consumer<PendingTasksProvider>(
                              builder: (context, cu, _) {
                                return Consumer<PendingTasksProvider>(
                                    builder: (context, val, child) {
                                      return  Container(
                                          width: width / 9.3,
                                          height: height / 17,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(30),
                                            border: Border.all(color: Colors.grey),
                                            boxShadow: [
                                              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                              BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                            ],
                                          ),
                                          child:  Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 10),
                                            child: Center(
                                              child:Consumer<PendingTasksProvider>(
                                                builder:
                                                    (context, dropdownState, child) {
                                                  List<String> months = [
                                                    "Select Month",
                                                    "January",
                                                    "February",
                                                    "March",
                                                    "April",
                                                    "May",
                                                    "June",
                                                    "July",
                                                    "August",
                                                    "September",
                                                    "October",
                                                    "November",
                                                    "December"
                                                  ];
                                                  if (months.isNotEmpty &&
                                                      !months.contains(dropdownState
                                                          .selectedMonth)) {
                                                    dropdownState
                                                        .selectMonth(months.first);
                                                  }
                                                  return DropdownButtonHideUnderline(
                                                    child: DropdownButton2<dynamic>(
                                                      iconStyleData: IconStyleData(
                                                        icon: Icon(
                                                          Icons
                                                              .keyboard_arrow_down_outlined,
                                                          color: cl000000,
                                                          size: width / 120,
                                                        ),
                                                      ),
                                                      isExpanded: true,
                                                      items: months.map((item) {
                                                        return DropdownMenuItem(
                                                          value: item,
                                                          child: Column(
                                                            mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                            crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                            children: [
                                                              Text(
                                                                item,
                                                                style: TextStyle(
                                                                  fontSize: width / 125,
                                                                  color: cl000000,
                                                                ),
                                                              ),
                                                              const Divider(
                                                                color: clF2F2F2,
                                                                thickness: 1,
                                                              ),
                                                            ],
                                                          ),
                                                        );
                                                      }).toList(),
                                                      value:
                                                      dropdownState.selectedMonth,
                                                      onChanged: (value) {
                                                        dropdownState
                                                            .selectMonth(value);
                                                        dropdownState.monthClear();
                                                      },
                                                      buttonStyleData: ButtonStyleData(
                                                        height: height / 5,
                                                        width: width / 8,
                                                      ),
                                                      dropdownStyleData:
                                                      DropdownStyleData(
                                                        maxHeight: height / 3,
                                                      ),
                                                      menuItemStyleData:
                                                      const MenuItemStyleData(
                                                        // height: height / 18,
                                                      ),
                                                      selectedItemBuilder:
                                                          (BuildContext context) {
                                                        return months.map((item) {
                                                          return Container(
                                                            height: height /
                                                                18, // Ensuring the selected item text height matches
                                                            alignment:
                                                            Alignment.centerLeft,
                                                            child: Text(
                                                              item,
                                                              style:
                                                              GoogleFonts.poppins(
                                                                color: dropdownState
                                                                    .selectedMonth == "Select Month"
                                                                    ? clB4B4B4
                                                                    : cl000000,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: width / 125,
                                                              ),
                                                            ),
                                                          );
                                                        }).toList();
                                                      },
                                                      onMenuStateChange: (isOpen) {
                                                        if (!isOpen) {}
                                                      },
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                          ));
                                    });
                              }),

                          sizedBoxWT5,
                          sizedBoxWT5,
                          Consumer<PendingTasksProvider>(
                            builder: (context, value100, child) {
                              return buildDropdownField(
                                'Select region',
                                value100.regionModelList.map((e) => e.regionName).toList(),
                                value100.selectedPendingTaskRegion,
                                    (value) {
                                  value100.selectedPendingTaskRegion.value = value;
                                  value100.fetchRoutesByRegion(value!);
                                  print("Selected status: $value");
                                },
                                width / 9.3,
                                height / 17,
                                baseIconSize,
                                baseFontSize,
                              );
                            },
                          ),
                          sizedBoxWT5,
                          Consumer<PendingTasksProvider>(
                            builder: (context, value123, child) {
                              return buildDropdownField(
                                'Select Route',
                                value123.routeList,
                                value123.selectedPendingTaskRoute, (value) {
                                value123.selectedPendingTaskRoute.value = value;
                                print("Selected status: $value");
                              },
                                width / 9.3,
                                height / 17,
                                baseIconSize,
                                baseFontSize,
                              );
                            },
                          ),
                          sizedBoxWT5,


                          SizedBox(width: 5),
                          Consumer<PendingTasksProvider>(
                              builder: (context,value100,child) {
                                return ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    padding: EdgeInsets.zero,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                  ),
                                  onPressed: () {
                                    value100.fetchInitalPendingTasks("CALL_BACK");

                                    // Implement search logic here using the filter values
                                  },
                                  child: Container(
                                    width: width / 12.7,
                                    height: height / 17,
                                    decoration: BoxDecoration(
                                      color: Colors.blue, // Replace with `blue3F9D`
                                      borderRadius: BorderRadius.circular(28),
                                      boxShadow: [
                                        BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                        BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.search, color: Colors.white, size: width / 50),
                                        SizedBox(width: 5),
                                        Text("Search", style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500, color: Colors.white)),
                                      ],
                                    ),
                                  ),
                                );
                              }
                          ),
                          SizedBox(width: 5),
                          Consumer<PendingTasksProvider>(
                              builder: (context,value10,child) {
                                return ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    padding: EdgeInsets.zero,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                  ),
                                  onPressed: () {

                                    value10.resetAndFetchPendingTaskProvider("CALL_BACK");
                                    // Reset filters or reload data
                                  },
                                  child: Container(
                                    width: width / 38,
                                    height: height / 17,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.blue, // Replace with `blue3F9D`
                                      boxShadow: [
                                        BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                        BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                      ],
                                    ),
                                    child: Icon(Icons.replay, color: Colors.white, size: width / 50),
                                  ),
                                );
                              }
                          ),
                        ],
                      );
                    }
                ),
                SizedBox(height: 20,),
                sizedBoxHT16,
                sizedBoxHT16,
                Consumer<PendingTasksProvider>(
                    builder: (context1,val,child) {
                      int verifiedCustomerCount = val.pendingTaskList.where((activity) => activity.customerStatus.trim().toLowerCase() == "resolved").length;
                      int pendingCount = val.pendingTaskList.length - verifiedCustomerCount;
                      return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: height/12.5,
                            width: width/3.8,
                            decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(8)
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: Column(mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(text: "Total Tickets Raised", fontSize: width/138,fontweight: FontWeight.w500,),
                                  sizedBoxHT5,
                                  Text_Widget(text: val.pendingTaskDocCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          Container(
                            height: height/12.5,
                            width: width/3.8,
                            decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(8)
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: Column(mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(text: "Resolved", fontSize: width/138,fontweight: FontWeight.w500,),
                                  sizedBoxHT5,
                                  Text_Widget(text: verifiedCustomerCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          Container(
                            height: height/12.5,
                            width: width/3.8,
                            decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(8)
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: Column(mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(text: "Pending", fontSize: width/138,fontweight: FontWeight.w500,),
                                  sizedBoxHT5,
                                  Text_Widget(text:  pendingCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          InkWell(
                            onTap: () {
                              val.exportActivityReportToExcel("TICKET",);
                            },
                            child: Container(
                              height: height/12.5,
                              width: width/7.5,
                              decoration: BoxDecoration(
                                color: blue3F9D,
                                borderRadius: BorderRadius.circular(28),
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
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset("assets/images/excel icon.png",scale:4.5,),
                                  sizedBoxWT5,
                                  Text_Widget(
                                    text: "Download",
                                    fontSize: width/108,
                                    fontweight: wt500,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    }
                ),
                sizedBoxHT20,
                Flexible(
                  fit: FlexFit.tight,
                  child: Container(
                    height: height / 1.2,
                    // width: width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.white,
                    ),
                    child: Column(
                      children: [
                        Flexible(
                          fit: FlexFit.tight,
                          child: Consumer<PendingTasksProvider>(
                              builder: (context, val, child) {
                                return SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                            color: tableblue,
                                            borderRadius: BorderRadius.circular(8)
                                        ),
                                        height: 54,
                                        // width: width,
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              width: width / 19,
                                              child: Text(
                                                "SL.No",
                                                style: GoogleFonts.poppins(
                                                  color:Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width/ 120,
                                                ),
                                              ),
                                            ),
                                            // SizedBox(
                                            //   width: width / 9,
                                            //   child: Center(
                                            //     child: Text(
                                            //       "Customer ID",
                                            //       style: GoogleFonts.poppins(
                                            //         color: primary,
                                            //         fontWeight: FontWeight.w500,
                                            //         fontSize: width / 100,
                                            //       ),
                                            //     ),
                                            //   ),
                                            // ),
                                            SizedBox(
                                              width: width / 8,
                                              child: Text(
                                                "Region",
                                                style: GoogleFonts.poppins(
                                                  color:Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width/ 120,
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
                                                  fontSize: width/ 120,
                                                ),
                                              ),),
                                            SizedBox(
                                              width: width / 9,
                                              child:  Text(
                                                  style: GoogleFonts.poppins(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: width/ 120,
                                                  ),
                                                  "Agent Name"),
                                            ),
                                            SizedBox(
                                              width: width / 7,
                                              child: Text(
                                                  style: GoogleFonts.poppins(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: width/ 120,
                                                  ),
                                                  "Customer type"),
                                            ),


                                            SizedBox(
                                              width: width / 10,
                                              child: Text(
                                                "Customer Name",
                                                style: GoogleFonts.poppins(
                                                  color:Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width/ 120,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: width/ 9,
                                              child: Text(
                                                "Customer ID",
                                                style: GoogleFonts.poppins(
                                                  color:Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width/ 120,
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
                                                  fontSize: width/ 120,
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
                                                  fontSize: width/ 120,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: width / 9.5,
                                              child: Text(
                                                "Building Name",
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width/ 120,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: width / 9,
                                              child: Text(
                                                "Floor Number",
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width/ 120,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: width / 8,
                                              child: Text(
                                                "Room Number",
                                                style: GoogleFonts.poppins(
                                                  color:Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width/ 120,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: width / 9,
                                              child: Text(
                                                "Ticket Raised Date",
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width/ 120,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: width / 7,
                                              child: Text(
                                                "Ticket Raised Time",
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width/ 120,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: width / 9,
                                              child: Text(
                                                "Complaint Category",
                                                style: GoogleFonts.poppins(
                                                  color:Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width/ 120,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: width / 8.5,
                                              child: Text(
                                                "Complaint",
                                                style: GoogleFonts.poppins(
                                                  color:Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width/ 120,
                                                ),
                                              ),
                                            ),
                                            // SizedBox(
                                            //   width: width / 9,
                                            //   child: Text(
                                            //     "Remark",
                                            //     style: GoogleFonts.poppins(
                                            //       color:Colors.black,
                                            //       fontWeight: FontWeight.w500,
                                            //       fontSize: width/ 120,
                                            //     ),
                                            //   ),
                                            // ),
                                            SizedBox(
                                              width: width / 10,
                                              child: Text(
                                                "Assigned to",
                                                style: GoogleFonts.poppins(
                                                  color:Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width/ 120,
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
                                                  fontSize: width/ 120,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: width / 9,
                                              child: Row(mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "Status",
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize:  width/ 120,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width:8,
                                                  ),
                                                  Image.asset("assets/images/sort icon.png",scale: height/125,)
                                                ],
                                              ),
                                            ),
                                            Scrollbar(
                                              controller: verticalScrollCT,
                                              scrollbarOrientation:
                                              ScrollbarOrientation.right,
                                              thumbVisibility: true,
                                              thickness: 8,
                                              child: SingleChildScrollView(
                                                controller: verticalScrollCT,
                                                physics:
                                                const BouncingScrollPhysics(),
                                                padding:
                                                const EdgeInsets.only(left: 8),
                                                scrollDirection: Axis.vertical,
                                                child: child,
                                              ),
                                            ),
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
                                                      0: FixedColumnWidth(width / 19),
                                                      1: FixedColumnWidth(width / 8),
                                                      2: FixedColumnWidth(width / 9),
                                                      3: FixedColumnWidth(width / 9),
                                                      4: FixedColumnWidth(width / 7),
                                                      5: FixedColumnWidth(width / 10),
                                                      6: FixedColumnWidth(width / 9),
                                                      7: FixedColumnWidth(width / 9),
                                                      8: FixedColumnWidth(width / 9.5),
                                                      9:FixedColumnWidth(width/9.5),
                                                      10:FixedColumnWidth(width/9),
                                                      11:FixedColumnWidth(width/8),
                                                      12:FixedColumnWidth(width/9),
                                                      13:FixedColumnWidth(width/7),
                                                      14:FixedColumnWidth(width/9),
                                                      15:FixedColumnWidth(width/8.5),
                                                      // 16:FixedColumnWidth(width/9),
                                                      16:FixedColumnWidth(width/10),
                                                      17:FixedColumnWidth(width/10),
                                                      18:FixedColumnWidth(width/9),
                                                    },
                                                    children:List.generate(tValue.pendingTaskList.length, (index) {
                                                      var activity=tValue.pendingTaskList[index];
                                                      Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                                      return TableRow(
                                                        decoration: BoxDecoration(
                                                          color: colorRow,
                                                        ),
                                                        children: [
                                                          tableCellText((activity.sl).toString(), width, height, customHeight: height / 20),
                                                          tableCellText(activity.customerRegion, width, height),
                                                          tableCellText(activity.customerRoute, width, height),
                                                          tableCellText(activity. agentName, width, height),
                                                          tableCellText(activity.customerCategory, width, height),
                                                          tableCellText(activity.customerName, width, height),
                                                          tableCellText(activity.customerId, width, height),
                                                          tableCellText("+ ${activity.customerPhoneNumber}", width, height),
                                                          tableCellText(activity.deliveryDay, width, height),
                                                          tableCellText(activity.customerBuildingName, width, height),
                                                          tableCellText(activity.customerFloorNo, width, height),
                                                          tableCellText(activity.customerRoomNo, width, height),
                                                          tableCellText(activity.date, width, height),
                                                          tableCellText(activity.time, width, height),
                                                          tableCellText(activity.issue, width, height),
                                                          tableCellText(activity.complaintBrief, width, height),
                                                          // tableCellText("-----------", width, height),
                                                          tableCellText(activity.assignedTo, width, height),
                                                          ///edit
                                                          TableCell(
                                                            child: Consumer<CustomerCareWebMainProvider>(
                                                              builder: (context,provider1,child) {
                                                                return InkWell(
                                                                  onTap: () {
                                                                    print("wdsaasdadsadsasd");
                                                                    // print(activity.photo);
                                                                    // print(provider1.selectedTicetImage);

                                                                    provider1 .initializeTicketData(
                                                                      mainIssue: activity.mainIssue,
                                                                      subIssue: activity.subIssue,
                                                                      subDetailsIssue: activity.subDetailIssue,

                                                                      briefComplaint: activity.complaintBrief,
                                                                      customerMessage: activity.customerMessage,
                                                                      assignedTo: activity.assignedTo,
                                                                      photo: activity.photo


                                                                    );

                                                                    showDialog(
                                                                      context: context,
                                                                      builder: (context) {

                                                                        print("Customer issue+${activity .mainIssue}");
                                                                        print("Customer issue+${activity .subIssue}");
                                                                        print("Customer issue+${activity .subDetailIssue}");
                                                                        print("Assigned to+${activity .assignedTo}");
                                                                        return raise_a_ticket(
                                                                          id: activity.id,
                                                                          customerMessage: activity.customerMessage,
                                                                          mainIssue: activity.mainIssue,
                                                                          subIssue: activity.subIssue,
                                                                          subDetailsIssue: activity.subDetailIssue,

                                                                          briefComplaint: activity.complaintBrief,
                                                                          assignedTo: activity.assignedTo,

                                                                        );
                                                                      },
                                                                    );
                                                                  },
                                                                  child: Container(
                                                                    alignment: Alignment.centerLeft,
                                                                    height: height / 15,
                                                                    child: Container(
                                                                      width: width/18,
                                                                      height: height/26,
                                                                      decoration: BoxDecoration(
                                                                        color: Colors.blueAccent,
                                                                        borderRadius: BorderRadius.circular(8),
                                                                      ),
                                                                      child: Center(
                                                                          child: Text_Widget(text: "Edit", fontSize: width/ 135,color: Colors.white,)
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              }
                                                            ),
                                                          ),
                                                          ///status
                                                          TableCell(
                                                            child: Container(
                                                              alignment: Alignment.centerLeft,
                                                              height: height / 15,
                                                              child: Container(
                                                                width: width/18,
                                                                height: height/26,
                                                                decoration: BoxDecoration(
                                                                  color:activity.customerStatus.trim().toLowerCase() == "resolved" ?   webFC7:webBC8,
                                                                  borderRadius: BorderRadius.circular(12),
                                                                ),
                                                                child: Center(
                                                                    child: Text_Widget(text: activity.customerStatus, fontSize:  width/ 135,color: Colors.black,fontweight: FontWeight.w500,)
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      );
                                                    }),

                                                  );

                                                })),
                                      ),
                                    ],
                                  ),
                                );
                              }
                          ),
                        ),

                        ///pagination

                        Consumer<PendingTasksProvider>(
                            builder: (context,val,child) {
                              int totalPages = (val.pendingTaskDocCount / val.pendingTaskPageSize).ceil();

                              return Container(
                                height: height / 12,
                                padding: EdgeInsets.only(left: height / 97),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        print("Pevioussss");
                                        val.fetchPreviousActivity();
                                      },
                                      child: Icon(Icons.arrow_back_ios_rounded,size: 15,),
                                    ),
                                    SizedBox(width: 20),
                                    Row(
                                      children: [
                                        if (val.pendingTaskCurrentPageIndex > 1)
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                            child: Text(
                                              '1',
                                              style: TextStyle(
                                                fontWeight: 1 == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                                color: 1 == val.pendingTaskCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                                              ),
                                            ),
                                          ),
                                        if (val.pendingTaskCurrentPageIndex > 2)
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                            child: Text(
                                              '2',
                                              style: TextStyle(
                                                fontWeight: 2 == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                                color: 2 == val.pendingTaskCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                                              ),
                                            ),
                                          ),

                                        if (val.pendingTaskCurrentPageIndex > 3 && totalPages > 5)
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                            child: Text("..."),
                                          ),

                                        // This condition ensures we only show the previous pages relevant to the current page
                                        if (val.pendingTaskCurrentPageIndex > 3)
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                            child: Text(
                                              (val.pendingTaskCurrentPageIndex - 2).toString(),
                                              style: TextStyle(
                                                fontWeight: (val.pendingTaskCurrentPageIndex - 2) == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                                color: (val.pendingTaskCurrentPageIndex - 2) == val.pendingTaskCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                                              ),
                                            ),
                                          ),
                                        if (val.pendingTaskCurrentPageIndex > 2)
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                            child: Text(
                                              (val.pendingTaskCurrentPageIndex - 1).toString(),
                                              style: TextStyle(
                                                fontWeight: (val.pendingTaskCurrentPageIndex - 1) == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                                color: (val.pendingTaskCurrentPageIndex - 1) == val.pendingTaskCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                                              ),
                                            ),
                                          ),

                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                          child: Text(
                                            val.pendingTaskCurrentPageIndex.toString(),
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xffEE2724),
                                            ),
                                          ),
                                        ),

                                        // Make sure to check totalPages to prevent index out of bounds
                                        if (val.pendingTaskCurrentPageIndex < val.pendingTaskCurrentPageIndex)
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                            child: Text(
                                              (val.pendingTaskCurrentPageIndex + 1).toString(),
                                              style: TextStyle(
                                                fontWeight: (val.pendingTaskCurrentPageIndex + 1) == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                                color: (val.pendingTaskCurrentPageIndex + 1) == val.pendingTaskCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                                              ),
                                            ),
                                          ),

                                        if (val.pendingTaskCurrentPageIndex < val.pendingTaskCurrentPageIndex - 1)
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                            child: Text(
                                              (val.pendingTaskCurrentPageIndex + 2).toString(),
                                              style: TextStyle(
                                                fontWeight: (val.pendingTaskCurrentPageIndex + 2) == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                                color: (val.pendingTaskCurrentPageIndex + 2) == val.pendingTaskCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                                              ),
                                            ),
                                          ),

                                        if (val.pendingTaskCurrentPageIndex < totalPages - 3)
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                            child: Text("..."),
                                          ),
                                        if (val.pendingTaskCurrentPageIndex > 5)
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                            child: Text(
                                              val.pendingTaskCurrentPageIndex.toString(),
                                              style: TextStyle(
                                                fontWeight: val.pendingTaskCurrentPageIndex == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                                color: val.pendingTaskCurrentPageIndex == val.pendingTaskCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),

                                    SizedBox(width: 20),

                                    InkWell(
                                      onTap: () {
                                        print("NEXTtTTTT");
                                        val.fetchNextActivity("TICKET");


                                      },
                                      child: Icon(Icons.arrow_forward_ios_outlined,size: 15,),
                                    ),
                                  ],
                                ),
                              );
                            }
                        )

                      ],
                    ),
                  ),
                ),
              ],
            );
          }
      ),
    );
  }

  Widget tableCellText(String text, double width, double height, {double? customHeight}) {
    return TableCell(
      child: Container(
        alignment: Alignment.centerLeft,
        height: customHeight ?? height / 15, // Default height if not provided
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
}