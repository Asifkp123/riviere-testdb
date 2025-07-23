import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTasksProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_task_location_task_widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Widgets/serviceRequestForCustomerCare.dart';
import 'loadMoreForPendingTask.dart';


class PendingServiceRequest extends StatefulWidget {
  PendingServiceRequest({super.key});

  @override
  State<PendingServiceRequest> createState() => _PendingServiceRequestState();
}

class _PendingServiceRequestState extends State<PendingServiceRequest> {
  final selectedRouteNotifier = ValueNotifier<String?>(null);

  ScrollController verticalScrollCT= ScrollController();

  @override
  void initState() {
    super.initState();
    // Fetch pending tasks after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchInitalPendingTasks("SERVICE_REQUEST",context);
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchAllPendingServiceRequestCount();
      // print(
      //     Provider.of<PendingTasksProvider>(context, listen: false)
      //         .pendingTaskList
      //         .map((e) =>
      //        'customer Id: ' +e.customerId +
      //            'customer name: ' +e.customerName +
      //            'Id: ' + e.id +
      //            'customer region: ' +e.customerRegion +
      //            'Route: ' + e.customerRoute +
      //            'agent name: ' +e.agentName +
      //            'category: ' +e.customerCategory +
      //            'phone number: ' +e.customerPhoneNumber[0] +
      //            'service day: ' +e.deliveryDay +
      //            'building name:' +e.customerBuildingName +
      //            'floor: ' + e.customerFloorNo +
      //            'room no: ' +e.customerRoomNo +
      //            'requested date: ' + e.date +
      //            'requested time: ' +e.time +
      //            'complaint category: ' +e.mainIssue +
      //            'complain: ' +e.complaintBrief +
      //            'assigned to: ' +e.assignedTo +
      //            'status: ' +e.customerStatus
      //     )
      //         .toList()
      // );
      //
      // print("cvhjbvhjzjxhbhjv");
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
                    //               prefixIcon: Icon(Icons.search, color: Colors.grey, size: width / 70),
                    //               hintText: "Search Customer Name, ID",
                    //               hintStyle: TextStyle(color: Colors.grey, fontSize: width / 125),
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
                    //                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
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
                    //                     Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
                    //                     const SizedBox(width: 8),
                    //                     Text(formatDate(value.fromDate),
                    //                         style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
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
                    //                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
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
                    //                     Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
                    //                     const SizedBox(width: 8),
                    //                     Text(formatDate(value.toDate),
                    //                         style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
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
                    //                     padding: const EdgeInsets.symmetric(horizontal: 10),
                    //                     child: Center(
                    //                       child: Consumer<PendingTasksProvider>(
                    //                         builder: (context, dropdownState, child) {
                    //                           if (dropdownState.dateRanges.isNotEmpty &&
                    //                               !dropdownState.dateRanges.contains(dropdownState.selectedWeek)) {
                    //                             dropdownState.selectCusWeekDate(dropdownState.dateRanges.first);
                    //                           }
                    //                           return DropdownButtonHideUnderline(
                    //                             child: DropdownButton2<dynamic>(
                    //                               iconStyleData: IconStyleData(
                    //                                 icon: Icon(Icons.keyboard_arrow_down_outlined, color: cl000000, size: width / 123.42857),
                    //                               ),
                    //                               isExpanded: true,
                    //                               items: dropdownState.dateRanges.map((item) {
                    //                                 return DropdownMenuItem(
                    //                                   value: item,
                    //                                   child: Column(
                    //                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //                                     crossAxisAlignment: CrossAxisAlignment.start,
                    //                                     children: [
                    //                                       Text(item, style: TextStyle(fontSize: width / 125, color: cl000000)),
                    //                                       const Divider(color: clF2F2F2, thickness: 1),
                    //                                     ],
                    //                                   ),
                    //                                 );
                    //                               }).toList(),
                    //                               value: dropdownState.selectedWeek,
                    //                               onChanged: (value) {
                    //                                 dropdownState.selectCusWeekDate(value);
                    //                                 dropdownState.weekClear();
                    //                               },
                    //                               buttonStyleData: ButtonStyleData(width: width / 8),
                    //                               dropdownStyleData: DropdownStyleData(maxHeight: height / 3),
                    //                               menuItemStyleData: MenuItemStyleData(height: height / 12),
                    //                               selectedItemBuilder: (BuildContext context) {
                    //                                 return dropdownState.dateRanges.map((item) {
                    //                                   return Container(
                    //                                     alignment: Alignment.centerLeft,
                    //                                     child: Text(
                    //                                       item,
                    //                                       style: GoogleFonts.poppins(
                    //                                         color: dropdownState.selectedWeek == "Select Week" ? clB4B4B4 : cl000000,
                    //                                         fontWeight: FontWeight.w500,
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
                    //                       BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                    //                       BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                    //                     ],
                    //                   ),
                    //                   child: Padding(
                    //                     padding: const EdgeInsets.symmetric(horizontal: 10),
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
                    //                           if (months.isNotEmpty && !months.contains(dropdownState.selectedMonth)) {
                    //                             dropdownState.selectMonth(months.first);
                    //                           }
                    //                           return DropdownButtonHideUnderline(
                    //                             child: DropdownButton2<dynamic>(
                    //                               iconStyleData: IconStyleData(
                    //                                 icon: Icon(Icons.keyboard_arrow_down_outlined, color: cl000000, size: width / 120),
                    //                               ),
                    //                               isExpanded: true,
                    //                               items: months.map((item) {
                    //                                 return DropdownMenuItem(
                    //                                   value: item,
                    //                                   child: Column(
                    //                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //                                     crossAxisAlignment: CrossAxisAlignment.start,
                    //                                     children: [
                    //                                       Text(item, style: TextStyle(fontSize: width / 125, color: cl000000)),
                    //                                       const Divider(color: clF2F2F2, thickness: 1),
                    //                                     ],
                    //                                   ),
                    //                                 );
                    //                               }).toList(),
                    //                               value: dropdownState.selectedMonth,
                    //                               onChanged: (value) {
                    //                                 dropdownState.selectMonth(value);
                    //                                 dropdownState.monthClear();
                    //                               },
                    //                               buttonStyleData: ButtonStyleData(height: height / 5, width: width / 8),
                    //                               dropdownStyleData: DropdownStyleData(maxHeight: height / 3),
                    //                               menuItemStyleData: const MenuItemStyleData(),
                    //                               selectedItemBuilder: (BuildContext context) {
                    //                                 return months.map((item) {
                    //                                   return Container(
                    //                                     height: height / 18,
                    //                                     alignment: Alignment.centerLeft,
                    //                                     child: Text(
                    //                                       item,
                    //                                       style: GoogleFonts.poppins(
                    //                                         color: dropdownState.selectedMonth == "Select Month" ? clB4B4B4 : cl000000,
                    //                                         fontWeight: FontWeight.w500,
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
                    //               value100.regionModelList.map((e) => e.regionName).toList(),
                    //               value100.selectedPendingTaskRegion,
                    //                   (value) {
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
                    //                   (value) {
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
                    //                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    //               ),
                    //               onPressed: () {
                    //                 value100.fetchInitalPendingTasks("SERVICE_REQUEST");
                    //               },
                    //               child: Container(
                    //                 width: width / 12.7,
                    //                 height: height / 17,
                    //                 decoration: BoxDecoration(
                    //                   color: Colors.blue,
                    //                   borderRadius: BorderRadius.circular(28),
                    //                   boxShadow: [
                    //                     BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                    //                     BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                    //                   ],
                    //                 ),
                    //                 child: Row(
                    //                   mainAxisAlignment: MainAxisAlignment.center,
                    //                   children: [
                    //                     Icon(Icons.search, color: Colors.white, size: width / 50),
                    //                     const SizedBox(width: 5),
                    //                     Text("Search", style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500, color: Colors.white)),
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
                    //                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    //               ),
                    //               onPressed: () {
                    //                 value10.resetAndFetchPendingTaskProvider("SERVICE_REQUEST");
                    //               },
                    //               child: Container(
                    //                 width: width / 40,
                    //                 height: height / 17,
                    //                 decoration: BoxDecoration(
                    //                   shape: BoxShape.circle,
                    //                   color: Colors.blue,
                    //                   boxShadow: [
                    //                     BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                    //                     BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                    //                   ],
                    //                 ),
                    //                 child: Icon(Icons.replay, color: Colors.white, size: width / 50),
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
                                      Text_Widget(text: "Total Service Request", fontSize: width/138,fontweight: FontWeight.w500,),
                                      sizedBoxWT30,
                                      Text_Widget(text: val.pendingTaskDocCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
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
                                      Text_Widget(text: val.serviceRequest_ResolvedCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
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
                                      Text_Widget(text:  val.serviceRequest_PendingCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                                    ],
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              InkWell(
                                onTap: () {
                                  print("Tapped SERVICE_REQUEST");
                                  val.exportActivityReportToExcel("SERVICE_REQUEST",);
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
                        // width: width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            Container(
                              height: height/1.65,
                              child: Consumer2<MainProvider,CustomerCareWebMainProvider>(
                                  builder: (context, val,value, child) {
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
                                                  // Header Row
                                                  Container(
                                                    decoration: BoxDecoration(
                                                        color: tableblue,
                                                        borderRadius: BorderRadius.circular(8)
                                                    ),
                                                    // padding: EdgeInsets.only(left: 25),
                                                    height: 54,
                                                    // width: width,
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      children: [
                                                        SizedBox(
                                                          width: width / 19,
                                                          child: Text(
                                                            "  SL.No",
                                                            style: GoogleFonts.poppins(
                                                              color:Colors.black,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: width/ 120,
                                                            ),
                                                          ),
                                                        ),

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
                                                            "Requested Date",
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
                                                            "Requested Time",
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

                                                        // SizedBox(
                                                        //   width: width / 9,
                                                        //   child: Row(mainAxisAlignment: MainAxisAlignment.start,
                                                        //     children: [
                                                        //       Text(
                                                        //         "Status",
                                                        //         style: GoogleFonts.poppins(
                                                        //           color: Colors.black,
                                                        //           fontWeight: FontWeight.w500,
                                                        //           fontSize:  width/ 120,
                                                        //         ),
                                                        //       ),
                                                        //       SizedBox(
                                                        //         width:8,
                                                        //       ),
                                                        //       Image.asset("assets/images/sort icon.png",scale: height/125,)
                                                        //     ],
                                                        //   ),
                                                        // ),
                                                        SizedBox(
                                                          width: width / 9,
                                                          child: Row(mainAxisAlignment: MainAxisAlignment.start,
                                                            children: [
                                                              Text(
                                                                "",
                                                                style: GoogleFonts.poppins(
                                                                  color: Colors.black,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize:  width/ 120,
                                                                ),
                                                              ),
                                                              // SizedBox(
                                                              //   width:8,
                                                              // ),
                                                              // Image.asset("assets/images/sort icon.png",scale: height/125,)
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
                                                  //data row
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
                                                          return Table(
                                                            columnWidths: {
                                                              0: FixedColumnWidth(
                                                                  width / 19),
                                                              1: FixedColumnWidth(
                                                                  width / 8),
                                                              2: FixedColumnWidth(
                                                                  width / 9),
                                                              3: FixedColumnWidth(
                                                                  width / 9),
                                                              4: FixedColumnWidth(
                                                                  width / 7),
                                                              5: FixedColumnWidth(
                                                                  width / 10),
                                                              6: FixedColumnWidth(
                                                                  width / 9),
                                                              7: FixedColumnWidth(
                                                                  width / 9),
                                                              8: FixedColumnWidth(
                                                                  width / 9.5),
                                                              9: FixedColumnWidth(
                                                                  width / 9.5),
                                                              10: FixedColumnWidth(
                                                                  width / 9),
                                                              11: FixedColumnWidth(
                                                                  width / 8),
                                                              12: FixedColumnWidth(
                                                                  width / 9),
                                                              13: FixedColumnWidth(
                                                                  width / 7),
                                                              14: FixedColumnWidth(
                                                                  width / 9),
                                                              15: FixedColumnWidth(
                                                                  width / 8.5),
                                                              // 16:FixedColumnWidth(width/9),
                                                              16: FixedColumnWidth(
                                                                  width / 10),
                                                              17: FixedColumnWidth(
                                                                  width / 10),
                                                              // 18: FixedColumnWidth(
                                                              //     width / 9),
                                                              // 19: FixedColumnWidth(
                                                              //     width / 9),
                                                            },
                                                            children: List.generate(
                                                                tValue.pendingTaskList
                                                                    .length, (index) {
                                                              var activity = tValue.pendingTaskList[index];
                                                              Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                                              return TableRow(
                                                                decoration: BoxDecoration(
                                                                  color: colorRow,
                                                                ),

                                                                children: [
                                                                  // SizedBox(width: 25,),
                                                                  tableCellText(
                                                              '       ${activity.sl}',
                                                                      width, height,
                                                                      customHeight: height /
                                                                          20),
                                                                  tableCellText(
                                                                      activity
                                                                          .customerRegion,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .customerRoute,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .agentName,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .customerCategory,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .customerName,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .customerId,
                                                                      width, height),
                                                                  tableCellText(
                                                                      "${activity
                                                                          .customerPhoneNumber[0]}",
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .deliveryDay,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .customerBuildingName,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .customerFloorNo,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .customerRoomNo,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity.date,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity.time,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .mainIssue,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .complaintBrief,
                                                                      width, height),
                                                                  // tableCellText("-----------", width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .assignedTo,
                                                                      width, height),

                                                                  ///status
                                                                  // TableCell(
                                                                  //   child: Container(
                                                                  //     alignment: Alignment
                                                                  //         .centerLeft,
                                                                  //     height: height /
                                                                  //         15,
                                                                  //     child: Container(
                                                                  //       width: width /
                                                                  //           18,
                                                                  //       height: height /
                                                                  //           26,
                                                                  //       decoration: BoxDecoration(
                                                                  //         color: activity
                                                                  //             .customerStatus
                                                                  //             .trim()
                                                                  //             .toLowerCase() ==
                                                                  //             "resolved"
                                                                  //             ? webFC7
                                                                  //             : webBC8,
                                                                  //         borderRadius: BorderRadius
                                                                  //             .circular(
                                                                  //             12),
                                                                  //       ),
                                                                  //       child: Center(
                                                                  //           child: Text_Widget(
                                                                  //             text: activity
                                                                  //                 .customerStatus,
                                                                  //             fontSize: width /
                                                                  //                 135,
                                                                  //             color: Colors
                                                                  //                 .black,
                                                                  //             fontweight: FontWeight
                                                                  //                 .w500,)
                                                                  //       ),
                                                                  //     ),
                                                                  //   ),
                                                                  // ),
                                                                  TableCell(
                                                                    child: InkWell(
                                                                      onTap: (){
                                                                        value.fetchComplaintCategories();
                                                                        value.fetchServiceRequestDataToEdit(activity.id);
                                                                        callNext(ServiceRequestForCustomerCare( cusID: activity.customerId,requestId: activity.id,), context);
                                                                        print("object");

                                                                      },
                                                                      child: Container(
                                                                        alignment: Alignment
                                                                            .centerLeft,
                                                                        height: height /
                                                                            15,
                                                                        child: Container(
                                                                          width: width /
                                                                              18,
                                                                          height: height /
                                                                              26,
                                                                          decoration: BoxDecoration(
                                                                            color: Colors.green,
                                                                            borderRadius: BorderRadius
                                                                                .circular(
                                                                                12),
                                                                          ),
                                                                          child: Center(
                                                                              child: Text_Widget(
                                                                                text:"Edit",
                                                                                fontSize: width /
                                                                                    135,
                                                                                color: Colors
                                                                                    .black,
                                                                                fontweight: FontWeight
                                                                                    .w500,)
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

                                                      } ),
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
                                                      SizedBox(width: 8),
                                                      Image.asset(
                                                        "assets/images/sort icon.png",
                                                        scale: height / 125,
                                                      ),
                                                    ],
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
                                                                    color: activity.customerStatus.trim().toLowerCase() == "completed"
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

                            ///pagination

                            PaginationForPendingTaskWidget(callType: "SERVICE_REQUEST")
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
