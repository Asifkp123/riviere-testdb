



import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../../Widgets/showDialogs/ShiftCustomer_showDialogue.dart';
import 'loadMoreForPendingTask.dart';


class PendingTaskLocationTaskWidget extends StatefulWidget {
  PendingTaskLocationTaskWidget({super.key});

  @override
  State<PendingTaskLocationTaskWidget> createState() => _PendingTaskLocationTaskWidgetState();
}

class _PendingTaskLocationTaskWidgetState extends State<PendingTaskLocationTaskWidget> {
  final selectedRouteNotifier = ValueNotifier<String?>(null);
  late ScrollController horizontalScrollController;

  ScrollController verticalScrollCT= ScrollController();




  @override
  void initState() {
    super.initState();
    horizontalScrollController = ScrollController();
    // Fetch pending tasks after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchInitalPendingTasks("SHIFT_LOCATION",context);
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchAllPendingTaskLocationShiftedCount();
    });
  }

  @override
  void dispose() {
    horizontalScrollController.dispose();
    super.dispose();
  }

  @override

  Widget build(BuildContext context) {
    // double screenWidth = MediaQuery.of(context).size.width;
    // double screenHeight = MediaQuery.of(context).size.height;
    // double baseFontSize = (screenWidth / 1920) * 14;
    // double baseIconSize = (screenWidth / 1920) * 20;
    // double basePadding = (screenWidth / 1920) * 10;
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return  WillPopScope(
      onWillPop: () async{
        return false;
      },
      child: Expanded(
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
              //                 value100.fetchInitalPendingTasks("SHIFT_LOCATION");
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
              //                 value10.resetAndFetchPendingTaskProvider("SHIFT_LOCATION");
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
                  builder: (context,val,child) {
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
                                Text_Widget(text: "Total", fontSize: width/138,fontweight: FontWeight.w500,),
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
                                Text_Widget(text: "Verified", fontSize: width/138,fontweight: FontWeight.w500,),
                                sizedBoxWT30,
                                Text_Widget(text: val.locationShifted_VerifiedCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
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
                                Text_Widget(text: val.locationShifted_PendingCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxWT5,
                        InkWell(
                          onTap: () {
                            val.exportActivityReportToExcel("LOCATIONSHIFT",);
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
                      // Flexible(
                      //   fit: FlexFit.tight,
                      //   child: Consumer<PendingTasksProvider>(
                      //       builder: (context, val, child) {
                      //         // Create a shared ScrollController for synchronized scrolling
                      //         // final ScrollController horizontalScrollController = ScrollController();
                      //
                      //         return Column(
                      //           crossAxisAlignment: CrossAxisAlignment.start,
                      //           children: [
                      //             // Header Row - Fixed Status Column
                      //             Container(
                      //               decoration: BoxDecoration(
                      //                   color: tableblue,
                      //                   borderRadius: BorderRadius.circular(8)
                      //               ),
                      //               height: 54,
                      //               child: Row(
                      //                 children: [
                      //                   // Scrollable Header Section
                      //                   Expanded(
                      //                     child: SingleChildScrollView(
                      //                       controller: horizontalScrollController,
                      //                       scrollDirection: Axis.horizontal,
                      //                       child: Row(
                      //                         children: [
                      //                           SizedBox(
                      //                             width: width / 19,
                      //                             child: Text(
                      //                               "SL.No",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 8,
                      //                             child: Text(
                      //                               "Agent Name",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 9,
                      //                             child: Text(
                      //                               "Customer type",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 9,
                      //                             child: Text(
                      //                               "Customer Name",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 7,
                      //                             child: Text(
                      //                               "Customer ID",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 10,
                      //                             child: Text(
                      //                               "Mobile Number",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 9,
                      //                             child: Text(
                      //                               "Service Day",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 9,
                      //                             child: Text(
                      //                               "DSR Bottles",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 9.5,
                      //                             child: Text(
                      //                               "Previous Region",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 9.5,
                      //                             child: Text(
                      //                               "Previous Route",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 9,
                      //                             child: Text(
                      //                               "Previous Building",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 8,
                      //                             child: Text(
                      //                               "Previous Floor",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 9,
                      //                             child: Text(
                      //                               "Previous Room",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 7,
                      //                             child: Text(
                      //                               "Date",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 9,
                      //                             child: Text(
                      //                               "Time",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 8.5,
                      //                             child: Text(
                      //                               "Shifted Region",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 9,
                      //                             child: Text(
                      //                               "Shifted Route",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 10,
                      //                             child: Text(
                      //                               "Location",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 9,
                      //                             child: Text(
                      //                               "Shifted Building",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 9,
                      //                             child: Text(
                      //                               "Shifted Floor",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 9,
                      //                             child: Text(
                      //                               "Shifted Room",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 10,
                      //                             child: Text(
                      //                               "Assigned To",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                           SizedBox(
                      //                             width: width / 9,
                      //                             child: Text(
                      //                               "Edit",
                      //                               style: GoogleFonts.poppins(
                      //                                 color: Colors.black,
                      //                                 fontWeight: FontWeight.w500,
                      //                                 fontSize: width / 120,
                      //                               ),
                      //                             ),
                      //                           ),
                      //                         ],
                      //                       ),
                      //                     ),
                      //                   ),
                      //                   // Fixed Status Column Header
                      //                   Container(
                      //                     width: width / 9,
                      //                     color: tableblue,
                      //                     alignment: Alignment.centerLeft,
                      //                     child: Text(
                      //                       "Status",
                      //                       style: GoogleFonts.poppins(
                      //                         color: Colors.black,
                      //                         fontWeight: FontWeight.w500,
                      //                         fontSize: width / 120,
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 ],
                      //               ),
                      //             ),
                      //
                      //             // Data Rows - Fixed Status Column with Synchronized Scrolling
                      //             Flexible(
                      //               fit: FlexFit.tight,
                      //               child: SingleChildScrollView(
                      //                 scrollDirection: Axis.vertical,
                      //                 child: Consumer<PendingTasksProvider>(
                      //                     builder: (context, tval, _) {
                      //                       if (tval.isLoadingFetchpendingTask) {
                      //                         return Container(
                      //                           height: height / 2,
                      //                           width: width,
                      //                           alignment: Alignment.center,
                      //                           child: const Column(
                      //                             mainAxisAlignment: MainAxisAlignment.center,
                      //                             children: [
                      //                               Center(
                      //                                 child: CircularProgressIndicator(color: Colors.blue),
                      //                               ),
                      //                             ],
                      //                           ),
                      //                         );
                      //                       } else if (tval.pendingTaskList.isEmpty) {
                      //                         return Container(
                      //                           height: height / 2,
                      //                           width: width,
                      //                           alignment: Alignment.center,
                      //                           child: Column(
                      //                             mainAxisAlignment: MainAxisAlignment.center,
                      //                             children: [
                      //                               Text(
                      //                                 "No records found",
                      //                                 style: GoogleFonts.poppins(
                      //                                   color: Colors.black54,
                      //                                   fontWeight: FontWeight.w500,
                      //                                   fontSize: width / 80,
                      //                                 ),
                      //                               ),
                      //                             ],
                      //                           ),
                      //                         );
                      //                       } else {
                      //                         return tval.pendingTaskList.isEmpty
                      //                             ? Center(
                      //                           child: Text(
                      //                             'No records found',
                      //                             style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500),
                      //                           ),
                      //                         )
                      //                             : Row(
                      //                           crossAxisAlignment: CrossAxisAlignment.start,
                      //                           children: [
                      //                             // Scrollable Data Section
                      //                             Expanded(
                      //                               child: SingleChildScrollView(
                      //                                 controller: horizontalScrollController,
                      //                                 scrollDirection: Axis.horizontal,
                      //                                 child: Column(
                      //                                   children: List.generate(tval.pendingTaskList.length, (index) {
                      //                                     var activity = tval.pendingTaskList[index];
                      //                                     Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                      //
                      //                                     return Container(
                      //                                       height: height / 15,
                      //                                       decoration: BoxDecoration(color: colorRow),
                      //                                       child: Row(
                      //                                         children: [
                      //                                           // SL.No
                      //                                           Container(
                      //                                             width: width / 19,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               (activity.sl).toString(),
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Agent Name
                      //                                           Container(
                      //                                             width: width / 8,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.agentName,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Customer Category
                      //                                           Container(
                      //                                             width: width / 9,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.customerCategory,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Customer Name
                      //                                           Container(
                      //                                             width: width / 9,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.customerName,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Customer ID
                      //                                           Container(
                      //                                             width: width / 7,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.customerId,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Mobile Number
                      //                                           Container(
                      //                                             width: width / 10,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               "${activity.customerPhoneNumber[0]}",
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Service Day
                      //                                           Container(
                      //                                             width: width / 9,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.customerDeliveryDay,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // DSR Bottles
                      //                                           Container(
                      //                                             width: width / 9,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.dsrBottles,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Previous Region
                      //                                           Container(
                      //                                             width: width / 9.5,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.customerRegion,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Previous Route
                      //                                           Container(
                      //                                             width: width / 9.5,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.customerRoute,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Previous Building
                      //                                           Container(
                      //                                             width: width / 9,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.customerBuildingName,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Previous Floor
                      //                                           Container(
                      //                                             width: width / 8,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.customerFloorNo,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Previous Room
                      //                                           Container(
                      //                                             width: width / 9,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.customerRoomNo,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Date
                      //                                           Container(
                      //                                             width: width / 7,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.shiftedDate,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Time
                      //                                           Container(
                      //                                             width: width / 9,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.time,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Shifted Region
                      //                                           Container(
                      //                                             width: width / 8.5,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.shiftedRegion,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Shifted Route
                      //                                           Container(
                      //                                             width: width / 9,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.shiftedRoute,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Location
                      //                                           Container(
                      //                                             width: width / 10,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.shiftedLandmark,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Shifted Building
                      //                                           Container(
                      //                                             width: width / 9,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.shiftedBuildingName,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Shifted Floor
                      //                                           Container(
                      //                                             width: width / 9,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.shiftedFloor,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Shifted Room
                      //                                           Container(
                      //                                             width: width / 9,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.shiftedRoomNo,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Assigned To
                      //                                           Container(
                      //                                             width: width / 10,
                      //                                             height: height / 15,
                      //                                             alignment: Alignment.centerLeft,
                      //                                             child: Text(
                      //                                               activity.assignedTo,
                      //                                               style: GoogleFonts.poppins(
                      //                                                 color: Colors.black,
                      //                                                 fontWeight: FontWeight.w500,
                      //                                                 fontSize: width / 135,
                      //                                               ),
                      //                                             ),
                      //                                           ),
                      //                                           // Edit Button
                      //                                           Consumer<CustomerCareWebMainProvider>(
                      //                                               builder: (context, value100, child) {
                      //                                                 return Container(
                      //                                                   width: width / 9,
                      //                                                   height: height / 15,
                      //                                                   alignment: Alignment.centerLeft,
                      //                                                   child: InkWell(
                      //                                                     onTap: () async {
                      //                                                       print("Tapped  shiftlocation ");
                      //                                                       print("dddddd+${activity.id}");
                      //                                                       print("dddddd-----------+${activity.customerId}");
                      //                                                       value100.updateShiftLocation(activity);
                      //                                                       value100.isEditing = true;
                      //
                      //                                                       showDialog(
                      //                                                         context: context,
                      //                                                         builder: (BuildContext context) {
                      //                                                           return ShiftCustomer_showDialogue(
                      //                                                             cusID: activity.customerId,
                      //                                                             docId: activity.id,
                      //                                                             isEditing: true,
                      //                                                             region: activity.customerRegion!,
                      //                                                           );
                      //                                                         },
                      //                                                       );
                      //                                                     },
                      //                                                     child: Container(
                      //                                                       width: width / 18,
                      //                                                       height: height / 26,
                      //                                                       decoration: BoxDecoration(
                      //                                                         color: Colors.blueAccent,
                      //                                                         borderRadius: BorderRadius.circular(8),
                      //                                                       ),
                      //                                                       child: Center(
                      //                                                           child: Text_Widget(
                      //                                                             text: "Edit",
                      //                                                             fontSize: width / 135,
                      //                                                             color: Colors.white,
                      //                                                           )
                      //                                                       ),
                      //                                                     ),
                      //                                                   ),
                      //                                                 );
                      //                                               }
                      //                                           ),
                      //                                         ],
                      //                                       ),
                      //                                     );
                      //                                   }),
                      //                                 ),
                      //                               ),
                      //                             ),
                      //
                      //                             // Fixed Status Column
                      //                             Column(
                      //                               children: List.generate(tval.pendingTaskList.length, (index) {
                      //                                 var activity = tval.pendingTaskList[index];
                      //                                 Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                      //                                 return Container(
                      //                                   width: width / 9,
                      //                                   height: height / 15,
                      //                                   color: colorRow,
                      //                                   alignment: Alignment.centerLeft,
                      //                                   child: Container(
                      //                                     width: width / 18,
                      //                                     height: height / 26,
                      //                                     decoration: BoxDecoration(
                      //                                       color: activity.shiftedStatus == 'PENDING' ? webBC8 : webFC7,
                      //                                       borderRadius: BorderRadius.circular(12),
                      //                                     ),
                      //                                     child: Center(
                      //                                         child: Text_Widget(
                      //                                           text: activity.shiftedStatus,
                      //                                           fontSize: width / 135,
                      //                                           color: Colors.black,
                      //                                         )
                      //                                     ),
                      //                                   ),
                      //                                 );
                      //                               }),
                      //                             ),
                      //                           ],
                      //                         );
                      //                       }
                      //                     }
                      //                 ),
                      //               ),
                      //             ),
                      //           ],
                      //         );
                      //       }
                      //   ),
                      // ),
                      ///
                      Container(
                        height: height/1.65,
                        child: Consumer<PendingTasksProvider>(
                            builder: (context, val, child) {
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
                                            // Header Row - Fixed Status Column
                                            Container(
                                              decoration: BoxDecoration(
                                                  color: tableblue,
                                                  borderRadius: BorderRadius.circular(8)
                                              ),
                                              height: 54,
                                              padding: EdgeInsets.only(left: 10),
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
                                                      "Agent Name",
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
                                                      "Customer type",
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
                                                      "Customer Name",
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
                                                      "Customer ID",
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
                                                      "Mobile Number",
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
                                                      "Service Day",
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
                                                      "DSR Bottles",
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
                                                      "Previous Region",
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
                                                      "Previous Route",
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
                                                      "Previous Building",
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
                                                      "Previous Floor",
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
                                                      "Previous Room",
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
                                                      "Date",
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
                                                      "Time",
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
                                                      "Shifted Region",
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
                                                      "Shifted Route",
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
                                                      "Location",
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
                                                      "Shifted Building",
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
                                                      "Shifted Floor",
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
                                                      "Shifted Room",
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
                                                    width: width / 9,
                                                    child: Text(
                                                      "Edit",
                                                      style: GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: width / 120,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            // Data Rows - Fixed Status Column with Synchronized Scrolling
                                            Consumer<PendingTasksProvider>(
                                                builder: (context, tval, _) {
                                                  if (tval.isLoadingFetchpendingTask) {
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
                                                  else if (tval.pendingTaskList.isEmpty) {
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
                                                      child: Column(
                                                        children: List.generate(tval.pendingTaskList.length, (index) {
                                                          var activity = tval.pendingTaskList[index];
                                                          Color colorRow = index.isEven ? Colors.white : whiteF4F4;

                                                          return Container(
                                                            height: height / 15,
                                                            decoration: BoxDecoration(color: colorRow),
                                                            padding: EdgeInsets.only(left: 10),
                                                            child: Row(
                                                              children: [
                                                                // SL.No
                                                                Container(
                                                                  width: width / 19,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    (activity.sl).toString(),
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Agent Name
                                                                Container(
                                                                  width: width / 8,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.agentName,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Customer Category
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.customerCategory,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Customer Name
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.customerName,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Customer ID
                                                                Container(
                                                                  width: width / 7,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.customerId,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Mobile Number
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    "${activity.customerPhoneNumber[0]}",
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Service Day
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.customerDeliveryDay,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // DSR Bottles
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.dsrBottles,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Previous Region
                                                                Container(
                                                                  width: width / 9.5,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.customerRegion,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Previous Route
                                                                Container(
                                                                  width: width / 9.5,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.customerRoute,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Previous Building
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.customerBuildingName,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Previous Floor
                                                                Container(
                                                                  width: width / 8,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.customerFloorNo,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Previous Room
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.customerRoomNo,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Date
                                                                Container(
                                                                  width: width / 7,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.shiftedDate,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Time
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.time,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Shifted Region
                                                                Container(
                                                                  width: width / 8.5,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.shiftedRegion,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Shifted Route
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.shiftedRoute,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Location
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.shiftedLandmark,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Shifted Building
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.shiftedBuildingName,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Shifted Floor
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.shiftedFloor,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Shifted Room
                                                                Container(
                                                                  width: width / 9,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.shiftedRoomNo,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Assigned To
                                                                Container(
                                                                  width: width / 10,
                                                                  height: height / 15,
                                                                  alignment: Alignment.centerLeft,
                                                                  child: Text(
                                                                    activity.assignedTo,
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Edit Button
                                                                Consumer<CustomerCareWebMainProvider>(
                                                                    builder: (context, value100, child) {
                                                                      return Container(
                                                                        width: width / 9,
                                                                        height: height / 15,
                                                                        alignment: Alignment.centerLeft,
                                                                        child: InkWell(
                                                                          onTap: () async {
                                                                            print("Tapped  shiftlocation ");
                                                                            print("dddddd+${activity.id}");
                                                                            print("dddddd-----------+${activity.customerId}");
                                                                            value100.updateShiftLocation(activity);
                                                                            value100.isEditing = true;

                                                                            showDialog(
                                                                              context: context,
                                                                              builder: (BuildContext context) {
                                                                                return ShiftCustomer_showDialogue(
                                                                                  cusID: activity.customerId,
                                                                                  docId: activity.id,
                                                                                  isEditing: true,
                                                                                  region: activity.customerRegion!, routeId: activity.assignedRoute,
                                                                                );
                                                                              },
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
                                                                                )
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    }
                                                                ),
                                                              ],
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
                                          Container(
                                            width: width / 9,
                                            height: 54,
                                            color: tableblue,
                                            alignment: Alignment.center,
                                            child: Text(
                                              "Status",
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width / 120,
                                              ),
                                            ),
                                          ),
                                          // Fixed Status Column
                                          Consumer<PendingTasksProvider>(
                                              builder: (context, tval, _) {
                                                if (tval.isLoadingFetchpendingTask) {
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
                                                else if (tval.pendingTaskList.isEmpty) {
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
                                                else{
                                              return SizedBox(
                                                child: Column(
                                                  children: List.generate(tval.pendingTaskList.length, (index) {
                                                    var activity = tval.pendingTaskList[index];
                                                    Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                                    return Container(
                                                      width: width / 9,
                                                      height: height / 15,
                                                      color: colorRow,
                                                      alignment: Alignment.center,
                                                      child: Container(
                                                        width: width / 18,
                                                        height: height / 26,
                                                        decoration: BoxDecoration(
                                                          color: activity.shiftedStatus == 'PENDING' ? webBC8 : webFC7,
                                                          borderRadius: BorderRadius.circular(12),
                                                        ),
                                                        child: Center(
                                                            child: Text_Widget(
                                                              text: activity.shiftedStatus,
                                                              fontSize: width / 135,
                                                              color: Colors.black,
                                                            )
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
                                    )
                                  ],
                                ),
                              );
                            }
                        ),
                      ),
                      PaginationForPendingTaskWidget(callType: "SHIFT_LOCATION")
                    ],
                  ),
                ),
              ),
            ],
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
String formatDate(DateTime? date) {
  return date != null ? "${date.day}/${date.month}/${date.year}" : "From Date";
}
String ToDate(DateTime? date) {
  return date != null ? "${date.day}/${date.month}/${date.year}" : "To Date";
}