import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTasksProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_task_location_task_widget.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/views/customersScreen/addCustomerScreen.dart';
import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';
import '../../Widgets/showDialogs/ExistingCustomer_showDialog.dart';
import '../../Widgets/showDialogs/NewCustomer_showDialog.dart';
import 'editPendingTasks.dart';
import 'loadMoreForPendingTask.dart';


class PendingTaskExistingCustomer extends StatefulWidget {
  PendingTaskExistingCustomer({super.key});

  @override
  State<PendingTaskExistingCustomer> createState() => _PendingTaskExistingCustomerState();
}

class _PendingTaskExistingCustomerState extends State<PendingTaskExistingCustomer> {
  final selectedRouteNotifier = ValueNotifier<String?>(null);

  ScrollController verticalScrollCT= ScrollController();


  @override
  void initState() {
    super.initState();
    // Fetch pending tasks after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchInitalPendingTasks("EXISTING CUSTOMER",context);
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
    return  WillPopScope(
      onWillPop: () async{
        return false;
      },
      child: Expanded(
        child: Consumer<PendingTasksProvider>(
              builder: (context,provider,child) {
                return Column(
                  children: [
                    // Row(
                    //   children: [
                    //     Container(
                    //       width: width/5.5,
                    //       height: height/17,
                    //       decoration: BoxDecoration(
                    //         borderRadius: BorderRadius.circular(30),
                    //         border: Border.all(color: grey9B9B),
                    //         boxShadow: [
                    //           BoxShadow(
                    //             color: Colors.black.withOpacity(0.1),
                    //             blurRadius: 4,
                    //             offset: const Offset(0, 2),
                    //           ),
                    //           BoxShadow(
                    //             color: Colors.black.withOpacity(0.2),
                    //             blurRadius: 6,
                    //             spreadRadius: -0.25,
                    //             offset: const Offset(0, 4),
                    //           ),
                    //         ],
                    //       ),
                    //       child: TextField(
                    //         controller: provider.pendingSearchController,
                    //         decoration: InputDecoration(
                    //           prefixIcon:  Icon(Icons.search, color: grey9B9B,size: width/70,),
                    //           hintText: "Search Customer Name, ID",
                    //           hintStyle:  TextStyle(color: grey9B9B,fontSize: width/125),
                    //           filled: true,
                    //           fillColor: Colors.white,
                    //           border: OutlineInputBorder(
                    //             borderRadius: BorderRadius.circular(30),
                    //             borderSide: BorderSide.none,
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //     sizedBoxWT5,
                    //     Consumer<CustomerCareWebMainProvider>(
                    //       builder: (context, value, child) {
                    //         return ElevatedButton(
                    //           style: ElevatedButton.styleFrom(
                    //             elevation: 0,
                    //             padding: EdgeInsets.zero,
                    //             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    //           ),
                    //           onPressed: () => value.selectCusFromDate(context),
                    //           child: Container(
                    //             width: width / 9.3,
                    //             height: height / 17,
                    //             decoration: BoxDecoration(
                    //               color: Colors.white,
                    //               borderRadius: BorderRadius.circular(30),
                    //               border: Border.all(color: Colors.grey),
                    //               boxShadow: [
                    //                 BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                    //                 BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                    //               ],
                    //             ),
                    //             child: Row(
                    //               mainAxisAlignment: MainAxisAlignment.center,
                    //               children: [
                    //                 Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
                    //                 SizedBox(width: 8),
                    //                 Text(  formatDate(value.fromDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
                    //               ],
                    //             ),
                    //           ),
                    //         );
                    //       },
                    //     ),
                    //     SizedBox(width: 5),
                    //     Consumer<CustomerCareWebMainProvider>(
                    //       builder: (context, value, child) {
                    //         return ElevatedButton(
                    //           style: ElevatedButton.styleFrom(
                    //             elevation: 0,
                    //             padding: EdgeInsets.zero,
                    //             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    //           ),
                    //           onPressed: () => value.selectCusToDate(context),
                    //           child: Container(
                    //             width: width / 9.3,
                    //             height: height / 17,
                    //             decoration: BoxDecoration(
                    //               color: Colors.white,
                    //               borderRadius: BorderRadius.circular(30),
                    //               border: Border.all(color: Colors.grey),
                    //               boxShadow: [
                    //                 BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                    //                 BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                    //               ],
                    //             ),
                    //             child: Row(
                    //               mainAxisAlignment: MainAxisAlignment.center,
                    //               children: [
                    //                 Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
                    //                 SizedBox(width: 8),
                    //                 Text( formatDate(value.toDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
                    //               ],
                    //             ),
                    //           ),
                    //         );
                    //       },
                    //     ),
                    //     SizedBox(width: 5),
                    //
                    //     Consumer<CustomerCareWebMainProvider>(
                    //         builder: (context, cu, _) {
                    //           return Consumer<CustomerCareWebMainProvider>(
                    //               builder: (context, val, child) {
                    //                 return Container(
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
                    //                   child:  Padding(
                    //                     padding: const EdgeInsets.symmetric(horizontal: 10),
                    //                     child: Center(
                    //                       child: Consumer<CustomerCareWebMainProvider>(
                    //                         builder:
                    //                             (context, dropdownState, child) {
                    //                           if (dropdownState
                    //                               .dateRanges.isNotEmpty &&
                    //                               !dropdownState.dateRanges
                    //                                   .contains(dropdownState
                    //                                   .selectedWeek)) {
                    //                             dropdownState.selectCusWeekDate(dropdownState.dateRanges.first);
                    //                           }
                    //                           return DropdownButtonHideUnderline(
                    //                             child: DropdownButton2<dynamic>(
                    //                               iconStyleData: IconStyleData(
                    //                                 icon: Icon(
                    //                                   Icons
                    //                                       .keyboard_arrow_down_outlined,
                    //                                   color: cl000000,
                    //                                   size: width / 123.42857,
                    //                                 ),
                    //                               ),
                    //                               isExpanded: true,
                    //                               items: dropdownState.dateRanges
                    //                                   .map((item) {
                    //                                 return DropdownMenuItem(
                    //                                   value: item,
                    //                                   child: Column(
                    //                                     mainAxisAlignment:
                    //                                     MainAxisAlignment
                    //                                         .spaceBetween,
                    //                                     crossAxisAlignment:
                    //                                     CrossAxisAlignment
                    //                                         .start,
                    //                                     children: [
                    //                                       Text(
                    //                                         item,
                    //                                         style: TextStyle(
                    //                                           fontSize: width / 125,
                    //                                           color: cl000000,
                    //                                         ),
                    //                                       ),
                    //                                       const Divider(
                    //                                         color: clF2F2F2,
                    //                                         thickness: 1,
                    //                                       ),
                    //                                     ],
                    //                                   ),
                    //                                 );
                    //                               }).toList(),
                    //                               value: dropdownState.selectedWeek,
                    //                               onChanged: (value) {
                    //                                 dropdownState.selectCusWeekDate(value);
                    //                                 dropdownState.weekClear();
                    //                               },
                    //                               buttonStyleData: ButtonStyleData(
                    //                                 // height: height / 18,
                    //                                 width: width / 8,
                    //                               ),
                    //                               dropdownStyleData:
                    //                               DropdownStyleData(
                    //                                 maxHeight: height / 3,
                    //                               ),
                    //                               menuItemStyleData:
                    //                               MenuItemStyleData(
                    //                                 height: height / 12,
                    //                               ),
                    //                               selectedItemBuilder:
                    //                                   (BuildContext context) {
                    //                                 return dropdownState.dateRanges
                    //                                     .map((item) {
                    //                                   return Container(
                    //                                     // height: height /
                    //                                     //     18,
                    //                                     // Ensuring the selected item text height matches
                    //                                     alignment:
                    //                                     Alignment.centerLeft,
                    //                                     child: Text(
                    //                                       item,
                    //                                       style:
                    //                                       GoogleFonts.poppins(
                    //                                         color: dropdownState
                    //                                             .selectedWeek ==
                    //                                             "Select Week"
                    //                                             ? clB4B4B4
                    //                                             : cl000000,
                    //                                         fontWeight:
                    //                                         FontWeight.w500,
                    //                                         fontSize: width / 125,
                    //                                       ),
                    //                                     ),
                    //                                   );
                    //                                 }).toList();
                    //                               },
                    //                               onMenuStateChange: (isOpen) {
                    //                                 if (!isOpen) {}
                    //                               },
                    //                             ),
                    //                           );
                    //                         },
                    //                       ),
                    //                     ),
                    //                   ),
                    //                 );
                    //               });
                    //         }),
                    //
                    //     SizedBox(width: 5),
                    //
                    //     Consumer<CustomerCareWebMainProvider>(
                    //         builder: (context, cu, _) {
                    //           return Consumer<CustomerCareWebMainProvider>(
                    //               builder: (context, val, child) {
                    //                 return  Container(
                    //                     width: width / 9.3,
                    //                     height: height / 17,
                    //                     decoration: BoxDecoration(
                    //                       color: Colors.white,
                    //                       borderRadius: BorderRadius.circular(30),
                    //                       border: Border.all(color: Colors.grey),
                    //                       boxShadow: [
                    //                         BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                    //                         BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                    //                       ],
                    //                     ),
                    //                     child:  Padding(
                    //                       padding: const EdgeInsets.symmetric(horizontal: 10),
                    //                       child: Center(
                    //                         child:Consumer<CustomerCareWebMainProvider>(
                    //                           builder:
                    //                               (context, dropdownState, child) {
                    //                             List<String> months = [
                    //                               "Select Month",
                    //                               "January",
                    //                               "February",
                    //                               "March",
                    //                               "April",
                    //                               "May",
                    //                               "June",
                    //                               "July",
                    //                               "August",
                    //                               "September",
                    //                               "October",
                    //                               "November",
                    //                               "December"
                    //                             ];
                    //                             if (months.isNotEmpty &&
                    //                                 !months.contains(dropdownState
                    //                                     .selectedActivityMonth)) {
                    //                               dropdownState
                    //                                   .selectMonth(months.first);
                    //                             }
                    //                             return DropdownButtonHideUnderline(
                    //                               child: DropdownButton2<dynamic>(
                    //                                 iconStyleData: IconStyleData(
                    //                                   icon: Icon(
                    //                                     Icons
                    //                                         .keyboard_arrow_down_outlined,
                    //                                     color: cl000000,
                    //                                     size: width / 120,
                    //                                   ),
                    //                                 ),
                    //                                 isExpanded: true,
                    //                                 items: months.map((item) {
                    //                                   return DropdownMenuItem(
                    //                                     value: item,
                    //                                     child: Column(
                    //                                       mainAxisAlignment:
                    //                                       MainAxisAlignment
                    //                                           .spaceBetween,
                    //                                       crossAxisAlignment:
                    //                                       CrossAxisAlignment
                    //                                           .start,
                    //                                       children: [
                    //                                         Text(
                    //                                           item,
                    //                                           style: TextStyle(
                    //                                             fontSize: width / 125,
                    //                                             color: cl000000,
                    //                                           ),
                    //                                         ),
                    //                                         const Divider(
                    //                                           color: clF2F2F2,
                    //                                           thickness: 1,
                    //                                         ),
                    //                                       ],
                    //                                     ),
                    //                                   );
                    //                                 }).toList(),
                    //                                 value:
                    //                                 dropdownState.selectedActivityMonth,
                    //                                 onChanged: (value) {
                    //                                   dropdownState
                    //                                       .selectMonth(value);
                    //                                   dropdownState.monthClear();
                    //                                 },
                    //                                 buttonStyleData: ButtonStyleData(
                    //                                   height: height / 5,
                    //                                   width: width / 8,
                    //                                 ),
                    //                                 dropdownStyleData:
                    //                                 DropdownStyleData(
                    //                                   maxHeight: height / 3,
                    //                                 ),
                    //                                 menuItemStyleData:
                    //                                 const MenuItemStyleData(
                    //                                   // height: height / 18,
                    //                                 ),
                    //                                 selectedItemBuilder:
                    //                                     (BuildContext context) {
                    //                                   return months.map((item) {
                    //                                     return Container(
                    //                                       height: height /
                    //                                           18, // Ensuring the selected item text height matches
                    //                                       alignment:
                    //                                       Alignment.centerLeft,
                    //                                       child: Text(
                    //                                         item,
                    //                                         style:
                    //                                         GoogleFonts.poppins(
                    //                                           color: dropdownState
                    //                                               .selectedActivityMonth == "Select Month"
                    //                                               ? clB4B4B4
                    //                                               : cl000000,
                    //                                           fontWeight: FontWeight.w500,
                    //                                           fontSize: width / 125,
                    //                                         ),
                    //                                       ),
                    //                                     );
                    //                                   }).toList();
                    //                                 },
                    //                                 onMenuStateChange: (isOpen) {
                    //                                   if (!isOpen) {}
                    //                                 },
                    //                               ),
                    //                             );
                    //                           },
                    //                         ),
                    //                       ),
                    //                     ));
                    //               });
                    //         }),
                    //     sizedBoxWT5,
                    //     Consumer<PendingTasksProvider>(
                    //       builder: (context, value100, child) {
                    //         return buildDropdownField(
                    //           'Select region',
                    //           value100.regionModelList.map((e) => e.regionName).toList(),
                    //           value100.selectedPendingTaskRegion,
                    //               (value) {
                    //             value100.selectedPendingTaskRegion.value = value;
                    //             value100.fetchRoutesByRegion(value!);
                    //             print("Selected status: $value");
                    //           },
                    //           width / 9.3,
                    //           height / 17,
                    //           baseIconSize,
                    //           baseFontSize,
                    //         );
                    //       },
                    //     ),
                    //     sizedBoxWT5,
                    //     Consumer<PendingTasksProvider>(
                    //       builder: (context, value123, child) {
                    //         return buildDropdownField(
                    //           'Select Route',
                    //           value123.routeList,
                    //           value123.selectedPendingTaskRoute, (value) {
                    //           value123.selectedPendingTaskRoute.value = value;
                    //           print("Selected status: $value");
                    //         },
                    //           width / 9.3,
                    //           height / 17,
                    //           baseIconSize,
                    //           baseFontSize,
                    //         );
                    //       },
                    //     ),
                    //     sizedBoxWT5,
                    //     ElevatedButton(
                    //       style: ElevatedButton.styleFrom(
                    //         elevation: 0,
                    //         padding: EdgeInsets.zero,
                    //         shape: RoundedRectangleBorder(
                    //           borderRadius: BorderRadius.circular(30),
                    //         ),
                    //       ),
                    //       onPressed: () {
                    //         provider.fetchInitalPendingTasks("EXISTING CUSTOMER");
                    //
                    //       },
                    //
                    //       child: Container(
                    //         width: width/10.5,
                    //         height: height/17,
                    //         decoration: BoxDecoration(
                    //           color: blue3F9D,
                    //           borderRadius: BorderRadius.circular(28),
                    //           boxShadow: [
                    //             BoxShadow(
                    //               color: Colors.black.withOpacity(0.1),
                    //               blurRadius: 4,
                    //               offset: const Offset(0, 2),
                    //             ),
                    //             BoxShadow(
                    //               color: Colors.black.withOpacity(0.2),
                    //               blurRadius: 6,
                    //               spreadRadius: -0.25,
                    //               offset: const Offset(0, 4),
                    //             ),
                    //           ],
                    //         ),
                    //         child: Row(
                    //           mainAxisAlignment: MainAxisAlignment.center,
                    //           children: [
                    //             Icon(Icons.search, color: whiteFFFF,size: width/50,),
                    //             sizedBoxWT5,
                    //             Text_Widget(
                    //               text: "Search",
                    //               fontSize: width/118,
                    //               fontweight: wt500,
                    //               color: Colors.white,
                    //             )
                    //           ],
                    //         ),
                    //       ),
                    //     ),
                    //     sizedBoxWT5,
                    //     // Replay button
                    //     ElevatedButton(
                    //       style: ElevatedButton.styleFrom(
                    //         elevation: 0,
                    //         padding: EdgeInsets.zero,
                    //         shape: RoundedRectangleBorder(
                    //           borderRadius: BorderRadius.circular(30),
                    //         ),
                    //       ),
                    //       onPressed: () {
                    //         provider.resetAndFetchPendingTaskProvider("EXISTING CUSTOMER");
                    //       },
                    //       child: Container(
                    //         width: width/38,
                    //         height: height/17,
                    //         decoration: BoxDecoration(
                    //           shape: BoxShape.circle,
                    //           color: blue3F9D,
                    //           boxShadow: [
                    //             BoxShadow(
                    //               color: Colors.black.withOpacity(0.1),
                    //               blurRadius: 4,
                    //               offset: const Offset(0, 2),
                    //             ),
                    //             BoxShadow(
                    //               color: Colors.black.withOpacity(0.2),
                    //               blurRadius: 6,
                    //               spreadRadius: -0.25,
                    //               offset: const Offset(0, 4),
                    //             ),
                    //           ],
                    //         ),
                    //         child: Icon(Icons.replay, color: whiteFFFF,size: width/50,),
                    //       ),
                    //     )
                    //   ],
                    // ),
                    sizedBoxHT8,
                    Consumer<PendingTasksProvider>(
                        builder: (context,value,child) {
                          return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: height/16.5,
                                width:width/2.3,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(8)
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(5),
                                  child: Row(mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Text_Widget(text: "Total Enquiries", fontSize: width/138,fontweight: FontWeight.w500,),
                                      sizedBoxWT30,
                                      Text_Widget(text: value.pendingTaskDocCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                                    ],
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              // Container(
                              //   height: height/12.5,
                              //   width:width/6.2,
                              //   decoration: BoxDecoration(
                              //       color: blueF3FF,
                              //       borderRadius: BorderRadius.circular(8)
                              //   ),
                              //   child: Padding(
                              //     padding: const EdgeInsets.all(5),
                              //     child: Column(mainAxisAlignment: MainAxisAlignment.center,
                              //       crossAxisAlignment: CrossAxisAlignment.start,
                              //       children: [
                              //         Text_Widget(text: "Active", fontSize: width/138,fontweight: FontWeight.w500,),
                              //         sizedBoxHT5,
                              //         Text_Widget(text: "60", fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                              //       ],
                              //     ),
                              //   ),
                              // ),
                              // sizedBoxWT5,
                              // Container(
                              //   height: height/12.5,
                              //   width: width/6.2,
                              //   decoration: BoxDecoration(
                              //       color: blueF3FF,
                              //       borderRadius: BorderRadius.circular(8)
                              //   ),
                              //   child: Padding(
                              //     padding: const EdgeInsets.all(5),
                              //     child: Column(mainAxisAlignment: MainAxisAlignment.center,
                              //       crossAxisAlignment: CrossAxisAlignment.start,
                              //       children: [
                              //         Text_Widget(text: "Pending", fontSize: width/138,fontweight: FontWeight.w500,),
                              //         sizedBoxHT5,
                              //         Text_Widget(text: "40", fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                              //       ],
                              //     ),
                              //   ),
                              // ),
                              // sizedBoxWT5,
                              // Container(
                              //   height: height/12.5,
                              //   width: width/6.2,
                              //   decoration: BoxDecoration(
                              //       color: blueF3FF,
                              //       borderRadius: BorderRadius.circular(8)
                              //   ),
                              //   child: Padding(
                              //     padding: const EdgeInsets.all(5),
                              //     child: Column(mainAxisAlignment: MainAxisAlignment.center,
                              //       crossAxisAlignment: CrossAxisAlignment.start,
                              //       children: [
                              //         Text_Widget(text: "Not Active", fontSize: width/138,fontweight: FontWeight.w500,),
                              //         sizedBoxHT5,
                              //         Text_Widget(text: "20", fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                              //       ],
                              //     ),
                              //   ),
                              // ),
                              // sizedBoxWT5,
                              // Container(
                              //   height: height/12.5,
                              //   width:width/6.2,
                              //   decoration: BoxDecoration(
                              //       color: blueF3FF,
                              //       borderRadius: BorderRadius.circular(8)
                              //   ),
                              //   child: Padding(
                              //     padding: const EdgeInsets.all(5),
                              //     child: Column(mainAxisAlignment: MainAxisAlignment.center,
                              //       crossAxisAlignment: CrossAxisAlignment.start,
                              //       children: [
                              //         Text_Widget(text: "Deactivated", fontSize: width/138,fontweight: FontWeight.w500,),
                              //         sizedBoxHT5,
                              //         Text_Widget(text: "20", fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                              //       ],
                              //     ),
                              //   ),
                              // ),
                              sizedBoxWT5,
                              InkWell(
                                onTap: () {
                                  value.exportActivityReportToExcel("EXISTING CUSTOMER", context);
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
                                      Image.asset("assets/web/images/excel icon.png",scale:4.5,),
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
                        // width: width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            Container(
                              height: height/1.65,
                              child: Consumer3<MainProvider,CustomerCareWebMainProvider,SalesExecutiveProvider>(
                                  builder: (context, val,value,salesPro, child) {
                                    return SingleChildScrollView(
                                      scrollDirection: Axis.vertical,
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: SingleChildScrollView(
                                              scrollDirection: Axis.horizontal,
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  //header row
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
                                                            "Agent",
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
                                                            "Region",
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
                                                              "Route"),
                                                        ),
                                                        SizedBox(
                                                          width: width / 7,
                                                          child: Text(
                                                              style: GoogleFonts.poppins(
                                                                color: Colors.black,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: width/ 120,
                                                              ),
                                                              "Customer Name"),
                                                        ),
                                                        SizedBox(
                                                          width: width / 10,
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
                                                          width: width/ 9,
                                                          child: Text(
                                                            "Mobile Number",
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
                                                            "DSR",
                                                            style: GoogleFonts.poppins(
                                                              color: Colors.black,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: width/ 120,
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: width / 9.5,
                                                          child: Row(
                                                            children: [
                                                              Text(
                                                                "5 Ballon Bottle",
                                                                style: GoogleFonts.poppins(
                                                                  color: Colors.black,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: width/ 120,
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width:8,
                                                              ),
                                                              Image.asset("assets/web/images/sort icon.png",scale: height/125,)
                                                            ],
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: width / 9,
                                                          child: Row(
                                                            children: [
                                                              Text(
                                                                "Mini Dispenser",
                                                                style: GoogleFonts.poppins(
                                                                  color: Colors.black,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: width/ 120,
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width:8,
                                                              ),
                                                              Image.asset("assets/web/images/sort icon.png",scale: height/125,)
                                                            ],
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: width / 8,
                                                          child: Text(
                                                            "Address",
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
                                                            "Building Name",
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
                                                            "Floor Number",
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
                                                            "Room Number",
                                                            style: GoogleFonts.poppins(
                                                              color:Colors.black,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: width/ 120,
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: width / 8.5,
                                                          child: Row(mainAxisAlignment: MainAxisAlignment.start,
                                                            children: [
                                                              Text(
                                                                "Customer Message",
                                                                style: GoogleFonts.poppins(
                                                                  color:Colors.black,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: width/ 120,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: width / 9,
                                                          child: Row(mainAxisAlignment: MainAxisAlignment.start,
                                                            children: [
                                                              Text(
                                                                "Assigned to",
                                                                style: GoogleFonts.poppins(
                                                                  color:Colors.black,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: width/ 120,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: width / 10,
                                                          child: Row(mainAxisAlignment: MainAxisAlignment.start,
                                                            children: [
                                                              Text(
                                                                "Date",
                                                                style: GoogleFonts.poppins(
                                                                  color:Colors.black,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: width/ 120,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: width / 10,
                                                          child: Row(mainAxisAlignment: MainAxisAlignment.start,
                                                            children: [
                                                              Text(
                                                                "Time",
                                                                style: GoogleFonts.poppins(
                                                                  color: Colors.black,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: width/ 120,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        // SizedBox(
                                                        //   width: width / 10,
                                                        //   child: Row(mainAxisAlignment: MainAxisAlignment.start,
                                                        //     children: [
                                                        //       Text(
                                                        //         "Status",
                                                        //         style: GoogleFonts.poppins(
                                                        //           color: Colors.black,
                                                        //           fontWeight: FontWeight.w500,
                                                        //           fontSize: width/ 120,
                                                        //         ),
                                                        //       ),
                                                        //     ],
                                                        //   ),
                                                        // ),
                                                        SizedBox(
                                                          width: width / 10,
                                                          child: Row(mainAxisAlignment: MainAxisAlignment.start,
                                                            children: [
                                                              Text(
                                                                "",
                                                                style: GoogleFonts.poppins(
                                                                  color: Colors.black,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: width/ 120,
                                                                ),
                                                              ),
                                                            ]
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
                                                  //data rows
                                                  Consumer<PendingTasksProvider>(builder: (context, tValue, _) {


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
                                                    }
                                                    else {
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
                                                        16:FixedColumnWidth(width/9),
                                                        17:FixedColumnWidth(width/10),
                                                        18:FixedColumnWidth(width/10),
                                                        19:FixedColumnWidth(width/10),
                                                        // 20:FixedColumnWidth(width/10),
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
                                                            tableCellText(activity.agentName, width, height),
                                                            tableCellText(activity.customerRegion, width, height),
                                                            tableCellText(activity.customerRoute, width, height),
                                                            tableCellText(activity.customerName, width, height),
                                                            tableCellText(activity.customerId, width, height),
                                                            tableCellText("${activity.customerPhoneNumber[0]}", width, height),
                                                            tableCellText(activity.deliveryDay.join(', '), width, height),
                                                            tableCellText(activity.dsrBottles, width, height),
                                                            tableCellText(activity.fiveGallon, width, height),
                                                            TableCell(
                                                              child: Container(
                                                                alignment: Alignment.centerLeft,
                                                                height: height / 15,
                                                                child: Text(
                                                                  "0",
                                                                  style: GoogleFonts.poppins(
                                                                    color:Colors.black,
                                                                    fontWeight: FontWeight.w500,
                                                                    fontSize:  width/ 135,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),

                                                            tableCellText("${activity.streetName},${activity.mainRoad},${activity.landMark}", width, height),
                                                            tableCellText(activity.customerBuildingName, width, height),
                                                            tableCellText(activity.customerFloorNo, width, height),
                                                            tableCellText(activity.customerRoomNo, width, height),
                                                            tableCellText(activity.customerMessage, width, height),
                                                            tableCellText(activity.assignedTo, width, height),
                                                            tableCellText(activity.date, width, height),
                                                            tableCellText(activity.time, width, height),
                                                            // TableCell(
                                                            //   child: Container(
                                                            //     alignment: Alignment.centerLeft,
                                                            //     height: height / 15,
                                                            //     child: Container(
                                                            //       width: width/18,
                                                            //       height: height/26,
                                                            //       decoration: BoxDecoration(
                                                            //         color: index==1||index==2?webBC8:webFC7,
                                                            //         borderRadius: BorderRadius.circular(12),
                                                            //       ),
                                                            //       child: Center(
                                                            //           child: Text_Widget(text:index==1||index==2? "Pending":"Completed", fontSize:  width/ 135,color: Colors.black,fontweight: FontWeight.w500,)
                                                            //       ),
                                                            //     ),
                                                            TableCell(
                                                              child: Container(
                                                                alignment: Alignment.centerLeft,
                                                                height: height / 15,
                                                                child: InkWell(
                                                                  onTap: () async {
                                                                    showLoaderDialog(context);
                                                                    try {
                                                                      await value.getRegionsForAddNewCustomer();
                                                                      await value.fetchBottlePriceCalculation(value.bottlePriceController.text);

                                                                      if (value.regionList.isNotEmpty) {
                                                                        print(value.regionList[0].regionName);
                                                                        print("carePro.regionList[0].regionName");
                                                                        await salesPro.fetchPetBottlesAndAccessories(value.regionList[0].regionName);
                                                                        value.setSelectedRegion(value.regionList[0].regionName);
                                                                      }
                                                                      await value.fetchAllProducts();
                                                                      await value.fetchRoutes(context, value.regionList.first.regionName);
                                                                      await value.fetchFiveGallonBottlePrice(value.regionList.first.regionName);
                                                                      await value.fetchBottlePriceCalculation("0");
                                                                      // value.assignFixedAccessories(context, value.regionList.first.regionName);
                                                                      await value.fetchDataForEdit(context, activity.customerId);
                                                                    } catch (e) {
                                                                      print("Error loading data: $e");
                                                                    } finally {
                                                                      hideLoader(context);
                                                                    }

                                                                    Navigator.push(
                                                                      context,
                                                                      MaterialPageRoute(
                                                                        builder: (context) => CustomerFormScreen(
                                                                          id: activity.customerId,
                                                                          from: "Existing",
                                                                          isEditing: true,
                                                                          existingMobileNumbers: value.fetchedMobileNumbers,
                                                                          existingWhatsAppIndexes: {0}, // First mobile number is WhatsApp
                                                                          existingManualWhatsApp: value.fetchedWhatsAppNumbers,
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                  child: Container(
                                                                    width: width/18,
                                                                    height: height/26,
                                                                    decoration: BoxDecoration(
                                                                      color:webFC7,
                                                                      borderRadius: BorderRadius.circular(12),
                                                                    ),
                                                                    child: Center(
                                                                        child: Text_Widget(text:"Edit", fontSize:  width/ 135,color: Colors.black,fontweight: FontWeight.w500,)
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        );
                                                      }),

                                                      );
                                                    }


                                                  }),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Container(
                                            width: width / 9,
                                            // height: height/1.9,
                                            decoration: BoxDecoration(
                                              // color: tableblue,
                                              border: Border(
                                                left: BorderSide(color: Colors.grey.shade300, width: 1),
                                              ),
                                            ),
                                            child: Column(
                                              children: [
                                                // Status Header
                                                Container(
                                                  width: width / 9,
                                                  height: 54,
                                                  color: tableblue,
                                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                                  alignment: Alignment.center,
                                                  child: Text(
                                                    "Status",
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: width/ 120,
                                                    ),
                                                  ),
                                                ),
                                                // Status Data
                                                Consumer<PendingTasksProvider>(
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
                                                      }
                                                      else {
                                                        return SizedBox(
                                                          // height: height/2,
                                                          child: Column(
                                                            children: List.generate(tValue.pendingTaskList.length, (index) {
                                                              var activity = tValue.pendingTaskList[index];
                                                              Color colorRow = index.isEven ? Colors.white : whiteF4F4;

                                                              return Container(
                                                                decoration: BoxDecoration(color: colorRow),
                                                                width: width / 9,
                                                                // height: productsList.isNotEmpty ? null : height / 15,
                                                                height: height / 15,
                                                                alignment: Alignment.center,
                                                                padding: EdgeInsets.symmetric(horizontal: 8),
                                                                child: Container(
                                                                  width: width / 18,
                                                                  height: height / 26,
                                                                  decoration: BoxDecoration(
                                                                    color: activity.customerStatus.trim().toLowerCase() == "active"
                                                                        ? webFC7
                                                                        :activity.customerStatus.trim().toLowerCase() == "pending"
                                                                        ?tableblue
                                                                        : webBC8,
                                                                    borderRadius: BorderRadius.circular(12),
                                                                  ),
                                                                  child: Center(
                                                                    child: Text_Widget(
                                                                      text: activity.customerStatus,
                                                                      fontSize: width / 135,
                                                                      color: Colors.black,
                                                                      fontweight: FontWeight.w500,
                                                                    ),
                                                                  ),
                                                                ),
                                                              );
                                                            }),
                                                          ),
                                                        );
                                                      }
                                                    }
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }
                              ),
                            ),
                            PaginationForPendingTaskWidget(callType: "EXISTING CUSTOMER")

                            // Consumer<CustomerCareWebMainProvider>(
                            //     builder: (context,val,child) {
                            //       int totalPages = (val.activityDocCount / val.activityPageSize).ceil();
                            //
                            //       return Container(
                            //         height: height / 12,
                            //         padding: EdgeInsets.only(left: height / 97),
                            //         decoration: BoxDecoration(
                            //           color: Colors.white,
                            //         ),
                            //         child: Row(
                            //           mainAxisAlignment: MainAxisAlignment.center,
                            //           children: [
                            //             InkWell(
                            //               onTap: () {
                            //                 print("Pevioussss");
                            //                 val.fetchPreviousActivity();
                            //               },
                            //               child: Icon(Icons.arrow_back_ios_rounded,size: 15,),
                            //             ),
                            //             SizedBox(width: 20),
                            //             Row(
                            //               children: [
                            //                 if (val.activityCurrentPageIndex > 1)
                            //                   Padding(
                            //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                     child: Text(
                            //                       '1',
                            //                       style: TextStyle(
                            //                         fontWeight: 1 == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                            //                         color: 1 == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                            //                       ),
                            //                     ),
                            //                   ),
                            //                 if (val.activityCurrentPageIndex > 2)
                            //                   Padding(
                            //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                     child: Text(
                            //                       '2',
                            //                       style: TextStyle(
                            //                         fontWeight: 2 == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                            //                         color: 2 == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                            //                       ),
                            //                     ),
                            //                   ),
                            //
                            //                 if (val.activityCurrentPageIndex > 3 && totalPages > 5)
                            //                   Padding(
                            //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                     child: Text("..."),
                            //                   ),
                            //
                            //                 // This condition ensures we only show the previous pages relevant to the current page
                            //                 if (val.activityCurrentPageIndex > 3)
                            //                   Padding(
                            //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                     child: Text(
                            //                       (val.activityCurrentPageIndex - 2).toString(),
                            //                       style: TextStyle(
                            //                         fontWeight: (val.activityCurrentPageIndex - 2) == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                            //                         color: (val.activityCurrentPageIndex - 2) == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                            //                       ),
                            //                     ),
                            //                   ),
                            //                 if (val.activityCurrentPageIndex > 2)
                            //                   Padding(
                            //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                     child: Text(
                            //                       (val.activityCurrentPageIndex - 1).toString(),
                            //                       style: TextStyle(
                            //                         fontWeight: (val.activityCurrentPageIndex - 1) == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                            //                         color: (val.activityCurrentPageIndex - 1) == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                            //                       ),
                            //                     ),
                            //                   ),
                            //
                            //                 Padding(
                            //                   padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                   child: Text(
                            //                     val.activityCurrentPageIndex.toString(),
                            //                     style: TextStyle(
                            //                       fontWeight: FontWeight.bold,
                            //                       color: Color(0xffEE2724),
                            //                     ),
                            //                   ),
                            //                 ),
                            //
                            //                 // Make sure to check totalPages to prevent index out of bounds
                            //                 if (val.activityCurrentPageIndex < val.activityCurrentPageIndex)
                            //                   Padding(
                            //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                     child: Text(
                            //                       (val.activityCurrentPageIndex + 1).toString(),
                            //                       style: TextStyle(
                            //                         fontWeight: (val.activityCurrentPageIndex + 1) == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                            //                         color: (val.activityCurrentPageIndex + 1) == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                            //                       ),
                            //                     ),
                            //                   ),
                            //
                            //                 if (val.activityCurrentPageIndex < val.activityCurrentPageIndex - 1)
                            //                   Padding(
                            //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                     child: Text(
                            //                       (val.activityCurrentPageIndex + 2).toString(),
                            //                       style: TextStyle(
                            //                         fontWeight: (val.activityCurrentPageIndex + 2) == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                            //                         color: (val.activityCurrentPageIndex + 2) == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                            //                       ),
                            //                     ),
                            //                   ),
                            //
                            //                 if (val.activityCurrentPageIndex < totalPages - 3)
                            //                   Padding(
                            //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                     child: Text("..."),
                            //                   ),
                            //                 if (val.activityCurrentPageIndex > 5)
                            //                   Padding(
                            //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                     child: Text(
                            //                       val.activityCurrentPageIndex.toString(),
                            //                       style: TextStyle(
                            //                         fontWeight: val.activityCurrentPageIndex == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                            //                         color: val.activityCurrentPageIndex == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                            //                       ),
                            //                     ),
                            //                   ),
                            //               ],
                            //             ),
                            //
                            //             SizedBox(width: 20),
                            //
                            //             InkWell(
                            //               onTap: () {
                            //                 print("NEXTtTTTT");
                            //                 val.fetchNextActivity("TICKET");
                            //
                            //
                            //               },
                            //               child: Icon(Icons.arrow_forward_ios_outlined,size: 15,),
                            //             ),
                            //           ],
                            //         ),
                            //       );
                            //     }
                            // )
                            // Consumer<MainProvider>(
                            //     builder: (context,val,child) {
                            //       return Container(
                            //         height: height / 12,
                            //         padding: EdgeInsets.only(left: height / 97),
                            //         decoration: BoxDecoration(
                            //           color: Colors.white,
                            //         ),
                            //         child: Row(
                            //           mainAxisAlignment: MainAxisAlignment.center,
                            //           children: [
                            //             InkWell(
                            //               onTap: () {
                            //                 val.previousPage();
                            //               },
                            //               child: Icon(Icons.arrow_back_ios_rounded,size: 15,),
                            //             ),
                            //             SizedBox(width: 20),
                            //             Row(
                            //               children: [
                            //                 if (val.currentPage > 1)
                            //                   Padding(
                            //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                     child: Text(
                            //                       '1',
                            //                       style: TextStyle(
                            //                         fontWeight: 1 == val.currentPage ? FontWeight.bold : FontWeight.normal,
                            //                         color: 1 == val.currentPage ? Color(0xffEE2724) : Colors.black,
                            //                       ),
                            //                     ),
                            //                   ),
                            //                 if (val.currentPage > 2)
                            //                   Padding(
                            //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                     child: Text(
                            //                       '2',
                            //                       style: TextStyle(
                            //                         fontWeight: 2 == val.currentPage ? FontWeight.bold : FontWeight.normal,
                            //                         color: 2 == val.currentPage ? Color(0xffEE2724) : Colors.black,
                            //                       ),
                            //                     ),
                            //                   ),
                            //
                            //                 if (val.currentPage > 3 && val.totalPages > 5)
                            //                   Padding(
                            //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                     child: Text("..."),
                            //                   ),
                            //
                            //                 // This condition ensures we only show the previous pages relevant to the current page
                            //                 if (val.currentPage > 3)
                            //                   Padding(
                            //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                     child: Text(
                            //                       (val.currentPage - 2).toString(),
                            //                       style: TextStyle(
                            //                         fontWeight: (val.currentPage - 2) == val.currentPage ? FontWeight.bold : FontWeight.normal,
                            //                         color: (val.currentPage - 2) == val.currentPage ? Color(0xffEE2724) : Colors.black,
                            //                       ),
                            //                     ),
                            //                   ),
                            //                 if (val.currentPage > 2)
                            //                   Padding(
                            //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                     child: Text(
                            //                       (val.currentPage - 1).toString(),
                            //                       style: TextStyle(
                            //                         fontWeight: (val.currentPage - 1) == val.currentPage ? FontWeight.bold : FontWeight.normal,
                            //                         color: (val.currentPage - 1) == val.currentPage ? Color(0xffEE2724) : Colors.black,
                            //                       ),
                            //                     ),
                            //                   ),
                            //
                            //                 Padding(
                            //                   padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                   child: Text(
                            //                     val.currentPage.toString(),
                            //                     style: TextStyle(
                            //                       fontWeight: FontWeight.bold,
                            //                       color: Color(0xffEE2724),
                            //                     ),
                            //                   ),
                            //                 ),
                            //
                            //                 // Make sure to check totalPages to prevent index out of bounds
                            //                 if (val.currentPage < val.totalPages)
                            //                   Padding(
                            //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                     child: Text(
                            //                       (val.currentPage + 1).toString(),
                            //                       style: TextStyle(
                            //                         fontWeight: (val.currentPage + 1) == val.currentPage ? FontWeight.bold : FontWeight.normal,
                            //                         color: (val.currentPage + 1) == val.currentPage ? Color(0xffEE2724) : Colors.black,
                            //                       ),
                            //                     ),
                            //                   ),
                            //
                            //                 if (val.currentPage < val.totalPages - 1)
                            //                   Padding(
                            //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                     child: Text(
                            //                       (val.currentPage + 2).toString(),
                            //                       style: TextStyle(
                            //                         fontWeight: (val.currentPage + 2) == val.currentPage ? FontWeight.bold : FontWeight.normal,
                            //                         color: (val.currentPage + 2) == val.currentPage ? Color(0xffEE2724) : Colors.black,
                            //                       ),
                            //                     ),
                            //                   ),
                            //
                            //                 if (val.currentPage < val.totalPages - 3)
                            //                   Padding(
                            //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                     child: Text("..."),
                            //                   ),
                            //                 if (val.totalPages > 5)
                            //                   Padding(
                            //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            //                     child: Text(
                            //                       val.totalPages.toString(),
                            //                       style: TextStyle(
                            //                         fontWeight: val.currentPage == val.totalPages ? FontWeight.bold : FontWeight.normal,
                            //                         color: val.currentPage == val.totalPages ? Color(0xffEE2724) : Colors.black,
                            //                       ),
                            //                     ),
                            //                   ),
                            //               ],
                            //             ),
                            //             SizedBox(width: 20),
                            //
                            //             InkWell(
                            //               onTap: () {
                            //                 val.nextPage();
                            //               },
                            //               child: Icon(Icons.arrow_forward_ios_outlined,size: 15,),
                            //             ),
                            //           ],
                            //         ),
                            //       );
                            //     }
                            // )
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }
          // ),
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

