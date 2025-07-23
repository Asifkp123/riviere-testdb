




import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../../Customer Care (Web)/Controllers/activityLogsProvider.dart';
import '../../../../Customer Care (Web)/Controllers/pendingTasksProvider.dart';
import '../../../../Customer Care (Web)/modalClass/activityModel.dart';
import '../../../../Customer Care (Web)/modalClass/modals.dart';
import '../../../../Customer Care (Web)/views/PendingTasksForCustomerCare/loadMoreForPendingTask.dart';
import '../../../../Customer Care (Web)/views/PendingTasksForCustomerCare/pending_task_location_task_widget.dart';
import '../../../../Customer Care (Web)/views/PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';
import '../../../widgets/widget_for_customer_care_manager.dart';

class PhoneordersForAssignedtabs extends StatefulWidget {
  PhoneordersForAssignedtabs({super.key});

  @override
  State<PhoneordersForAssignedtabs> createState() => _PhoneordersForAssignedtabsState();
}

class _PhoneordersForAssignedtabsState extends State<PhoneordersForAssignedtabs> {
  final selectedRouteNotifier = ValueNotifier<String?>(null);

  ScrollController verticalScrollCT = ScrollController();

  @override



  @override
  void initState() {
    super.initState();
    // Fetch pending tasks after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchInitalPendingTasks("PHONEORDER",context);
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchAllPendingTaskPhoneOrderCount();
    });
  }
  Widget build(BuildContext context) {


    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return  WillPopScope(
      onWillPop: () async{
        return false;
      },
      child: Consumer<PendingTasksProvider>(
          builder: (context, provider, child) {
            return Expanded(
              child: Column(
                children: [
                  // Consumer<PendingTasksProvider>(
                  //   builder: (context, provider, child) {
                  //     return Row(
                  //       children: [
                  //         Container(
                  //           width: width / 6.5,
                  //           height: height / 17,
                  //           decoration: BoxDecoration(
                  //             borderRadius: BorderRadius.circular(30),
                  //             border: Border.all(color: Colors.grey),
                  //             boxShadow: [
                  //               BoxShadow(
                  //                   color: Colors.black.withOpacity(0.1),
                  //                   blurRadius: 4,
                  //                   offset: const Offset(0, 2)),
                  //               BoxShadow(
                  //                   color: Colors.black.withOpacity(0.2),
                  //                   blurRadius: 6,
                  //                   spreadRadius: -0.25,
                  //                   offset: const Offset(0, 4)),
                  //             ],
                  //           ),
                  //           child: TextFormField(
                  //             controller: provider.pendingSearchController,
                  //             decoration: InputDecoration(
                  //               prefixIcon: Icon(Icons.search,
                  //                   color: Colors.grey, size: width / 70),
                  //               hintText: "Search Customer Name, ID",
                  //               hintStyle: TextStyle(
                  //                   color: Colors.grey, fontSize: width / 125),
                  //               filled: true,
                  //               fillColor: Colors.white,
                  //               border: OutlineInputBorder(
                  //                   borderRadius: BorderRadius.circular(30),
                  //                   borderSide: BorderSide.none),
                  //             ),
                  //           ),
                  //         ),
                  //         const SizedBox(width: 5),
                  //         Consumer<PendingTasksProvider>(
                  //           builder: (context, value, child) {
                  //             return ElevatedButton(
                  //               style: ElevatedButton.styleFrom(
                  //                 elevation: 0,
                  //                 padding: EdgeInsets.zero,
                  //                 shape: RoundedRectangleBorder(
                  //                     borderRadius: BorderRadius.circular(30)),
                  //               ),
                  //               onPressed: () => value.selectCusFromDate(context),
                  //               child: Container(
                  //                 width: width / 9.3,
                  //                 height: height / 17,
                  //                 decoration: BoxDecoration(
                  //                   color: Colors.white,
                  //                   borderRadius: BorderRadius.circular(30),
                  //                   border: Border.all(color: Colors.grey),
                  //                   boxShadow: [
                  //                     BoxShadow(
                  //                         color: Colors.black.withOpacity(0.1),
                  //                         blurRadius: 4,
                  //                         offset: const Offset(0, 2)),
                  //                     BoxShadow(
                  //                         color: Colors.black.withOpacity(0.2),
                  //                         blurRadius: 6,
                  //                         spreadRadius: -0.25,
                  //                         offset: const Offset(0, 4)),
                  //                   ],
                  //                 ),
                  //                 child: Row(
                  //                   mainAxisAlignment: MainAxisAlignment.center,
                  //                   children: [
                  //                     Icon(Icons.calendar_month_outlined,
                  //                         color: Colors.black, size: width / 70),
                  //                     const SizedBox(width: 8),
                  //                     Text(formatDate(value.fromDate),
                  //                         style: TextStyle(
                  //                             fontSize: width / 118,
                  //                             fontWeight: FontWeight.w500)),
                  //                   ],
                  //                 ),
                  //               ),
                  //             );
                  //           },
                  //         ),
                  //         const SizedBox(width: 5),
                  //         Consumer<PendingTasksProvider>(
                  //           builder: (context, value, child) {
                  //             return ElevatedButton(
                  //               style: ElevatedButton.styleFrom(
                  //                 elevation: 0,
                  //                 padding: EdgeInsets.zero,
                  //                 shape: RoundedRectangleBorder(
                  //                     borderRadius: BorderRadius.circular(30)),
                  //               ),
                  //               onPressed: () => value.selectCusToDate(context),
                  //               child: Container(
                  //                 width: width / 9.3,
                  //                 height: height / 17,
                  //                 decoration: BoxDecoration(
                  //                   color: Colors.white,
                  //                   borderRadius: BorderRadius.circular(30),
                  //                   border: Border.all(color: Colors.grey),
                  //                   boxShadow: [
                  //                     BoxShadow(
                  //                         color: Colors.black.withOpacity(0.1),
                  //                         blurRadius: 4,
                  //                         offset: const Offset(0, 2)),
                  //                     BoxShadow(
                  //                         color: Colors.black.withOpacity(0.2),
                  //                         blurRadius: 6,
                  //                         spreadRadius: -0.25,
                  //                         offset: const Offset(0, 4)),
                  //                   ],
                  //                 ),
                  //                 child: Row(
                  //                   mainAxisAlignment: MainAxisAlignment.center,
                  //                   children: [
                  //                     Icon(Icons.calendar_month_outlined,
                  //                         color: Colors.black, size: width / 70),
                  //                     const SizedBox(width: 8),
                  //                     Text(formatDate(value.toDate),
                  //                         style: TextStyle(
                  //                             fontSize: width / 118,
                  //                             fontWeight: FontWeight.w500)),
                  //                   ],
                  //                 ),
                  //               ),
                  //             );
                  //           },
                  //         ),
                  //         const SizedBox(width: 5),
                  //         Consumer<PendingTasksProvider>(
                  //           builder: (context, cu, _) {
                  //             return Consumer<PendingTasksProvider>(
                  //               builder: (context, val, child) {
                  //                 return Container(
                  //                   width: width / 9.3,
                  //                   height: height / 17,
                  //                   decoration: BoxDecoration(
                  //                     color: Colors.white,
                  //                     borderRadius: BorderRadius.circular(30),
                  //                     border: Border.all(color: Colors.grey),
                  //                     boxShadow: [
                  //                       BoxShadow(
                  //                           color: Colors.black.withOpacity(0.1),
                  //                           blurRadius: 4,
                  //                           offset: const Offset(0, 2)),
                  //                       BoxShadow(
                  //                           color: Colors.black.withOpacity(0.2),
                  //                           blurRadius: 6,
                  //                           spreadRadius: -0.25,
                  //                           offset: const Offset(0, 4)),
                  //                     ],
                  //                   ),
                  //                   child: Padding(
                  //                     padding: const EdgeInsets.symmetric(
                  //                         horizontal: 10),
                  //                     child: Center(
                  //                       child: Consumer<PendingTasksProvider>(
                  //                         builder: (context, dropdownState, child) {
                  //                           if (dropdownState
                  //                                   .dateRanges.isNotEmpty &&
                  //                               !dropdownState.dateRanges.contains(
                  //                                   dropdownState.selectedWeek)) {
                  //                             dropdownState.selectCusWeekDate(
                  //                                 dropdownState.dateRanges.first);
                  //                           }
                  //                           return DropdownButtonHideUnderline(
                  //                             child: DropdownButton2<dynamic>(
                  //                               iconStyleData: IconStyleData(
                  //                                 icon: Icon(
                  //                                     Icons
                  //                                         .keyboard_arrow_down_outlined,
                  //                                     color: cl000000,
                  //                                     size: width / 123.42857),
                  //                               ),
                  //                               isExpanded: true,
                  //                               items: dropdownState.dateRanges
                  //                                   .map((item) {
                  //                                 return DropdownMenuItem(
                  //                                   value: item,
                  //                                   child: Column(
                  //                                     mainAxisAlignment:
                  //                                         MainAxisAlignment
                  //                                             .spaceBetween,
                  //                                     crossAxisAlignment:
                  //                                         CrossAxisAlignment.start,
                  //                                     children: [
                  //                                       Text(item,
                  //                                           style: TextStyle(
                  //                                               fontSize:
                  //                                                   width / 125,
                  //                                               color: cl000000)),
                  //                                       const Divider(
                  //                                           color: clF2F2F2,
                  //                                           thickness: 1),
                  //                                     ],
                  //                                   ),
                  //                                 );
                  //                               }).toList(),
                  //                               value: dropdownState.selectedWeek,
                  //                               onChanged: (value) {
                  //                                 dropdownState
                  //                                     .selectCusWeekDate(value);
                  //                                 dropdownState.weekClear();
                  //                               },
                  //                               buttonStyleData: ButtonStyleData(
                  //                                   width: width / 8),
                  //                               dropdownStyleData:
                  //                                   DropdownStyleData(
                  //                                       maxHeight: height / 3),
                  //                               menuItemStyleData:
                  //                                   MenuItemStyleData(
                  //                                       height: height / 12),
                  //                               selectedItemBuilder:
                  //                                   (BuildContext context) {
                  //                                 return dropdownState.dateRanges
                  //                                     .map((item) {
                  //                                   return Container(
                  //                                     alignment:
                  //                                         Alignment.centerLeft,
                  //                                     child: Text(
                  //                                       item,
                  //                                       style: GoogleFonts.poppins(
                  //                                         color: dropdownState
                  //                                                     .selectedWeek ==
                  //                                                 "Select Week"
                  //                                             ? clB4B4B4
                  //                                             : cl000000,
                  //                                         fontWeight:
                  //                                             FontWeight.w500,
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
                  //               },
                  //             );
                  //           },
                  //         ),
                  //         const SizedBox(width: 5),
                  //         Consumer<PendingTasksProvider>(
                  //           builder: (context, cu, _) {
                  //             return Consumer<PendingTasksProvider>(
                  //               builder: (context, val, child) {
                  //                 return Container(
                  //                   width: width / 9.3,
                  //                   height: height / 17,
                  //                   decoration: BoxDecoration(
                  //                     color: Colors.white,
                  //                     borderRadius: BorderRadius.circular(30),
                  //                     border: Border.all(color: Colors.grey),
                  //                     boxShadow: [
                  //                       BoxShadow(
                  //                           color: Colors.black.withOpacity(0.1),
                  //                           blurRadius: 4,
                  //                           offset: const Offset(0, 2)),
                  //                       BoxShadow(
                  //                           color: Colors.black.withOpacity(0.2),
                  //                           blurRadius: 6,
                  //                           spreadRadius: -0.25,
                  //                           offset: const Offset(0, 4)),
                  //                     ],
                  //                   ),
                  //                   child: Padding(
                  //                     padding: const EdgeInsets.symmetric(
                  //                         horizontal: 10),
                  //                     child: Center(
                  //                       child: Consumer<PendingTasksProvider>(
                  //                         builder: (context, dropdownState, child) {
                  //                           List<String> months = [
                  //                             "Select Month",
                  //                             "January",
                  //                             "February",
                  //                             "March",
                  //                             "April",
                  //                             "May",
                  //                             "June",
                  //                             "July",
                  //                             "August",
                  //                             "September",
                  //                             "October",
                  //                             "November",
                  //                             "December"
                  //                           ];
                  //                           if (months.isNotEmpty &&
                  //                               !months.contains(
                  //                                   dropdownState.selectedMonth)) {
                  //                             dropdownState
                  //                                 .selectMonth(months.first);
                  //                           }
                  //                           return DropdownButtonHideUnderline(
                  //                             child: DropdownButton2<dynamic>(
                  //                               iconStyleData: IconStyleData(
                  //                                 icon: Icon(
                  //                                     Icons
                  //                                         .keyboard_arrow_down_outlined,
                  //                                     color: cl000000,
                  //                                     size: width / 120),
                  //                               ),
                  //                               isExpanded: true,
                  //                               items: months.map((item) {
                  //                                 return DropdownMenuItem(
                  //                                   value: item,
                  //                                   child: Column(
                  //                                     mainAxisAlignment:
                  //                                         MainAxisAlignment
                  //                                             .spaceBetween,
                  //                                     crossAxisAlignment:
                  //                                         CrossAxisAlignment.start,
                  //                                     children: [
                  //                                       Text(item,
                  //                                           style: TextStyle(
                  //                                               fontSize:
                  //                                                   width / 125,
                  //                                               color: cl000000)),
                  //                                       const Divider(
                  //                                           color: clF2F2F2,
                  //                                           thickness: 1),
                  //                                     ],
                  //                                   ),
                  //                                 );
                  //                               }).toList(),
                  //                               value: dropdownState.selectedMonth,
                  //                               onChanged: (value) {
                  //                                 dropdownState.selectMonth(value);
                  //                                 dropdownState.monthClear();
                  //                               },
                  //                               buttonStyleData: ButtonStyleData(
                  //                                   height: height / 5,
                  //                                   width: width / 8),
                  //                               dropdownStyleData:
                  //                                   DropdownStyleData(
                  //                                       maxHeight: height / 3),
                  //                               menuItemStyleData:
                  //                                   const MenuItemStyleData(),
                  //                               selectedItemBuilder:
                  //                                   (BuildContext context) {
                  //                                 return months.map((item) {
                  //                                   return Container(
                  //                                     height: height / 18,
                  //                                     alignment:
                  //                                         Alignment.centerLeft,
                  //                                     child: Text(
                  //                                       item,
                  //                                       style: GoogleFonts.poppins(
                  //                                         color: dropdownState
                  //                                                     .selectedMonth ==
                  //                                                 "Select Month"
                  //                                             ? clB4B4B4
                  //                                             : cl000000,
                  //                                         fontWeight:
                  //                                             FontWeight.w500,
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
                  //               },
                  //             );
                  //           },
                  //         ),
                  //         sizedBoxWT5,
                  //         sizedBoxWT5,
                  //         Consumer<PendingTasksProvider>(
                  //           builder: (context, value100, child) {
                  //             return buildDropdownField(
                  //               'Select region',
                  //               value100.regionModelList
                  //                   .map((e) => e.regionName)
                  //                   .toList(),
                  //               value100.selectedPendingTaskRegion,
                  //               (value) {
                  //                 value100.selectedPendingTaskRegion.value = value;
                  //                 value100.fetchRoutesByRegion(value!);
                  //               },
                  //               width / 9.3,
                  //               height / 17,
                  //               baseIconSize,
                  //               baseFontSize,
                  //             );
                  //           },
                  //         ),
                  //         sizedBoxWT5,
                  //         Consumer<PendingTasksProvider>(
                  //           builder: (context, value123, child) {
                  //             return buildDropdownField(
                  //               'Select Route',
                  //               value123.routeList,
                  //               value123.selectedPendingTaskRoute,
                  //               (value) {
                  //                 value123.selectedPendingTaskRoute.value = value;
                  //               },
                  //               width / 9.3,
                  //               height / 17,
                  //               baseIconSize,
                  //               baseFontSize,
                  //             );
                  //           },
                  //         ),
                  //         sizedBoxWT5,
                  //         const SizedBox(width: 5),
                  //         Consumer<PendingTasksProvider>(
                  //           builder: (context, value100, child) {
                  //             return ElevatedButton(
                  //               style: ElevatedButton.styleFrom(
                  //                 elevation: 0,
                  //                 padding: EdgeInsets.zero,
                  //                 shape: RoundedRectangleBorder(
                  //                     borderRadius: BorderRadius.circular(30)),
                  //               ),
                  //               onPressed: () {
                  //                 value100.fetchInitalPendingTasks("PHONEORDER");
                  //               },
                  //               child: Container(
                  //                 width: width / 12.7,
                  //                 height: height / 17,
                  //                 decoration: BoxDecoration(
                  //                   color: Colors.blue,
                  //                   borderRadius: BorderRadius.circular(28),
                  //                   boxShadow: [
                  //                     BoxShadow(
                  //                         color: Colors.black.withOpacity(0.1),
                  //                         blurRadius: 4,
                  //                         offset: const Offset(0, 2)),
                  //                     BoxShadow(
                  //                         color: Colors.black.withOpacity(0.2),
                  //                         blurRadius: 6,
                  //                         spreadRadius: -0.25,
                  //                         offset: const Offset(0, 4)),
                  //                   ],
                  //                 ),
                  //                 child: Row(
                  //                   mainAxisAlignment: MainAxisAlignment.center,
                  //                   children: [
                  //                     Icon(Icons.search,
                  //                         color: Colors.white, size: width / 50),
                  //                     const SizedBox(width: 5),
                  //                     Text("Search",
                  //                         style: TextStyle(
                  //                             fontSize: width / 118,
                  //                             fontWeight: FontWeight.w500,
                  //                             color: Colors.white)),
                  //                   ],
                  //                 ),
                  //               ),
                  //             );
                  //           },
                  //         ),
                  //         const SizedBox(width: 5),
                  //         Consumer<PendingTasksProvider>(
                  //           builder: (context, value10, child) {
                  //             return ElevatedButton(
                  //               style: ElevatedButton.styleFrom(
                  //                 elevation: 0,
                  //                 padding: EdgeInsets.zero,
                  //                 shape: RoundedRectangleBorder(
                  //                     borderRadius: BorderRadius.circular(30)),
                  //               ),
                  //               onPressed: () {
                  //                 value10.resetAndFetchPendingTaskProvider(
                  //                     "PHONEORDER");
                  //               },
                  //               child: Container(
                  //                 width: width / 40,
                  //                 height: height / 17,
                  //                 decoration: BoxDecoration(
                  //                   shape: BoxShape.circle,
                  //                   color: Colors.blue,
                  //                   boxShadow: [
                  //                     BoxShadow(
                  //                         color: Colors.black.withOpacity(0.1),
                  //                         blurRadius: 4,
                  //                         offset: const Offset(0, 2)),
                  //                     BoxShadow(
                  //                         color: Colors.black.withOpacity(0.2),
                  //                         blurRadius: 6,
                  //                         spreadRadius: -0.25,
                  //                         offset: const Offset(0, 4)),
                  //                   ],
                  //                 ),
                  //                 child: Icon(Icons.replay,
                  //                     color: Colors.white, size: width / 50),
                  //               ),
                  //             );
                  //           },
                  //         ),
                  //       ],
                  //     );
                  //   },
                  // ),
                  sizedBoxHT8,
                  Consumer<PendingTasksProvider>(
                    builder: (context, value, child) {
                      // Calculate counts from pendingTaskList
                      final deliveredCount = value.pendingTaskList
                          .where((activity) =>
                              activity.phoneOrderDeliveryStatus == "COMPLETED")
                          .length
                          .toString();
                      final pendingCount = value.pendingTaskList
                          .where((activity) =>
                              activity.phoneOrderDeliveryStatus == "PENDING")
                          .length
                          .toString();
                      final cancelledCount = value.pendingTaskList
                          .where((activity) =>
                              activity.phoneOrderDeliveryStatus == "CANCELLED")
                          .length
                          .toString();

                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: height / 16.5,
                            width: width / 5.8,
                            decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(8)),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text_Widget(
                                      text: "Total Orders",
                                      fontSize: width / 138,
                                      fontweight: FontWeight.w500),
                                  sizedBoxWT30,
                                  Text_Widget(
                                    text: value.pendingTaskDocCount.toString(),
                                    fontSize: width / 98,
                                    fontweight: FontWeight.w700,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          Container(
                            height: height / 16.5,
                            width: width / 5.8,
                            decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(8)),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text_Widget(
                                      text: "Delivered Orders",
                                      fontSize: width / 138,
                                      fontweight: FontWeight.w500),
                                  sizedBoxWT30,
                                  Text_Widget(
                                    // text: deliveredCount,
                                    text: value.phoneOrders_DeliveredCount.toString(),
                                    fontSize: width / 98,
                                    fontweight: FontWeight.w700,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          Container(
                            height: height / 16.5,
                            width: width / 4.8,
                            decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(8)),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text_Widget(
                                      text: "Pending Orders",
                                      fontSize: width / 138,
                                      fontweight: FontWeight.w500),
                                  sizedBoxWT30,
                                  Text_Widget(
                                    // text: pendingCount,
                                    text: value.phoneOrders_PendingCount.toString(),
                                    fontSize: width / 98,
                                    fontweight: FontWeight.w700,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          Container(
                            height: height / 16.5,
                            width: width / 5.8,
                            decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(8)),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text_Widget(
                                      text: "Cancelled Orders",
                                      fontSize: width / 138,
                                      fontweight: FontWeight.w500),
                                  sizedBoxWT30,
                                  Text_Widget(
                                    // text: cancelledCount,
                                    text: value.phoneOrders_CancelledCount.toString(),
                                    fontSize: width / 98,
                                    fontweight: FontWeight.w700,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          InkWell(
                            onTap: () {
                              value.exportActivityReportToExcel("PHONEORDER");
                            },
                            child: Container(
                              height: height / 16.5,
                              width: width / 8.5,
                              decoration: BoxDecoration(
                                color: blue3F9D,
                                borderRadius: BorderRadius.circular(28),
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2)),
                                  BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 6,
                                      spreadRadius: -0.25,
                                      offset: const Offset(0, 4)),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset("assets/images/excel icon.png",
                                      scale: 4.5),
                                  sizedBoxWT5,
                                  Text_Widget(
                                      text: "Download",
                                      fontSize: width / 108,
                                      fontweight: wt500,
                                      color: Colors.white),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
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
              //             Flexible(
              //               fit: FlexFit.tight,
              //               child: Consumer<CustomerCareWebMainProvider>(
              //                 builder: (context, val, child) {
              //                   return SingleChildScrollView(
              //                     scrollDirection: Axis.horizontal,
              //                     child: Column(
              //                       crossAxisAlignment: CrossAxisAlignment.start,
              //                       children: [
              //                         Container(
              //                           decoration: BoxDecoration(
              //                             color: tableblue,
              //                             borderRadius: BorderRadius.circular(8),
              //                           ),
              //                           height: 54,
              //                           child: Row(
              //                             mainAxisAlignment:
              //                                 MainAxisAlignment.start,
              //                             children: [
              //                               SizedBox(
              //                                 width: width / 19,
              //                                 child: Text(
              //                                   "SL.No",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //                               SizedBox(
              //                                 width: width / 8,
              //                                 child: Text(
              //                                   "Region",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //                               SizedBox(
              //                                 width: width / 9,
              //                                 child: Text(
              //                                   "Route",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //                               SizedBox(
              //                                 width: width / 9,
              //                                 child: Text(
              //                                   "Agent Name",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //                               SizedBox(
              //                                 width: width / 7,
              //                                 child: Text(
              //                                   "Customer type",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //                               SizedBox(
              //                                 width: width / 10,
              //                                 child: Text(
              //                                   "Customer Name",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //                               SizedBox(
              //                                 width: width / 9,
              //                                 child: Text(
              //                                   "Customer ID",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //                               SizedBox(
              //                                 width: width / 9,
              //                                 child: Text(
              //                                   "Mobile Number",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //                               SizedBox(
              //                                 width: width / 9.5,
              //                                 child: Text(
              //                                   "Service Day",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //                               SizedBox(
              //                                 width: width / 9,
              //                                 child: Text(
              //                                   "Building Name",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //                               SizedBox(
              //                                 width: width / 8,
              //                                 child: Text(
              //                                   "Floor Number",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //                               SizedBox(
              //                                 width: width / 9,
              //                                 child: Text(
              //                                   "Room Number",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //
              // // Accessories headers
              //                               ...val.accessoriesListNew
              //                                   .map((product) {
              //                                 return SizedBox(
              //                                   width: screenWidth / 9,
              //                                   child: Text(
              //                                     product.productName,
              //                                     style: GoogleFonts.poppins(
              //                                       color: Colors.black,
              //                                       fontWeight: FontWeight.w500,
              //                                       fontSize: screenWidth / 120,
              //                                     ),
              //                                     overflow: TextOverflow.ellipsis,
              //                                   ),
              //                                 );
              //                               }).toList(),
              // // Pet Bottles headers
              //                               ...val.petBottlesListNew.map((product) {
              //                                 return SizedBox(
              //                                   width: screenWidth / 9,
              //                                   child: Text(
              //                                     product.productName,
              //                                     style: GoogleFonts.poppins(
              //                                       color: Colors.black,
              //                                       fontWeight: FontWeight.w500,
              //                                       fontSize: screenWidth / 120,
              //                                     ),
              //                                     overflow: TextOverflow.ellipsis,
              //                                   ),
              //                                 );
              //                               }).toList(),
              // // Five Gallon headers
              //                               ...val.fiveGallonListNew.map((product) {
              //                                 return SizedBox(
              //                                   width: screenWidth / 9,
              //                                   child: Text(
              //                                     product.productName,
              //                                     style: GoogleFonts.poppins(
              //                                       color: Colors.black,
              //                                       fontWeight: FontWeight.w500,
              //                                       fontSize: screenWidth / 120,
              //                                     ),
              //                                     overflow: TextOverflow.ellipsis,
              //                                   ),
              //                                 );
              //                               }).toList(),
              // // Static headers
              //                               SizedBox(
              //                                 width: width / 10,
              //                                 child: Text(
              //                                   "Payment Type",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //                               SizedBox(
              //                                 width: width / 10,
              //                                 child: Text(
              //                                   "Urgent Order",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //                               SizedBox(
              //                                 width: width / 10,
              //                                 child: Text(
              //                                   "Date Of Order",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //                               SizedBox(
              //                                 width: width / 10,
              //                                 child: Text(
              //                                   "Customer Message",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //                               SizedBox(
              //                                 width: width / 10,
              //                                 child: Text(
              //                                   "Assigned To",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //                               SizedBox(
              //                                 width: width / 10,
              //                                 child: Text(
              //                                   "Date Of Delivery",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //                               SizedBox(
              //                                 width: width / 10,
              //                                 child: Text(
              //                                   "Edit",
              //                                   style: GoogleFonts.poppins(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.w500,
              //                                     fontSize: width / 120,
              //                                   ),
              //                                 ),
              //                               ),
              //                               SizedBox(
              //                                 width: width / 9,
              //                                 child: Row(
              //                                   mainAxisAlignment:
              //                                       MainAxisAlignment.start,
              //                                   children: [
              //                                     Text(
              //                                       "Delivery Status",
              //                                       style: GoogleFonts.poppins(
              //                                         color: Colors.black,
              //                                         fontWeight: FontWeight.w500,
              //                                         fontSize: width / 120,
              //                                       ),
              //                                     ),
              //                                     const SizedBox(width: 8),
              //                                     Image.asset(
              //                                       "assets/images/sort icon.png",
              //                                       scale: height / 125,
              //                                     ),
              //                                   ],
              //                                 ),
              //                               ),
              //                             ],
              //                           ),
              //                         ),
              //                         Flexible(
              //                           fit: FlexFit.tight,
              //                           child: SingleChildScrollView(
              //                             scrollDirection: Axis.vertical,
              //                             child: Consumer<PendingTasksProvider>(
              //                               builder: (context, tValue, _) {
              //                                 return Table(
              //                                   columnWidths: {
              //                                     0: FixedColumnWidth(width / 19),
              //                                     // SL.No
              //                                     1: FixedColumnWidth(width / 8),
              //                                     // Region
              //                                     2: FixedColumnWidth(width / 9),
              //                                     // Route
              //                                     3: FixedColumnWidth(width / 9),
              //                                     // Agent Name
              //                                     4: FixedColumnWidth(width / 7),
              //                                     // Customer type
              //                                     5: FixedColumnWidth(width / 10),
              //                                     // Customer Name
              //                                     6: FixedColumnWidth(width / 9),
              //                                     // Customer ID
              //                                     7: FixedColumnWidth(width / 9),
              //                                     // Mobile Number
              //                                     8: FixedColumnWidth(width / 9.5),
              //                                     // Service Day
              //                                     10: FixedColumnWidth(width / 9),
              //                                     // Building Name
              //                                     11: FixedColumnWidth(width / 8),
              //                                     // Floor Number
              //                                     12: FixedColumnWidth(width / 9),
              //                                     // Room Number
              // // Dynamic widths for Accessories products (starting at index 13)
              //                                     for (int i = 0;
              //                                         i <
              //                                             val.accessoriesListNew
              //                                                 .length;
              //                                         i++)
              //                                       13 + i: FixedColumnWidth(
              //                                           screenWidth / 9),
              // // Dynamic widths for Pet Bottles products
              //                                     for (int i = 0;
              //                                         i <
              //                                             val.petBottlesListNew
              //                                                 .length;
              //                                         i++)
              //                                       13 +
              //                                               val.accessoriesListNew
              //                                                   .length +
              //                                               i:
              //                                           FixedColumnWidth(
              //                                               screenWidth / 9),
              // // Dynamic widths for Five Gallon products
              //                                     for (int i = 0;
              //                                         i <
              //                                             val.fiveGallonListNew
              //                                                 .length;
              //                                         i++)
              //                                       13 +
              //                                               val.accessoriesListNew
              //                                                   .length +
              //                                               val.petBottlesListNew
              //                                                   .length +
              //                                               i:
              //                                           FixedColumnWidth(
              //                                               screenWidth / 9),
              // // Static widths for remaining columns
              //                                     13 +
              //                                         val.accessoriesListNew
              //                                             .length +
              //                                         val.petBottlesListNew.length +
              //                                         val.fiveGallonListNew
              //                                             .length: FixedColumnWidth(
              //                                         width / 10),
              //                                     // Payment Type
              //                                     14 +
              //                                         val.accessoriesListNew
              //                                             .length +
              //                                         val.petBottlesListNew.length +
              //                                         val.fiveGallonListNew
              //                                             .length: FixedColumnWidth(
              //                                         width / 10),
              //                                     // Urgent Order
              //                                     15 +
              //                                         val.accessoriesListNew
              //                                             .length +
              //                                         val.petBottlesListNew.length +
              //                                         val.fiveGallonListNew
              //                                             .length: FixedColumnWidth(
              //                                         width / 10),
              //                                     // Date Of Order
              //                                     16 +
              //                                         val.accessoriesListNew
              //                                             .length +
              //                                         val.petBottlesListNew.length +
              //                                         val.fiveGallonListNew
              //                                             .length: FixedColumnWidth(
              //                                         width / 10),
              //                                     // Time Of Order
              //                                     17 +
              //                                         val.accessoriesListNew
              //                                             .length +
              //                                         val.petBottlesListNew.length +
              //                                         val.fiveGallonListNew
              //                                             .length: FixedColumnWidth(
              //                                         width / 10),
              //                                     // Customer Message
              //                                     18 +
              //                                         val.accessoriesListNew
              //                                             .length +
              //                                         val.petBottlesListNew.length +
              //                                         val.fiveGallonListNew
              //                                             .length: FixedColumnWidth(
              //                                         width / 10),
              //                                     // Assigned To
              //                                     19 +
              //                                         val.accessoriesListNew
              //                                             .length +
              //                                         val.petBottlesListNew.length +
              //                                         val.fiveGallonListNew
              //                                             .length: FixedColumnWidth(
              //                                         width / 10),
              //                                     // Date Of Delivery
              //                                     20 +
              //                                         val.accessoriesListNew
              //                                             .length +
              //                                         val.petBottlesListNew.length +
              //                                         val.fiveGallonListNew
              //                                             .length: FixedColumnWidth(
              //                                         width / 10),
              //                                     // Edit
              //                                     21 +
              //                                         val.accessoriesListNew
              //                                             .length +
              //                                         val.petBottlesListNew.length +
              //                                         val.fiveGallonListNew
              //                                             .length: FixedColumnWidth(
              //                                         width / 9),
              //                                     // Delivery Status
              //                                     22 +
              //                                         val.accessoriesListNew
              //                                             .length +
              //                                         val.petBottlesListNew.length +
              //                                         val.fiveGallonListNew
              //                                             .length: FixedColumnWidth(
              //                                         width / 10),
              //                                     // Call
              //                                   },
              //                                   children: List.generate(
              //                                       tValue.pendingTaskList.length,
              //                                       (index) {
              //                                     print(val.fiveGallonListNew.length
              //                                             .toString() +
              //                                         "fiveGallonListNew");
              //                                     var activity =
              //                                         tValue.pendingTaskList[index];
              //                                     Color colorRow = index.isEven
              //                                         ? Colors.white
              //                                         : whiteF4F4;
              //                                     return TableRow(
              //                                       decoration: BoxDecoration(
              //                                           color: colorRow),
              //                                       children: [
              //                                         tableCellText(
              //                                             (activity.sl).toString(),
              //                                             width,
              //                                             height,
              //                                             customHeight:
              //                                                 height / 20),
              //                                         tableCellText(
              //                                             activity.customerRegion,
              //                                             width,
              //                                             height),
              //                                         tableCellText(
              //                                             activity.customerRoute,
              //                                             width,
              //                                             height),
              //                                         tableCellText(
              //                                             activity.agentName,
              //                                             width,
              //                                             height),
              //                                         tableCellText(
              //                                             activity.customerCategory,
              //                                             width,
              //                                             height),
              //                                         tableCellText(
              //                                             activity.customerName,
              //                                             width,
              //                                             height),
              //                                         tableCellText(
              //                                             activity.customerId,
              //                                             width,
              //                                             height),
              //                                         tableCellText(
              //                                             "+ ${activity.customerPhoneNumber}",
              //                                             width,
              //                                             height),
              //                                         tableCellText(
              //                                             activity
              //                                                 .customerDeliveryDay,
              //                                             width,
              //                                             height),
              //                                         TableCell(
              //                                           child: Container(
              //                                             alignment:
              //                                                 Alignment.centerLeft,
              //                                             height: height / 15,
              //                                             child: Text(
              //                                               "2",
              //                                               style:
              //                                                   GoogleFonts.poppins(
              //                                                 color: Colors.black,
              //                                                 fontWeight:
              //                                                     FontWeight.w500,
              //                                                 fontSize: width / 135,
              //                                               ),
              //                                             ),
              //                                           ),
              //                                         ),
              //                                         tableCellText(
              //                                             activity
              //                                                 .customerBuildingName,
              //                                             width,
              //                                             height),
              //                                         tableCellText(
              //                                             activity.customerFloorNo,
              //                                             width,
              //                                             height),
              //                                         tableCellText(
              //                                             activity.customerRoomNo,
              //                                             width,
              //                                             height),
              // // Accessories quantities
              //                                         for (var product
              //                                             in val.accessoriesListNew)
              //                                           tableCellText(
              //                                             () {
              //                                               var matchedProduct =
              //                                                   activity
              //                                                       .productModel
              //                                                       .firstWhere(
              //                                                 (p) =>
              //                                                     p.productID ==
              //                                                     product.productId,
              //                                                 orElse: () =>
              //                                                     SelectedProduct(
              //                                                         productID: '',
              //                                                         productName:
              //                                                             '',
              //                                                         productCategory:
              //                                                             '',
              //                                                         price: '',
              //                                                         quantity: 0),
              //                                               );
              //                                               return matchedProduct
              //                                                           .quantity ==
              //                                                       0
              //                                                   ? "-------"
              //                                                   : matchedProduct
              //                                                       .quantity
              //                                                       .toString();
              //                                             }(),
              //                                             screenWidth,
              //                                             screenHeight,
              //                                           ),
              // // Pet Bottles quantities
              //                                         for (var product
              //                                             in val.petBottlesListNew)
              //                                           tableCellText(
              //                                             () {
              //                                               var matchedProduct =
              //                                                   activity
              //                                                       .productModel
              //                                                       .firstWhere(
              //                                                 (p) =>
              //                                                     p.productID ==
              //                                                     product.productId,
              //                                                 orElse: () =>
              //                                                     SelectedProduct(
              //                                                         productID: '',
              //                                                         productName:
              //                                                             '',
              //                                                         productCategory:
              //                                                             '',
              //                                                         price: '',
              //                                                         quantity: 0),
              //                                               );
              //                                               return matchedProduct
              //                                                           .quantity ==
              //                                                       0
              //                                                   ? "-------"
              //                                                   : matchedProduct
              //                                                       .quantity
              //                                                       .toString();
              //                                             }(),
              //                                             screenWidth,
              //                                             screenHeight,
              //                                           ),
              // // Five Gallon quantities
              //                                         for (var product
              //                                             in val.fiveGallonListNew)
              //                                           tableCellText(
              //                                             () {
              //                                               var matchedProduct =
              //                                                   activity
              //                                                       .productModel
              //                                                       .firstWhere(
              //                                                 (p) =>
              //                                                     p.productID ==
              //                                                     product.productId,
              //                                                 orElse: () =>
              //                                                     SelectedProduct(
              //                                                         productID: '',
              //                                                         productName:
              //                                                             '',
              //                                                         productCategory:
              //                                                             '',
              //                                                         price: '',
              //                                                         quantity: 0),
              //                                               );
              //                                               return matchedProduct
              //                                                           .quantity ==
              //                                                       0
              //                                                   ? "-------"
              //                                                   : matchedProduct
              //                                                       .quantity
              //                                                       .toString();
              //                                             }(),
              //                                             screenWidth,
              //                                             screenHeight,
              //                                           ),
              //                                         TableCell(
              //                                           child: Container(
              //                                             alignment:
              //                                                 Alignment.centerLeft,
              //                                             height: height / 15,
              //                                             child: Text(
              //                                               activity.paymentType,
              //                                               style:
              //                                                   GoogleFonts.poppins(
              //                                                 color: Colors.black,
              //                                                 fontWeight:
              //                                                     FontWeight.w500,
              //                                                 fontSize: width / 135,
              //                                               ),
              //                                             ),
              //                                           ),
              //                                         ),
              //                                         TableCell(
              //                                           child: Container(
              //                                             alignment:
              //                                                 Alignment.centerLeft,
              //                                             height: height / 15,
              //                                             child: Text(
              //                                               activity.urgentOrder ==
              //                                                       true
              //                                                   ? "Urgent Order"
              //                                                   : "---",
              //                                               style:
              //                                                   GoogleFonts.poppins(
              //                                                 color: Colors.black,
              //                                                 fontWeight:
              //                                                     FontWeight.w500,
              //                                                 fontSize: width / 135,
              //                                               ),
              //                                             ),
              //                                           ),
              //                                         ),
              //                                         TableCell(
              //                                           child: Container(
              //                                             alignment:
              //                                                 Alignment.centerLeft,
              //                                             height: height / 15,
              //                                             child: Text(
              //                                               activity.date,
              //                                               style:
              //                                                   GoogleFonts.poppins(
              //                                                 color: Colors.black,
              //                                                 fontWeight:
              //                                                     FontWeight.w500,
              //                                                 fontSize: width / 135,
              //                                               ),
              //                                             ),
              //                                           ),
              //                                         ),
              //                                         TableCell(
              //                                           child: Container(
              //                                             alignment:
              //                                                 Alignment.centerLeft,
              //                                             height: height / 15,
              //                                             child: Text(
              //                                               activity.customerMessage
              //                                                       .isEmpty
              //                                                   ? "------"
              //                                                   : activity
              //                                                       .customerMessage,
              //                                               style:
              //                                                   GoogleFonts.poppins(
              //                                                 color: Colors.black,
              //                                                 fontWeight:
              //                                                     FontWeight.w500,
              //                                                 fontSize: width / 135,
              //                                               ),
              //                                             ),
              //                                           ),
              //                                         ),
              //                                         TableCell(
              //                                           child: Container(
              //                                             alignment:
              //                                                 Alignment.centerLeft,
              //                                             height: height / 15,
              //                                             child: Text(
              //                                               activity.assignedTo,
              //                                               style:
              //                                                   GoogleFonts.poppins(
              //                                                 color: Colors.black,
              //                                                 fontWeight:
              //                                                     FontWeight.w500,
              //                                                 fontSize: width / 135,
              //                                               ),
              //                                             ),
              //                                           ),
              //                                         ),
              //                                         TableCell(
              //                                           child: Container(
              //                                             alignment:
              //                                                 Alignment.centerLeft,
              //                                             height: height / 15,
              //                                             child: Text(
              //                                         activity.date,
              //                                               // DateFormat('dd-MM-yyyy').format(
              //                                               //   DateTime.parse(activity.date),
              //                                               // ),
              //                                               style:
              //                                                   GoogleFonts.poppins(
              //                                                 color: Colors.black,
              //                                                 fontWeight:
              //                                                     FontWeight.w500,
              //                                                 fontSize: width / 135,
              //                                               ),
              //                                             ),
              //                                           ),
              //                                         ),
              //                                         TableCell(
              //                                           child: activity.phoneOrderDeliveryStatus == "DELIVERED"
              //                                               ? Container(
              //                                             alignment: Alignment.centerLeft,
              //                                             height: height / 15,
              //                                             child: Text(
              //                                               "Delivered",
              //                                               style: GoogleFonts.poppins(
              //                                                 color: Colors.grey,
              //                                                 fontWeight: FontWeight.w500,
              //                                                 fontSize: width / 135,
              //                                               ),
              //                                             ),
              //                                           )
              //                                               : Consumer2<CustomerCareWebMainProvider, ActivityLogsProvider>(
              //                                             builder: (context, value2, value3, child) {
              //                                               return InkWell(
              //                                                 onTap: () async {
              //                                                   value2.updatePhoneOrder(activity);
              //                                                   value3.selectedCustomerRegion = activity.customerRegion;
              //                                                   value3.selectedCustomerID = activity.customerId;
              //                                                   var customers = await value2.fetchCustomerDetails(activity.customerMainPhoneNumber);
              //                                                   callNext(
              //                                                     PhoneOrderPage_CustomerCareWeb(
              //                                                       region: activity.customerRegion,
              //                                                       cusID: activity.customerId,
              //                                                       docID: activity.id,
              //                                                       isEdit: true,
              //                                                     ),
              //                                                     context,
              //                                                   );
              //                                                 },
              //                                                 child: Container(
              //                                                   alignment: Alignment.centerLeft,
              //                                                   height: height / 15,
              //                                                   child: Container(
              //                                                     width: width / 18,
              //                                                     height: height / 26,
              //                                                     decoration: BoxDecoration(
              //                                                       color: Colors.blueAccent,
              //                                                       borderRadius: BorderRadius.circular(8),
              //                                                     ),
              //                                                     child: Center(
              //                                                       child: Text_Widget(
              //                                                         text: "Edit",
              //                                                         fontSize: width / 135,
              //                                                         color: Colors.white,
              //                                                       ),
              //                                                     ),
              //                                                   ),
              //                                                 ),
              //                                               );
              //                                             },
              //                                           ),
              //                                         ),
              //                                         TableCell(
              //                                           child: Container(
              //                                             alignment:
              //                                                 Alignment.centerLeft,
              //                                             height: height / 15,
              //                                             child: Container(
              //                                               width: width / 18,
              //                                               height: height / 26,
              //                                               decoration:
              //                                                   BoxDecoration(
              //                                                 color: activity
              //                                                             .phoneOrderDeliveryStatus ==
              //                                                         "PENDING"
              //                                                     ? webBC8
              //                                                     : activity.phoneOrderDeliveryStatus ==
              //                                                             "CANCELLED"
              //                                                         ? webBC8
              //                                                         : webFC7,
              // // webBC8 : webFC7,
              //                                                 borderRadius:
              //                                                     BorderRadius
              //                                                         .circular(12),
              //                                               ),
              //                                               child: Center(
              //                                                 child: Text_Widget(
              //                                                   text: activity
              //                                                               .phoneOrderDeliveryStatus ==
              //                                                           "PENDING"
              //                                                       ? "Pending"
              //                                                       : activity.phoneOrderDeliveryStatus ==
              //                                                               "CANCELLED"
              //                                                           ? "Cancelled"
              //                                                           : "Delivered",
              //                                                   fontSize:
              //                                                       width / 135,
              //                                                   color: Colors.black,
              //                                                   fontweight:
              //                                                       FontWeight.w500,
              //                                                 ),
              //                                               ),
              //                                             ),
              //                                           ),
              //                                         ),
              //                                       ],
              //                                     );
              //                                   }),
              //                                 );
              //                               },
              //                             ),
              //                           ),
              //                         )
              //                       ],
              //                     ),
              //                   );
              //                 },
              //               ),
              //             ),

                          Container(
                            height: height/1.65,
                            // color: Colors.green,
                            child: Consumer3<PendingTasksProvider, CustomerCareWebMainProvider, ActivityLogsProvider>(
                              builder: (context, val, val2, val3, child) {
                                return SingleChildScrollView(
                                  scrollDirection: Axis.vertical,
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Expanded(
                                      //   child: SingleChildScrollView(
                                      //     scrollDirection: Axis.horizontal,
                                      //     child: Column(
                                      //       crossAxisAlignment: CrossAxisAlignment.start,
                                      //       children: [
                                      //         // Header Row
                                      //         Container(
                                      //           decoration: BoxDecoration(
                                      //             color: tableblue,
                                      //             borderRadius: BorderRadius.circular(8),
                                      //           ),
                                      //           height: 54,
                                      //           child: Row(
                                      //             children: [
                                      //               // All headers except Delivery Status
                                      //               SizedBox(
                                      //                 width: width / 19,
                                      //                 child: Text(
                                      //                   "SL.No",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 8,
                                      //                 child: Text(
                                      //                   "Region",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 9,
                                      //                 child: Text(
                                      //                   "Route",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 9,
                                      //                 child: Text(
                                      //                   "Agent Name",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 7,
                                      //                 child: Text(
                                      //                   "Customer type",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 10,
                                      //                 child: Text(
                                      //                   "Customer Name",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 9,
                                      //                 child: Text(
                                      //                   "Customer ID",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 9,
                                      //                 child: Text(
                                      //                   "Mobile Number",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 9.5,
                                      //                 child: Text(
                                      //                   "Service Day",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 9.5,
                                      //                 child: Text(
                                      //                   "DSR Bottles",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 9,
                                      //                 child: Text(
                                      //                   "Building Name",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 8,
                                      //                 child: Text(
                                      //                   "Floor Number",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 9,
                                      //                 child: Text(
                                      //                   "Room Number",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 6,
                                      //                 child: Text(
                                      //                   "Products",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 6,
                                      //                 child: Text(
                                      //                   "Quantity",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 10,
                                      //                 child: Text(
                                      //                   "Payment Type",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 10,
                                      //                 child: Text(
                                      //                   "Urgent Order",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 10,
                                      //                 child: Text(
                                      //                   "Date Of Order",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 10,
                                      //                 child: Text(
                                      //                   "Time Of Order",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 10,
                                      //                 child: Text(
                                      //                   "Customer Message",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 10,
                                      //                 child: Text(
                                      //                   "Assigned To",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 10,
                                      //                 child: Text(
                                      //                   "Date Of Delivery",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: width / 10,
                                      //                 child: Text(
                                      //                   "Edit",
                                      //                   style: GoogleFonts.poppins(
                                      //                     color: Colors.black,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontSize: width / 120,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //             ],
                                      //           ),
                                      //         ),
                                      //         // Data Rows
                                      //         Consumer<PendingTasksProvider>(
                                      //           builder: (context, tValue, _) {
                                      //             if (tValue.isLoadingFetchpendingTask) {
                                      //               return Container(
                                      //                 height: height / 2,
                                      //                 width: width,
                                      //                 alignment: Alignment.center,
                                      //                 child: const Column(
                                      //                   mainAxisAlignment: MainAxisAlignment.center,
                                      //                   children: [
                                      //                     Center(
                                      //                       child: CircularProgressIndicator(color: Colors.blue),
                                      //                     ),
                                      //                   ],
                                      //                 ),
                                      //               );
                                      //             }
                                      //             else if (tValue.pendingTaskList.isEmpty) {
                                      //               return Container(
                                      //                 height: height / 2,
                                      //                 width: width,
                                      //                 alignment: Alignment.center,
                                      //                 child: Column(
                                      //                   mainAxisAlignment: MainAxisAlignment.center,
                                      //                   children: [
                                      //                     Text(
                                      //                       "No records found",
                                      //                       style: GoogleFonts.poppins(
                                      //                         color: Colors.black54,
                                      //                         fontWeight: FontWeight.w500,
                                      //                         fontSize: width / 80,
                                      //                       ),
                                      //                     ),
                                      //                   ],
                                      //                 ),
                                      //               );
                                      //             }
                                      //             else {
                                      //               // return Column(
                                      //               //   children: List.generate(tValue.pendingTaskList.length, (index) {
                                      //               //     var activity = tValue.pendingTaskList[index];
                                      //               //     Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                      //               //
                                      //               //     // Collect all products with non-zero quantities
                                      //               //     List<Map<String, dynamic>> productsList = [];
                                      //               //
                                      //               //     // Accessories
                                      //               //     for (var product in val2.accessoriesListNew) {
                                      //               //       var matchedProduct = activity.productModel.firstWhere(
                                      //               //             (p) => p.productID == product.productId,
                                      //               //         orElse: () => SelectedProduct(
                                      //               //             productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                      //               //       );
                                      //               //       if (matchedProduct.quantity > 0) {
                                      //               //         productsList.add({
                                      //               //           'name': product.productName,
                                      //               //           'quantity': matchedProduct.quantity.toString(),
                                      //               //         });
                                      //               //       }
                                      //               //     }
                                      //               //
                                      //               //     // Pet Bottles
                                      //               //     for (var product in val2.petBottlesListNew) {
                                      //               //       var matchedProduct = activity.productModel.firstWhere(
                                      //               //             (p) => p.productID == product.productId,
                                      //               //         orElse: () => SelectedProduct(
                                      //               //             productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                      //               //       );
                                      //               //       if (matchedProduct.quantity > 0) {
                                      //               //         productsList.add({
                                      //               //           'name': product.productName,
                                      //               //           'quantity': matchedProduct.quantity.toString(),
                                      //               //         });
                                      //               //       }
                                      //               //     }
                                      //               //
                                      //               //     // Five Gallon
                                      //               //     for (var product in val2.fiveGallonListNew) {
                                      //               //       var matchedProduct = activity.productModel.firstWhere(
                                      //               //             (p) => p.productID == product.productId,
                                      //               //         orElse: () => SelectedProduct(
                                      //               //             productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                      //               //       );
                                      //               //       if (matchedProduct.quantity > 0) {
                                      //               //         productsList.add({
                                      //               //           'name': product.productName,
                                      //               //           'quantity': matchedProduct.quantity.toString(),
                                      //               //         });
                                      //               //       }
                                      //               //     }
                                      //               //
                                      //               //     return Container(
                                      //               //       decoration: BoxDecoration(color: colorRow),
                                      //               //       child: Row(
                                      //               //         children: [
                                      //               //           // Scrollable Data Section
                                      //               //           Expanded(
                                      //               //             child: SingleChildScrollView(
                                      //               //               scrollDirection: Axis.horizontal,
                                      //               //               child: Row(
                                      //               //                 children: [
                                      //               //                   // All data cells except Status
                                      //               //                   Container(
                                      //               //                     width: width / 19,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       (activity.sl).toString(),
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 8,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       activity.customerRegion,
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 9,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       activity.customerRoute,
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 9,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       activity.agentName,
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 7,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       activity.customerCategory,
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 10,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       activity.customerName,
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 9,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       activity.customerId,
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 9,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       activity.customerPhoneNumber.isNotEmpty
                                      //               //                           ? "${activity.customerPhoneNumber[0]}"
                                      //               //                           : "N/A",
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 9.5,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       activity.deliveryDay,
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 9.5,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       activity.dsrBottles,
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 9,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       activity.customerBuildingName,
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 8,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       activity.customerFloorNo,
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 9,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       activity.customerRoomNo,
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   // Products Column
                                      //               //                   Container(
                                      //               //                     width: width / 6,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     height: productsList.isNotEmpty ? null : height / 15,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: productsList.isNotEmpty
                                      //               //                         ? Column(
                                      //               //                       crossAxisAlignment: CrossAxisAlignment.start,
                                      //               //                       children: productsList.map((product) {
                                      //               //                         return Padding(
                                      //               //                           padding: EdgeInsets.symmetric(vertical: 2),
                                      //               //                           child: Text(
                                      //               //                             product['name'],
                                      //               //                             style: GoogleFonts.poppins(
                                      //               //                               color: Colors.black,
                                      //               //                               fontWeight: FontWeight.w400,
                                      //               //                               fontSize: width / 140,
                                      //               //                             ),
                                      //               //                             overflow: TextOverflow.ellipsis,
                                      //               //                           ),
                                      //               //                         );
                                      //               //                       }).toList(),
                                      //               //                     )
                                      //               //                         : Text(
                                      //               //                       "No Products",
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.grey,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   // Quantity Column
                                      //               //                   Container(
                                      //               //                     width: width / 6,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     height: productsList.isNotEmpty ? null : height / 15,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: productsList.isNotEmpty
                                      //               //                         ? Column(
                                      //               //                       crossAxisAlignment: CrossAxisAlignment.start,
                                      //               //                       children: productsList.map((product) {
                                      //               //                         return Padding(
                                      //               //                           padding: EdgeInsets.symmetric(vertical: 2),
                                      //               //                           child: Text(
                                      //               //                             product['quantity'],
                                      //               //                             style: GoogleFonts.poppins(
                                      //               //                               color: Colors.black,
                                      //               //                               fontWeight: FontWeight.w400,
                                      //               //                               fontSize: width / 140,
                                      //               //                             ),
                                      //               //                             textAlign: TextAlign.center,
                                      //               //                           ),
                                      //               //                         );
                                      //               //                       }).toList(),
                                      //               //                     )
                                      //               //                         : Text(
                                      //               //                       "—",
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.grey,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 10,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       activity.paymentType,
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 10,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       activity.urgentOrder ? "Yes" : "No",
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 10,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       activity.date,
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 10,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       activity.time,
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 10,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       activity.customerMessage,
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 10,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                       activity.assignedTo,
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   Container(
                                      //               //                     width: width / 10,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //               //                     child: Text(
                                      //               //                           () {
                                      //               //                         if (activity.phoneOrderDeliveryDate == null ||
                                      //               //                             activity.phoneOrderDeliveryDate.isEmpty) {
                                      //               //                           return "N/A";
                                      //               //                         }
                                      //               //                         try {
                                      //               //                           final parsedDate = DateTime.parse(activity.phoneOrderDeliveryDate);
                                      //               //                           return DateFormat('dd-MM-yyyy').format(parsedDate);
                                      //               //                         } catch (e) {
                                      //               //                           print(
                                      //               //                               'Error parsing date: ${activity.phoneOrderDeliveryDate}, Error: $e');
                                      //               //                           return "Invalid Date";
                                      //               //                         }
                                      //               //                       }(),
                                      //               //                       style: GoogleFonts.poppins(
                                      //               //                         color: Colors.black,
                                      //               //                         fontWeight: FontWeight.w400,
                                      //               //                         fontSize: width / 140,
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                   // Edit Button
                                      //               //                   Container(
                                      //               //                     width: width / 10,
                                      //               //                     height: height / 15,
                                      //               //                     alignment: Alignment.centerLeft,
                                      //               //                     child: InkWell(
                                      //               //                       onTap: () async {
                                      //               //                         val2.updatePhoneOrder(activity);
                                      //               //                         val3.selectedCustomerRegion = activity.customerRegion;
                                      //               //                         val3.selectedCustomerID = activity.customerId;
                                      //               //                         val3.selectedCustomerRouteId = activity.customerRoute;
                                      //               //
                                      //               //                         callNext(
                                      //               //                           PhoneOrderPage_CustomerCareWeb(
                                      //               //                             region: activity.customerRegion,
                                      //               //                             cusID: activity.customerId,
                                      //               //                             docID: activity.id,
                                      //               //                             isEdit: true,
                                      //               //                             routeId: activity.customerRoute,
                                      //               //                           ),
                                      //               //                           context,
                                      //               //                         );
                                      //               //                       },
                                      //               //                       child: Container(
                                      //               //                         width: width / 18,
                                      //               //                         height: height / 26,
                                      //               //                         decoration: BoxDecoration(
                                      //               //                           color: Colors.blueAccent,
                                      //               //                           borderRadius: BorderRadius.circular(8),
                                      //               //                         ),
                                      //               //                         child: Center(
                                      //               //                           child: Text_Widget(
                                      //               //                             text: "Edit",
                                      //               //                             fontSize: width / 135,
                                      //               //                             color: Colors.white,
                                      //               //                           ),
                                      //               //                         ),
                                      //               //                       ),
                                      //               //                     ),
                                      //               //                   ),
                                      //               //                 ],
                                      //               //               ),
                                      //               //             ),
                                      //               //           ),
                                      //               //           // Fixed Status Column
                                      //               //           Container(
                                      //               //             width: width / 9,
                                      //               //             height: height / 15,
                                      //               //             alignment: Alignment.centerLeft,
                                      //               //             padding: EdgeInsets.symmetric(horizontal: 8),
                                      //               //             child: Container(
                                      //               //               width: width / 18,
                                      //               //               height: height / 26,
                                      //               //               decoration: BoxDecoration(
                                      //               //                 color: activity.customerStatus.trim().toLowerCase() == "delivered"
                                      //               //                     ? webFC7
                                      //               //                     : webBC8,
                                      //               //                 borderRadius: BorderRadius.circular(12),
                                      //               //               ),
                                      //               //               child: Center(
                                      //               //                 child: Text_Widget(
                                      //               //                   text: activity.customerStatus,
                                      //               //                   fontSize: width / 135,
                                      //               //                   color: Colors.black,
                                      //               //                   fontweight: FontWeight.w500,
                                      //               //                 ),
                                      //               //               ),
                                      //               //             ),
                                      //               //           ),
                                      //               //         ],
                                      //               //       ),
                                      //               //     );
                                      //               //   }),
                                      //               // );
                                      //
                                      //               // Main table structure with fixed status column
                                      //               // Entire table container with fixed status column on right
                                      //               return SizedBox(
                                      //                 // height: height/2,
                                      //                 child: Column(
                                      //                   children: List.generate(tValue.pendingTaskList.length, (index) {
                                      //                     var activity = tValue.pendingTaskList[index];
                                      //                     Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                      //
                                      //                     // Collect all products with non-zero quantities
                                      //                     List<Map<String, dynamic>> productsList = [];
                                      //
                                      //                     // Accessories
                                      //                     for (var product in val2.accessoriesListNew) {
                                      //                       var matchedProduct = activity.productModel.firstWhere(
                                      //                             (p) => p.productID == product.productId,
                                      //                         orElse: () => SelectedProduct(
                                      //                             productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                      //                       );
                                      //                       if (matchedProduct.quantity > 0) {
                                      //                         productsList.add({
                                      //                           'name': product.productName,
                                      //                           'quantity': matchedProduct.quantity.toString(),
                                      //                         });
                                      //                       }
                                      //                     }
                                      //
                                      //                     // Pet Bottles
                                      //                     for (var product in val2.petBottlesListNew) {
                                      //                       var matchedProduct = activity.productModel.firstWhere(
                                      //                             (p) => p.productID == product.productId,
                                      //                         orElse: () => SelectedProduct(
                                      //                             productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                      //                       );
                                      //                       if (matchedProduct.quantity > 0) {
                                      //                         productsList.add({
                                      //                           'name': product.productName,
                                      //                           'quantity': matchedProduct.quantity.toString(),
                                      //                         });
                                      //                       }
                                      //                     }
                                      //
                                      //                     // Five Gallon
                                      //                     for (var product in val2.fiveGallonListNew) {
                                      //                       var matchedProduct = activity.productModel.firstWhere(
                                      //                             (p) => p.productID == product.productId,
                                      //                         orElse: () => SelectedProduct(
                                      //                             productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                      //                       );
                                      //                       if (matchedProduct.quantity > 0) {
                                      //                         productsList.add({
                                      //                           'name': product.productName,
                                      //                           'quantity': matchedProduct.quantity.toString(),
                                      //                         });
                                      //                       }
                                      //                     }
                                      //
                                      //                     return Container(
                                      //                       decoration: BoxDecoration(color: colorRow),
                                      //                       child: Row(
                                      //                         children: [
                                      //                           // All data cells except Status
                                      //                           Container(
                                      //                             width: width / 19,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               (activity.sl).toString(),
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 8,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               activity.customerRegion,
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 9,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               activity.customerRoute,
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 9,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               activity.agentName,
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 7,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               activity.customerCategory,
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 10,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               activity.customerName,
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 9,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               activity.customerId,
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 9,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               activity.customerPhoneNumber.isNotEmpty
                                      //                                   ? "${activity.customerPhoneNumber[0]}"
                                      //                                   : "N/A",
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 9.5,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               activity.deliveryDay,
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 9.5,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               activity.dsrBottles,
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 9,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               activity.customerBuildingName,
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 8,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               activity.customerFloorNo,
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 9,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               activity.customerRoomNo,
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           // Products Column
                                      //                           Container(
                                      //                             width: width / 6,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             height: productsList.isNotEmpty ? null : height / 15,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: productsList.isNotEmpty
                                      //                                 ? Column(
                                      //                               crossAxisAlignment: CrossAxisAlignment.start,
                                      //                               children: productsList.map((product) {
                                      //                                 return Padding(
                                      //                                   padding: EdgeInsets.symmetric(vertical: 2),
                                      //                                   child: Text(
                                      //                                     product['name'],
                                      //                                     style: GoogleFonts.poppins(
                                      //                                       color: Colors.black,
                                      //                                       fontWeight: FontWeight.w400,
                                      //                                       fontSize: width / 140,
                                      //                                     ),
                                      //                                     overflow: TextOverflow.ellipsis,
                                      //                                   ),
                                      //                                 );
                                      //                               }).toList(),
                                      //                             )
                                      //                                 : Text(
                                      //                               "No Products",
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.grey,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           // Quantity Column
                                      //                           Container(
                                      //                             width: width / 6,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             height: productsList.isNotEmpty ? null : height / 15,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: productsList.isNotEmpty
                                      //                                 ? Column(
                                      //                               crossAxisAlignment: CrossAxisAlignment.start,
                                      //                               children: productsList.map((product) {
                                      //                                 return Padding(
                                      //                                   padding: EdgeInsets.symmetric(vertical: 2),
                                      //                                   child: Text(
                                      //                                     product['quantity'],
                                      //                                     style: GoogleFonts.poppins(
                                      //                                       color: Colors.black,
                                      //                                       fontWeight: FontWeight.w400,
                                      //                                       fontSize: width / 140,
                                      //                                     ),
                                      //                                     textAlign: TextAlign.center,
                                      //                                   ),
                                      //                                 );
                                      //                               }).toList(),
                                      //                             )
                                      //                                 : Text(
                                      //                               "—",
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.grey,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 10,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               activity.paymentType,
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 10,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               activity.urgentOrder ? "Yes" : "No",
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 10,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               activity.date,
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 10,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               activity.time,
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 10,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               activity.customerMessage,
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 10,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                               activity.assignedTo,
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           Container(
                                      //                             width: width / 10,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      //                             child: Text(
                                      //                                   () {
                                      //                                 if (activity.phoneOrderDeliveryDate == null ||
                                      //                                     activity.phoneOrderDeliveryDate.isEmpty) {
                                      //                                   return "N/A";
                                      //                                 }
                                      //                                 try {
                                      //                                   final parsedDate = DateTime.parse(activity.phoneOrderDeliveryDate);
                                      //                                   return DateFormat('dd-MM-yyyy').format(parsedDate);
                                      //                                 } catch (e) {
                                      //                                   print('Error parsing date: ${activity.phoneOrderDeliveryDate}, Error: $e');
                                      //                                   return "Invalid Date";
                                      //                                 }
                                      //                               }(),
                                      //                               style: GoogleFonts.poppins(
                                      //                                 color: Colors.black,
                                      //                                 fontWeight: FontWeight.w400,
                                      //                                 fontSize: width / 140,
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                           // Edit Button
                                      //                           Container(
                                      //                             width: width / 10,
                                      //                             height: height / 15,
                                      //                             alignment: Alignment.centerLeft,
                                      //                             child: InkWell(
                                      //                               onTap: () async {
                                      //                                 val2.updatePhoneOrder(activity);
                                      //                                 val3.selectedCustomerRegion = activity.customerRegion;
                                      //                                 val3.selectedCustomerID = activity.customerId;
                                      //                                 val3.selectedCustomerRouteId = activity.customerRoute;
                                      //
                                      //                                 callNext(
                                      //                                   PhoneOrderPage_CustomerCareWeb(
                                      //                                     region: activity.customerRegion,
                                      //                                     cusID: activity.customerId,
                                      //                                     docID: activity.id,
                                      //                                     isEdit: true,
                                      //                                     routeId: activity.customerRoute,
                                      //                                   ),
                                      //                                   context,
                                      //                                 );
                                      //                               },
                                      //                               child: Container(
                                      //                                 width: width / 18,
                                      //                                 height: height / 26,
                                      //                                 decoration: BoxDecoration(
                                      //                                   color: Colors.blueAccent,
                                      //                                   borderRadius: BorderRadius.circular(8),
                                      //                                 ),
                                      //                                 child: Center(
                                      //                                   child: Text_Widget(
                                      //                                     text: "Edit",
                                      //                                     fontSize: width / 135,
                                      //                                     color: Colors.white,
                                      //                                   ),
                                      //                                 ),
                                      //                               ),
                                      //                             ),
                                      //                           ),
                                      //                         ],
                                      //                       ),
                                      //                     );
                                      //                   }),
                                      //                 ),
                                      //               );
                                      //               /// Fixed Status Column on the right
                                      //               // Column(
                                      //               //   children: List.generate(tValue.pendingTaskList.length, (index) {
                                      //               //     var activity = tValue.pendingTaskList[index];
                                      //               //     Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                      //               //
                                      //               //     return Container(
                                      //               //       decoration: BoxDecoration(color: colorRow),
                                      //               //       width: width / 9,
                                      //               //       height: height / 15,
                                      //               //       alignment: Alignment.centerLeft,
                                      //               //       padding: EdgeInsets.symmetric(horizontal: 8),
                                      //               //       child: Container(
                                      //               //         width: width / 18,
                                      //               //         height: height / 26,
                                      //               //         decoration: BoxDecoration(
                                      //               //           color: activity.customerStatus.trim().toLowerCase() == "delivered"
                                      //               //               ? webFC7
                                      //               //               : webBC8,
                                      //               //           borderRadius: BorderRadius.circular(12),
                                      //               //         ),
                                      //               //         child: Center(
                                      //               //           child: Text_Widget(
                                      //               //             text: activity.customerStatus,
                                      //               //             fontSize: width / 135,
                                      //               //             color: Colors.black,
                                      //               //             fontweight: FontWeight.w500,
                                      //               //           ),
                                      //               //         ),
                                      //               //       ),
                                      //               //     );
                                      //               //   }),
                                      //               // ),
                                      //             }
                                      //           },
                                      //         ),
                                      //       ],
                                      //     ),
                                      //   ),
                                      // ),

                                      Expanded(
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              // Header Row
                                              Container(
                                                decoration: BoxDecoration(
                                                  color: tableblue,
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                height: 54,
                                                child: Row(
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
                                                    // Delivery Status Header
                                                    SizedBox(
                                                      width: width / 9,
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        children: [
                                                          Text(
                                                            "Delivery Status",
                                                            style: GoogleFonts.poppins(
                                                              color: Colors.black,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: width / 120,
                                                            ),
                                                          ),
                                                          SizedBox(width: 8),
                                                          Image.asset(
                                                            "assets/images/sort icon.png",
                                                            scale: height / 125,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              // Data Rows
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
                                                            child: CircularProgressIndicator(color: Colors.blue),
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  } else if (tValue.pendingTaskList.isEmpty) {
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
                                                    return SizedBox(
                                                      child: Column(
                                                        children: List.generate(tValue.pendingTaskList.length, (index) {
                                                          var activity = tValue.pendingTaskList[index];
                                                          Color colorRow = index.isEven ? Colors.white : whiteF4F4;

                                                          // Collect all products with non-zero quantities
                                                          List<Map<String, dynamic>> productsList = [];

                                                          // Accessories
                                                          for (var product in val2.accessoriesListNew) {
                                                            var matchedProduct = activity.productModel.firstWhere(
                                                                  (p) => p.productID == product.productId,
                                                              orElse: () => SelectedProduct(
                                                                  productID: '',
                                                                  productName: '',
                                                                  productCategory: '',
                                                                  price: '',
                                                                  quantity: 0),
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
                                                              orElse: () => SelectedProduct(
                                                                  productID: '',
                                                                  productName: '',
                                                                  productCategory: '',
                                                                  price: '',
                                                                  quantity: 0),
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
                                                              orElse: () => SelectedProduct(
                                                                  productID: '',
                                                                  productName: '',
                                                                  productCategory: '',
                                                                  price: '',
                                                                  quantity: 0),
                                                            );
                                                            if (matchedProduct.quantity > 0) {
                                                              productsList.add({
                                                                'name': product.productName,
                                                                'quantity': matchedProduct.quantity.toString(),
                                                              });
                                                            }
                                                          }

                                                          return Container(
                                                            decoration: BoxDecoration(color: colorRow),
                                                            child: Row(
                                                              children: [
                                                                Container(
                                                                  width: width / 19,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    (activity.sl).toString(),
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 8,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerRegion,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerRoute,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.agentName,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 7,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerCategory,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerName,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerId,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerPhoneNumber.isNotEmpty
                                                                        ? "${activity.customerPhoneNumber[0]}"
                                                                        : "N/A",
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 9.5,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.deliveryDay,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 9.5,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.dsrBottles,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerBuildingName,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 8,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerFloorNo,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerRoomNo,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Products Column
                                                                Container(
                                                                  width: width / 6,
                                                                  alignment: Alignment.centerLeft,
                                                                  height: productsList.isNotEmpty ? null : height / 15,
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
                                                                // Quantity Column
                                                                Container(
                                                                  width: width / 6,
                                                                  alignment: Alignment.centerLeft,
                                                                  height: productsList.isNotEmpty ? null : height / 15,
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
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.paymentType,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.urgentOrder ? "Yes" : "No",
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.date,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.time,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.customerMessage,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                    activity.assignedTo,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                                  child: Text(
                                                                        () {
                                                                      if (activity.phoneOrderDeliveryDate == null ||
                                                                          activity.phoneOrderDeliveryDate.isEmpty) {
                                                                        return "N/A";
                                                                      }
                                                                      try {
                                                                        final parsedDate =
                                                                        DateTime.parse(activity.phoneOrderDeliveryDate);
                                                                        return DateFormat('dd-MM-yyyy').format(parsedDate);
                                                                      } catch (e) {
                                                                        print(
                                                                            'Error parsing date: ${activity.phoneOrderDeliveryDate}, Error: $e');
                                                                        return "Invalid Date";
                                                                      }
                                                                    }(),
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 140,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Edit Button
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: InkWell(
                                                                    onTap: () async {
                                                                      val2.updatePhoneOrder(activity);
                                                                      val3.selectedCustomerRegion = activity.customerRegion;
                                                                      val3.selectedCustomerID = activity.customerId;
                                                                      val3.selectedCustomerRouteId = activity.customerRoute;

                                                                      callNext(
                                                                        PhoneOrderPage_CustomerCareWeb(
                                                                          region: activity.customerRegion,
                                                                          cusID: activity.customerId,
                                                                          docID: activity.id,
                                                                          isEdit: true,
                                                                          routeId: activity.customerRoute,
                                                                        ),
                                                                        context,
                                                                      );
                                                                    },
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
                                                                // Delivery Status Column
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                                                  child: Container(
                                                                    width: width / 18,
                                                                    height: height / 26,
                                                                    decoration: BoxDecoration(
                                                                      color: activity.phoneOrderDeliveryStatus
                                                                          .trim()
                                                                          .toLowerCase() ==
                                                                          "completed"
                                                                          ? webFC7
                                                                          : activity.phoneOrderDeliveryStatus
                                                                          .trim()
                                                                          .toLowerCase() ==
                                                                          "pending"
                                                                          ? tableblue
                                                                          : webBC8,
                                                                      borderRadius: BorderRadius.circular(12),
                                                                    ),
                                                                    child: Center(
                                                                      child: Text_Widget(
                                                                        text: activity.phoneOrderDeliveryStatus,
                                                                        fontSize: width / 135,
                                                                        color: Colors.black,
                                                                        fontweight: FontWeight.w500,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        }),
                                                      ),
                                                    );
                                                  }
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      // Container(
                                      //   width: width / 9,
                                      //   // height: height/1.9,
                                      //   decoration: BoxDecoration(
                                      //     // color: tableblue,
                                      //     border: Border(
                                      //       left: BorderSide(color: Colors.grey.shade300, width: 1),
                                      //     ),
                                      //   ),
                                      //   child: Column(
                                      //     children: [
                                      //       // Status Header
                                      //       Container(
                                      //         width: width / 9,
                                      //         height: 54,
                                      //         color: tableblue,
                                      //         padding: EdgeInsets.symmetric(horizontal: 8),
                                      //         child: Row(
                                      //           mainAxisAlignment: MainAxisAlignment.start,
                                      //           children: [
                                      //             Text(
                                      //               "Delivery Status",
                                      //               style: GoogleFonts.poppins(
                                      //                 color: Colors.black,
                                      //                 fontWeight: FontWeight.w500,
                                      //                 fontSize: width / 120,
                                      //               ),
                                      //             ),
                                      //             SizedBox(width: 8),
                                      //             Image.asset(
                                      //               "assets/images/sort icon.png",
                                      //               scale: height / 125,
                                      //             ),
                                      //           ],
                                      //         ),
                                      //       ),
                                      //       // Status Data
                                      //       Consumer<PendingTasksProvider>(
                                      //           builder: (context, tValue, _) {
                                      //             if (tValue.isLoadingFetchpendingTask) {
                                      //               return Container(
                                      //                 height: height / 2,
                                      //                 alignment: Alignment.center,
                                      //                 child: const SizedBox.shrink(),
                                      //               );
                                      //             }
                                      //             else if (tValue.pendingTaskList.isEmpty) {
                                      //               return Container(
                                      //                 height: height / 2,
                                      //                 alignment: Alignment.center,
                                      //                 child: const SizedBox.shrink(),
                                      //               );
                                      //             }
                                      //             else {
                                      //               return SizedBox(
                                      //                 // height: height/2,
                                      //                 child: Column(
                                      //                   children: List.generate(tValue.pendingTaskList.length, (index) {
                                      //                     var activity = tValue.pendingTaskList[index];
                                      //                     Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                      //                     // Collect all products with non-zero quantities
                                      //                     List<Map<String, dynamic>> productsList = [];
                                      //
                                      //                     // Accessories
                                      //                     for (var product in val2.accessoriesListNew) {
                                      //                       var matchedProduct = activity.productModel.firstWhere(
                                      //                             (p) => p.productID == product.productId,
                                      //                         orElse: () => SelectedProduct(
                                      //                             productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                      //                       );
                                      //                       if (matchedProduct.quantity > 0) {
                                      //                         productsList.add({
                                      //                           'name': product.productName,
                                      //                           'quantity': matchedProduct.quantity.toString(),
                                      //                         });
                                      //                       }
                                      //                     }
                                      //
                                      //                     // Pet Bottles
                                      //                     for (var product in val2.petBottlesListNew) {
                                      //                       var matchedProduct = activity.productModel.firstWhere(
                                      //                             (p) => p.productID == product.productId,
                                      //                         orElse: () => SelectedProduct(
                                      //                             productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                      //                       );
                                      //                       if (matchedProduct.quantity > 0) {
                                      //                         productsList.add({
                                      //                           'name': product.productName,
                                      //                           'quantity': matchedProduct.quantity.toString(),
                                      //                         });
                                      //                       }
                                      //                     }
                                      //
                                      //                     // Five Gallon
                                      //                     for (var product in val2.fiveGallonListNew) {
                                      //                       var matchedProduct = activity.productModel.firstWhere(
                                      //                             (p) => p.productID == product.productId,
                                      //                         orElse: () => SelectedProduct(
                                      //                             productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                      //                       );
                                      //                       if (matchedProduct.quantity > 0) {
                                      //                         productsList.add({
                                      //                           'name': product.productName,
                                      //                           'quantity': matchedProduct.quantity.toString(),
                                      //                         });
                                      //                       }
                                      //                     }
                                      //                     return Container(
                                      //                       decoration: BoxDecoration(color: colorRow),
                                      //                       width: width / 9,
                                      //                       // height: productsList.isNotEmpty ? null : height / 15,
                                      //                       height: height / 15,
                                      //                       alignment: Alignment.centerLeft,
                                      //                       padding: EdgeInsets.symmetric(horizontal: 8),
                                      //                       child: Container(
                                      //                         width: width / 18,
                                      //                         height: height / 26,
                                      //                         decoration: BoxDecoration(
                                      //                           color: activity.phoneOrderDeliveryStatus.trim().toLowerCase() == "completed"
                                      //                               ? webFC7
                                      //                           :activity.phoneOrderDeliveryStatus.trim().toLowerCase() == "pending"
                                      //                           ?tableblue
                                      //                               : webBC8,
                                      //                           borderRadius: BorderRadius.circular(12),
                                      //                         ),
                                      //                         child: Center(
                                      //                           child: Text_Widget(
                                      //                             text: activity.phoneOrderDeliveryStatus,
                                      //                             fontSize: width / 135,
                                      //                             color: Colors.black,
                                      //                             fontweight: FontWeight.w500,
                                      //                           ),
                                      //                         ),
                                      //                       ),
                                      //                     );
                                      //                   }),
                                      //                 ),
                                      //               );
                                      //             }
                                      //           }
                                      //       ),
                                      //     ],
                                      //   ),
                                      // ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),


                          PaginationForPendingTaskWidget(callType: "PHONEORDER")
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },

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

  List<String> _convertActivityModelToList(ActivityModel activity) {
    return [
      activity.sl.toString(),
      activity.id,
      activity.callType,
      activity.complaintBrief,
      activity.createdAt,
      activity.customerId,
      activity.customerMessage,
      activity.customerName,
      activity.customerMainPhoneNumber,
      activity.customerRegion,
      activity.customerRoute,
      activity.date,
      activity.forwardedById,
      activity.agentName,
      activity.issue,
      activity.role,
      activity.time,
      activity.customerBuildingName,
      activity.customerCategory,
      activity.customerDeliveryDay,
      activity.customerFloorNo,
      activity.customerRoomNo,
      activity.vacationFromDate,
      activity.vacationToDate,
      activity.assignedTo,
      activity.deliveryDay,
      activity.dsrShift,
      activity.landMark,
      activity.shiftedDate,
      activity.shiftedBuildingName,
      activity.shiftedBuildingNumber,
      activity.shiftedFloor,
      activity.shiftedLandmark,
      activity.shiftedRoomNo,
      activity.shiftedStreet,
      activity.shiftedRegion,
      activity.shiftedRoute,
      activity.dsrBottles,
      activity.location,
      activity.streetName,
      activity.mainRoad,
      activity.fiveGallon,
      activity.minidispenser
    ];
  }
}

class CustomerStatusBadge extends StatelessWidget {
  final String status;
  final double width;
  final double height;

  const CustomerStatusBadge({
    super.key,
    required this.status,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    final isDelivered = status.trim().toLowerCase() == "delivered";

    return Container(
      alignment: Alignment.centerLeft,
      height: height / 15,
      child: Container(
        width: width / 18,
        height: height / 26,
        decoration: BoxDecoration(
          color: isDelivered ? webFC7 : webBC8,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text_Widget(
            text: status,
            fontSize: width / 135,
            color: Colors.black,
            fontweight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

