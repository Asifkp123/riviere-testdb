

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
  return  Expanded(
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
                  const SizedBox(height: 20,),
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
                                                  "Building Name",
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
                                                  "Floor Number",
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
                                                  "Room Number",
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
                                                  "Ticket Raised Date",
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
                                                  "Ticket Raised Time",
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
                                                  "Customer Message",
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
                                                  "Complaint Category",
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
                                                  "Complaint Type",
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
                                                  "Category of Issue",
                                                  style: GoogleFonts.poppins(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: width / 120,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(
                                                width: width / 8.5,
                                                child: Text(
                                                  "Complaint Brief",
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
                                                  "Assigned to",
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
                                                  "",
                                                  style: GoogleFonts.poppins(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: width / 120,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(
                                                width: width / 9,
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.start,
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
                                            ],
                                          ),
                                        ),                                      Flexible(
                                          fit: FlexFit.tight,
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
                                                              child: CircularProgressIndicator(color: Colors.blue,),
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
                                                    } else {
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
                                                          12:FixedColumnWidth(width/9),
                                                          13:FixedColumnWidth(width/7),
                                                          14:FixedColumnWidth(width/9),
                                                          15:FixedColumnWidth(width/8.5),
                                                          16:FixedColumnWidth(width/8.5),
                                                          17:FixedColumnWidth(width/8.5),
                                                          // 16:FixedColumnWidth(width/9),
                                                          18:FixedColumnWidth(width/10),
                                                          19:FixedColumnWidth(width/10),
                                                          19:FixedColumnWidth(width/10),
                                                          20:FixedColumnWidth(width/9),
                                                          21:FixedColumnWidth(width/10),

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
                                                              tableCellText(activity.customerPhoneNumber != null && activity.customerPhoneNumber.isNotEmpty ? "+ ${activity.customerPhoneNumber[0]}" : "", width, height),                                                 tableCellText(activity.deliveryDay, width, height),
                                                              tableCellText(activity.customerBuildingName, width, height),
                                                              tableCellText(activity.customerFloorNo, width, height),
                                                              tableCellText(activity.customerRoomNo, width, height),
                                                              tableCellText(activity.date, width, height),
                                                              tableCellText(activity.time, width, height),
                                                              tableCellText(activity.customerMessage, width, height),
                                                              tableCellText(activity.mainIssue, width, height),
                                                              tableCellText(activity.subIssue, width, height),
                                                              tableCellText(activity.subDetailIssue.isNotEmpty?activity.subDetailIssue:"-----------", width, height),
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
                                                                                // from: "edit",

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
                                                                child: Consumer<CustomerCareWebMainProvider>(
                                                                  builder: (context, value, child) {
                                                                    return Container(
                                                                      alignment: Alignment.centerLeft,
                                                                      height: height / 15,
                                                                      child: Container(
                                                                        width: width / 10,
                                                                        height: height / 26,
                                                                        padding: const EdgeInsets.symmetric(horizontal: 8),
                                                                        decoration: BoxDecoration(
                                                                          color: activity.customerStatus.toUpperCase() == "COMPLETED"
                                                                              ? Colors.green.shade100
                                                                              : Colors.red.shade100,
                                                                          borderRadius: BorderRadius.circular(12),
                                                                          // border: Border.all(
                                                                          //   color: activity.customerStatus.toUpperCase() == "COMPLETED"
                                                                          //       ? Colors.green
                                                                          //       : Colors.red,
                                                                          //   width: 1,
                                                                          // ),
                                                                        ),
                                                                        child: DropdownButtonHideUnderline(
                                                                          child: StatefulBuilder(
                                                                            builder: (context, setState) {
                                                                              String selectedStatus = activity.customerStatus == "-" ? "PENDING" : activity.customerStatus.toUpperCase();

                                                                              return DropdownButton<String>(
                                                                                value: selectedStatus,
                                                                                icon: const Icon(Icons.arrow_drop_down),
                                                                                items: ["PENDING", "COMPLETED"].map((String value) {
                                                                                  return DropdownMenuItem<String>(
                                                                                    value: value,
                                                                                    child: Text(
                                                                                      value,
                                                                                      style: TextStyle(
                                                                                        fontSize: width / 135,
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
                                                                                        title: const Text("Confirm Status Change"),
                                                                                        content: Text("Change status to \"$newValue\"?"),
                                                                                        actions: [
                                                                                          TextButton(
                                                                                            onPressed: () => Navigator.pop(context),
                                                                                            child: const Text("Cancel"),
                                                                                          ),
                                                                                          TextButton(
                                                                                            onPressed: () {
                                                                                              setState(() {
                                                                                                selectedStatus = newValue;
                                                                                                activity.customerStatus = newValue;
                                                                                                value.updateCustomerCareTicketStatus(
                                                                                                  activity.id,
                                                                                                  newValue,
                                                                                                );
                                                                                              });
                                                                                              ScaffoldMessenger.of(context).showSnackBar(
                                                                                                SnackBar(
                                                                                                  content: const Text('Status changed successfully'),
                                                                                                  duration: const Duration(seconds: 2),
                                                                                                  backgroundColor: Colors.green,
                                                                                                  behavior: SnackBarBehavior.floating,
                                                                                                ),
                                                                                              );
                                                                                              Navigator.pop(context);
                                                                                            },
                                                                                            child: const Text("Confirm"),
                                                                                          ),
                                                                                        ],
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
                                                              ),

                                                            ],
                                                          );
                                                        }),

                                                      );
                                                    }




                                                  })),
                                        ),
                                      ],
                                    ),
                                  );
                                }
                            ),
                          ),

                          ///pagination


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