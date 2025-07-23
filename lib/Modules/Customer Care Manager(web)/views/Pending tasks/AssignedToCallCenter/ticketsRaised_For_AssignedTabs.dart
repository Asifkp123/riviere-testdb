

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
import '../../../../Customer Care (Web)/views/PendingTasksForCustomerCare/loadMoreForPendingTask.dart';
import '../../../../Customer Care (Web)/views/PendingTasksForCustomerCare/pending_task_location_task_widget.dart';
import '../../../widgets/widget_for_customer_care_manager.dart';



class TicketsraisedForAssignedtabs extends StatefulWidget {
  TicketsraisedForAssignedtabs({super.key});

  @override
  State<TicketsraisedForAssignedtabs> createState() => _TicketsraisedForAssignedtabsState();
}

class _TicketsraisedForAssignedtabsState extends State<TicketsraisedForAssignedtabs> {

  final selectedRouteNotifier = ValueNotifier<String?>(null);

  ScrollController verticalScrollCT= ScrollController();
  @override
  void initState() {
    super.initState();
    // Fetch pending tasks after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchInitalPendingTasks("TICKET",context);
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchAllPendingTaskTicketRaisedCount();
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
  return WillPopScope(
      onWillPop: () async{
        return false;
      },
      child: Expanded(
      child: Consumer<PendingTasksProvider>(
              builder: (context,provider,child) {
                return
                  Column(
                  children: [
                    // Consumer<PendingTasksProvider>(
                    //     builder: (context,provider,child) {
                    //       return Row(
                    //         children: [
                    //           Container(
                    //             width: width / 5.5,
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
                    //                     value100.fetchInitalPendingTasks("TICKET");
                    //
                    //                     // Implement search logic here using the filter values
                    //                   },
                    //                   child: Container(
                    //                     width: width / 12.7,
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
                    //                     value10.resetAndFetchPendingTaskProvider("TICKET");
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
                    const SizedBox(height: 8,),
                    // sizedBoxHT16,
                    // sizedBoxHT16,
                    Consumer<PendingTasksProvider>(
                        builder: (context1,val,child) {
                          int verifiedCustomerCount = val.pendingTaskList.where((activity) => activity.customerStatus.trim().toLowerCase() == "resolved").length;
                          int pendingCount = val.pendingTaskList.length - verifiedCustomerCount;
                          return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: height/16.5,
                                width: width/3.8,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(8)
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(5),
                                  child: Row(mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Text_Widget(text: "Total Tickets Raised", fontSize: width/138,fontweight: FontWeight.w500,),
                                      sizedBoxWT30,
                                      // Text_Widget(text: val.pendingTaskDocCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                                      Text_Widget(text: val.ticketRaisedCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                                    ],
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              Container(
                                height: height/16.5,
                                width: width/3.8,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(8)
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(5),
                                  child: Row(mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Text_Widget(text: "Resolved", fontSize: width/138,fontweight: FontWeight.w500,),
                                      sizedBoxWT30,
                                      // Text_Widget(text: verifiedCustomerCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                                      Text_Widget(text: val.ticketRaised_ResolvedCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                                    ],
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              Container(
                                height: height/16.5,
                                width: width/3.8,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(8)
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(5),
                                  child: Row(mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Text_Widget(text: "Pending", fontSize: width/138,fontweight: FontWeight.w500,),
                                      sizedBoxWT30,
                                      // Text_Widget(text:  pendingCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                                      Text_Widget(text:  val.ticketRaised_PendingCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                                    ],
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              InkWell(
                                onTap: () {
                                  print("dowmloadddd..");
                                  val.exportActivityReportToExcel("TICKET",);
                                },
                                child: Container(
                                  height: height/16.5,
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
                    sizedBoxHT8,
                    Flexible(
                    fit: FlexFit.tight,
                      child: Container(
                        height: height / 1.2,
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
                                    return Row(
                                      children: [
                                        // Scrollable content area
                                        Expanded(
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                // Header row (without status column)
                                                Container(
                                                  decoration: BoxDecoration(
                                                    color: tableblue,
                                                    borderRadius: const BorderRadius.only(
                                                      topLeft: Radius.circular(8),
                                                      bottomLeft: Radius.circular(0),
                                                    ),
                                                  ),
                                                  height: 54,
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    children: [
                                                      _buildHeaderCell("SL.No", width / 19, width),
                                                      _buildHeaderCell("Region", width / 8, width),
                                                      _buildHeaderCell("Route", width / 9, width),
                                                      _buildHeaderCell("Agent Name", width / 9, width),
                                                      _buildHeaderCell("Customer type", width / 7, width),
                                                      _buildHeaderCell("Customer Name", width / 10, width),
                                                      _buildHeaderCell("Customer ID", width / 9, width),
                                                      _buildHeaderCell("Mobile Number", width / 9, width),
                                                      _buildHeaderCell("Service Day", width / 9.5, width),
                                                      _buildHeaderCell("Building Name", width / 9.5, width),
                                                      _buildHeaderCell("Floor Number", width / 9, width),
                                                      _buildHeaderCell("Room Number", width / 8, width),
                                                      _buildHeaderCell("Ticket Raised Date", width / 9, width),
                                                      _buildHeaderCell("Ticket Raised Time", width / 7, width),
                                                      _buildHeaderCell("Customer Message", width / 9, width),
                                                      _buildHeaderCell("Complaint Category", width / 9, width),
                                                      _buildHeaderCell("Complaint Type", width / 9, width),
                                                      _buildHeaderCell("Category of Issue", width / 9, width),
                                                      _buildHeaderCell("Complaint Brief", width / 8.5, width),
                                                      _buildHeaderCell("Assigned to", width / 10, width),
                                                      _buildHeaderCell("", width / 10, width), // Edit column
                                                    ],
                                                  ),
                                                ),
                                                // Data rows (without status column)
                                                Expanded(
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.vertical,
                                                    child: Consumer<PendingTasksProvider>(
                                                        builder: (context, tValue, _) {
                                                          if (tValue.isLoadingFetchpendingTask) {
                                                            return Container(
                                                              height: height / 2,
                                                              width: width,
                                                              alignment: Alignment.center,
                                                              child: const Column(
                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                children: [
                                                                  Center(
                                                                    child: CircularProgressIndicator(color: Colors.blue),
                                                                  ),
                                                                ],
                                                              ),
                                                            );
                                                          }
                                                          else if (tValue.pendingTaskList.isEmpty) {
                                                            return Container(
                                                              height: height / 2,
                                                              width: width,
                                                              alignment: Alignment.center,
                                                              child: Column(
                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                children: [
                                                                  Text(
                                                                    "No records found",
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black54,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 80,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            );
                                                          }
                                                          else {
                                                            return Column(
                                                              children: List.generate(tValue.pendingTaskList.length, (index) {
                                                                var activity = tValue.pendingTaskList[index];
                                                                Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                                                return Container(
                                                                  decoration: BoxDecoration(color: colorRow),
                                                                  height: height / 15,
                                                                  child: Row(
                                                                    children: [
                                                                      _buildDataCell((activity.sl).toString(), width / 19, width, height),
                                                                      _buildDataCell(activity.customerRegion, width / 8, width, height),
                                                                      _buildDataCell(activity.customerRoute, width / 9, width, height),
                                                                      _buildDataCell(activity.agentName, width / 9, width, height),
                                                                      _buildDataCell(activity.customerCategory, width / 7, width, height),
                                                                      _buildDataCell(activity.customerName, width / 10, width, height),
                                                                      _buildDataCell(activity.customerId, width / 9, width, height),
                                                                      _buildDataCell(
                                                                          activity.customerPhoneNumber != null && activity.customerPhoneNumber.isNotEmpty
                                                                              ? "+ ${activity.customerPhoneNumber[0]}"
                                                                              : "",
                                                                          width / 9, width, height
                                                                      ),
                                                                      _buildDataCell(activity.deliveryDay, width / 9.5, width, height),
                                                                      _buildDataCell(activity.customerBuildingName, width / 9.5, width, height),
                                                                      _buildDataCell(activity.customerFloorNo, width / 9, width, height),
                                                                      _buildDataCell(activity.customerRoomNo, width / 8, width, height),
                                                                      _buildDataCell(activity.date, width / 9, width, height),
                                                                      _buildDataCell(activity.time, width / 7, width, height),
                                                                      _buildDataCell(activity.customerMessage, width / 9, width, height),
                                                                      _buildDataCell(activity.mainIssue, width / 9, width, height),
                                                                      _buildDataCell(activity.subIssue, width / 9, width, height),
                                                                      _buildDataCell(
                                                                          activity.subDetailIssue.isNotEmpty ? activity.subDetailIssue : "-----------",
                                                                          width / 9, width, height
                                                                      ),
                                                                      _buildDataCell(activity.complaintBrief, width / 8.5, width, height),
                                                                      _buildDataCell(activity.assignedTo, width / 10, width, height),
                                                                      // Edit button
                                                                      _buildEditCell(activity, width, height, context),
                                                                    ],
                                                                  ),
                                                                );
                                                              }),
                                                            );
                                                          }
                                                        }
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        // Fixed Status Column
                                        Container(
                                          width: width / 9,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            border: Border(
                                              left: BorderSide(color: Colors.grey.shade300, width: 1),
                                            ),
                                          ),
                                          child: Column(
                                            children: [
                                              // Status Header
                                              Container(
                                                height: 54,
                                                decoration: BoxDecoration(
                                                  color: tableblue,
                                                  borderRadius: const BorderRadius.only(
                                                    topRight: Radius.circular(8),
                                                  ),
                                                ),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      "Status",
                                                      style: GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                    const SizedBox(width: 8),
                                                    Image.asset("assets/images/sort icon.png", scale: height / 125),
                                                  ],
                                                ),
                                              ),
                                              // Status Data
                                              Expanded(
                                                child: SingleChildScrollView(
                                                  scrollDirection: Axis.vertical,
                                                  child: Consumer<PendingTasksProvider>(
                                                      builder: (context, tValue, _) {
                                                        if (tValue.isLoadingFetchpendingTask) {
                                                          return Container(
                                                            height: height / 2,
                                                            alignment: Alignment.center,
                                                            child: const SizedBox.shrink(),
                                                          );
                                                        } else if (tValue.pendingTaskList.isEmpty) {
                                                          return Container(
                                                            height: height / 2,
                                                            alignment: Alignment.center,
                                                            child: const SizedBox.shrink(),
                                                          );
                                                        } else {
                                                          return Column(
                                                            children: List.generate(tValue.pendingTaskList.length, (index) {
                                                              var activity = tValue.pendingTaskList[index];
                                                              Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                                              return _buildStatusCell(activity, width, height, context, colorRow);
                                                            }),
                                                          );
                                                        }
                                                      }
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    );
                                  }
                              ),
                            ),
                            // Pagination
                            PaginationForPendingTaskWidget(callType: "TICKET")
                          ],
                        ),
                      ),
                    ),

                ],
                );


                Container(
                  color: Colors.red,
                 height: 500,
                 width: 50,
                );
              }
      ),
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
Widget _buildHeaderCell(String text, double width, double screenWidth) {
  return SizedBox(
    width: width,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          color: Colors.black,
          fontWeight: FontWeight.w500,
          fontSize: screenWidth / 120,
        ),
      ),
    ),
  );
}

// Helper method for data cells
Widget _buildDataCell(String text, double width, double screenWidth, double screenHeight) {
  return SizedBox(
    width: width,
    height: screenHeight / 15,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: GoogleFonts.poppins(
            color: Colors.black87,
            fontWeight: FontWeight.w400,
            fontSize: screenWidth / 125,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ),
  );
}

// Helper method for edit cell
Widget _buildEditCell(dynamic activity, double width, double height, BuildContext context) {
  return SizedBox(
    width: width / 10,
    height: height / 15,
    child: Consumer<CustomerCareWebMainProvider>(
        builder: (context, provider1, child) {
          return InkWell(
            onTap: () {
              provider1.initializeTicketData(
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
            child: Center(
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
                    )
                ),
              ),
            ),
          );
        }
    ),
  );
}

// Helper method for status cell
Widget _buildStatusCell(dynamic activity, double width, double height, BuildContext context, Color colorRow) {
  return Container(
    height: height / 15,
    decoration: BoxDecoration(color: colorRow),
    child: Consumer<CustomerCareWebMainProvider>(
      builder: (context, value, child) {
        return Center(
          child: Container(
            width: width / 12,
            height: height / 26,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: activity.customerStatus.toUpperCase() == "COMPLETED"
                  ? Colors.green.shade100
                  : Colors.red.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButtonHideUnderline(
              child: StatefulBuilder(
                builder: (context, setState) {
                  String selectedStatus = activity.customerStatus == "-" ? "PENDING" : activity.customerStatus.toUpperCase();

                  return DropdownButton<String>(
                    value: selectedStatus,
                    icon: const Icon(Icons.arrow_drop_down, size: 16),
                    isExpanded: true,
                    items: ["PENDING", "COMPLETED"].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(
                          value,
                          style: TextStyle(
                            fontSize: width / 145,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      if (newValue != null && newValue != selectedStatus) {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            backgroundColor: whiteF4F4,
                            content: Container(
                              height: height/6,
                              width: width/5,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text("Confirm Status Change",
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 17,
                                    ),),
                                  sizedBoxHT15,
                                  Text("Change status to \"$newValue\"?",
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: black1111,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  sizedBoxHT20,
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      InkWell(
                                        onTap: () => Navigator.pop(context),
                                        child: Container(
                                            padding:const EdgeInsets.symmetric(
                                              horizontal: 25,
                                              vertical: 8,
                                            ),
                                            decoration:BoxDecoration(
                                                borderRadius: BorderRadius.circular(63),
                                                color: clFFFFFF
                                            ),
                                            child: Center(child: Text(
                                              "Cancel",
                                              style: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 16,
                                                  color: blue2C3F),
                                            ))),
                                      ),
                                      sizedBoxWT10,
                                      InkWell(
                                        onTap: () {
                                          setState(() {
                                            selectedStatus = newValue;
                                            activity.customerStatus = newValue;
                                            value.updateCustomerCareTicketStatus(
                                              activity.id,
                                              newValue,
                                            );
                                            Provider.of<PendingTasksProvider>(context, listen: false).changeTicketRaisedStatusCount(newValue);
                                          });
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(
                                              content: Text('Status changed successfully'),
                                              duration: Duration(seconds: 2),
                                              backgroundColor: Colors.green,
                                              behavior: SnackBarBehavior.floating,
                                            ),
                                          );
                                          Navigator.pop(context);
                                        },
                                        child: Container(
                                            padding:const EdgeInsets.symmetric(
                                              horizontal: 25,
                                              vertical: 8,
                                            ),
                                            decoration:BoxDecoration(
                                                borderRadius: BorderRadius.circular(63),
                                                color: blue2C3F
                                            ),
                                            child: Text("Confirm",
                                              style: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 16,
                                                  color: clFFFFFF),)),
                                      ),

                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }
                    },
                  );
                },
              ),
            ),
          ),
        );
      },
    ),
  );
}