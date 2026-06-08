import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/activityLogsProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activityLogs/widgets/activityLogPaginationWidget.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';

class Activitylogsothercallscreen extends StatelessWidget {
  Activitylogsothercallscreen({super.key});

  final selectedRouteNotifier = ValueNotifier<String?>(null);
  final ScrollController verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Consumer<ActivityLogsProvider>(
        builder: (context, provider, child) {
          // Defer state updates for dropdowns
          if (provider.dateRanges.isNotEmpty &&
              !provider.dateRanges.contains(provider.selectedWeek)) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              provider.selectCusWeekDate(provider.dateRanges.first);
            });
          }
          if (![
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
          ].contains(provider.selectedMonth)) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              provider.selectMonth("Select Month");
            });
          }

          return Column(
            children: [
              // Row(
              //   children: [
              //     // Search TextField
              //     Container(
              //       width: width / 5.5,
              //       height: height / 17,
              //       decoration: BoxDecoration(
              //         borderRadius: BorderRadius.circular(30),
              //         border: Border.all(color: grey9B9B),
              //         boxShadow: [
              //           BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
              //           BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
              //         ],
              //       ),
              //       child: TextField(
              //         controller: provider.activityLogsSearchController,
              //         decoration: InputDecoration(
              //           prefixIcon: Icon(Icons.search, color: grey9B9B, size: width / 70),
              //           hintText: "Search Customer Name, ID",
              //           hintStyle: TextStyle(color: grey9B9B, fontSize: width / 125),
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
              //     // From Date Button
              //     ElevatedButton(
              //       style: ElevatedButton.styleFrom(
              //         elevation: 0,
              //         padding: EdgeInsets.zero,
              //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              //       ),
              //       onPressed: () => provider.selectCusFromDate(context),
              //       child: Container(
              //         width: width / 9.3,
              //         height: height / 17,
              //         decoration: BoxDecoration(
              //           color: Colors.white,
              //           borderRadius: BorderRadius.circular(30),
              //           border: Border.all(color: grey9B9B),
              //           boxShadow: [
              //             BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
              //             BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
              //           ],
              //         ),
              //         child: Row(
              //           mainAxisAlignment: MainAxisAlignment.center,
              //           children: [
              //             Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
              //             SizedBox(width: 8),
              //             Text(formatDate(provider.fromDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
              //           ],
              //         ),
              //       ),
              //     ),
              //     sizedBoxWT5,
              //     // To Date Button
              //     ElevatedButton(
              //       style: ElevatedButton.styleFrom(
              //         elevation: 0,
              //         padding: EdgeInsets.zero,
              //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              //       ),
              //       onPressed: () => provider.selectCusToDate(context),
              //       child: Container(
              //         width: width / 9.3,
              //         height: height / 17,
              //         decoration: BoxDecoration(
              //           color: Colors.white,
              //           borderRadius: BorderRadius.circular(30),
              //           border: Border.all(color: grey9B9B),
              //           boxShadow: [
              //             BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
              //             BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
              //           ],
              //         ),
              //         child: Row(
              //           mainAxisAlignment: MainAxisAlignment.center,
              //           children: [
              //             Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
              //             SizedBox(width: 8),
              //             Text(formatDate(provider.toDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
              //           ],
              //         ),
              //       ),
              //     ),
              //     sizedBoxWT5,
              //     // Week Dropdown
              //     Container(
              //       width: width / 9.3,
              //       height: height / 17,
              //       decoration: BoxDecoration(
              //         color: Colors.white,
              //         borderRadius: BorderRadius.circular(30),
              //         border: Border.all(color: grey9B9B),
              //         boxShadow: [
              //           BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
              //           BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
              //         ],
              //       ),
              //       child: Padding(
              //         padding: const EdgeInsets.symmetric(horizontal: 10),
              //         child: Center(
              //           child: DropdownButtonHideUnderline(
              //             child: DropdownButton2<dynamic>(
              //               iconStyleData: IconStyleData(
              //                 icon: Icon(Icons.keyboard_arrow_down_outlined, color: cl000000, size: width / 123.42857),
              //               ),
              //               isExpanded: true,
              //               items: provider.dateRanges.map((item) {
              //                 return DropdownMenuItem(
              //                   value: item,
              //                   child: Column(
              //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //                     crossAxisAlignment: CrossAxisAlignment.start,
              //                     children: [
              //                       Text(item, style: TextStyle(fontSize: width / 125, color: cl000000)),
              //                       const Divider(color: clF2F2F2, thickness: 1),
              //                     ],
              //                   ),
              //                 );
              //               }).toList(),
              //               value: provider.selectedWeek,
              //               onChanged: (value) {
              //                 provider.selectCusWeekDate(value);
              //                 provider.weekClear();
              //               },
              //               buttonStyleData: ButtonStyleData(width: width / 8),
              //               dropdownStyleData: DropdownStyleData(maxHeight: height / 3),
              //               menuItemStyleData: MenuItemStyleData(height: height / 12),
              //               selectedItemBuilder: (BuildContext context) {
              //                 return provider.dateRanges.map((item) {
              //                   return Container(
              //                     alignment: Alignment.centerLeft,
              //                     child: Text(
              //                       item,
              //                       style: GoogleFonts.poppins(
              //                         color: provider.selectedWeek == "Select Week" ? clB4B4B4 : cl000000,
              //                         fontWeight: FontWeight.w500,
              //                         fontSize: width / 125,
              //                       ),
              //                     ),
              //                   );
              //                 }).toList();
              //               },
              //               onMenuStateChange: (isOpen) {
              //                 if (!isOpen) {}
              //               },
              //             ),
              //           ),
              //         ),
              //       ),
              //     ),
              //     sizedBoxWT5,
              //     // Month Dropdown
              //     Container(
              //       width: width / 9.3,
              //       height: height / 17,
              //       decoration: BoxDecoration(
              //         color: Colors.white,
              //         borderRadius: BorderRadius.circular(30),
              //         border: Border.all(color: grey9B9B),
              //         boxShadow: [
              //           BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
              //           BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
              //         ],
              //       ),
              //       child: Padding(
              //         padding: const EdgeInsets.symmetric(horizontal: 10),
              //         child: Center(
              //           child: DropdownButtonHideUnderline(
              //             child: DropdownButton2<dynamic>(
              //               iconStyleData: IconStyleData(
              //                 icon: Icon(Icons.keyboard_arrow_down_outlined, color: cl000000, size: width / 120),
              //               ),
              //               isExpanded: true,
              //               items: [
              //                 "Select Month",
              //                 "January",
              //                 "February",
              //                 "March",
              //                 "April",
              //                 "May",
              //                 "June",
              //                 "July",
              //                 "August",
              //                 "September",
              //                 "October",
              //                 "November",
              //                 "December"
              //               ].map((item) {
              //                 return DropdownMenuItem(
              //                   value: item,
              //                   child: Column(
              //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //                     crossAxisAlignment: CrossAxisAlignment.start,
              //                     children: [
              //                       Text(item, style: TextStyle(fontSize: width / 125, color: cl000000)),
              //                       const Divider(color: clF2F2F2, thickness: 1),
              //                     ],
              //                   ),
              //                 );
              //               }).toList(),
              //               value: provider.selectedMonth,
              //               onChanged: (value) {
              //                 provider.selectMonth(value);
              //                 provider.monthClear();
              //               },
              //               buttonStyleData: ButtonStyleData(height: height / 5, width: width / 8),
              //               dropdownStyleData: DropdownStyleData(maxHeight: height / 3),
              //               menuItemStyleData: const MenuItemStyleData(),
              //               selectedItemBuilder: (BuildContext context) {
              //                 return [
              //                   "Select Month",
              //                   "January",
              //                   "February",
              //                   "March",
              //                   "April",
              //                   "May",
              //                   "June",
              //                   "July",
              //                   "August",
              //                   "September",
              //                   "October",
              //                   "November",
              //                   "December"
              //                 ].map((item) {
              //                   return Container(
              //                     height: height / 18,
              //                     alignment: Alignment.centerLeft,
              //                     child: Text(
              //                       item,
              //                       style: GoogleFonts.poppins(
              //                         color: provider.selectedMonth == "Select Month" ? clB4B4B4 : cl000000,
              //                         fontWeight: FontWeight.w500,
              //                         fontSize: width / 125,
              //                       ),
              //                     ),
              //                   );
              //                 }).toList();
              //               },
              //               onMenuStateChange: (isOpen) {
              //                 if (!isOpen) {}
              //               },
              //             ),
              //           ),
              //         ),
              //       ),
              //     ),
              //     sizedBoxWT5,
              //     // Region Dropdown
              //     buildDropdownField(
              //       'Select region',
              //       provider.regionModelList.map((e) => e.regionName).toList(),
              //       provider.selectedPendingTaskRegion,
              //           (value) {
              //         provider.selectedPendingTaskRegion.value = value;
              //         WidgetsBinding.instance.addPostFrameCallback((_) {
              //           provider.fetchRoutesByRegion(value!);
              //         });
              //         print("Selected status: $value");
              //       },
              //       width / 9.3,
              //       height / 17,
              //       baseIconSize,
              //       baseFontSize,
              //     ),
              //     sizedBoxWT5,
              //     // Route Dropdown
              //     buildDropdownField(
              //       'Select Route',
              //       provider.routeList,
              //       provider.selectedPendingTaskRoute,
              //           (value) {
              //         provider.selectedPendingTaskRoute.value = value;
              //         print("Selected status: $value");
              //       },
              //       width / 9.3,
              //       height / 17,
              //       baseIconSize,
              //       baseFontSize,
              //     ),
              //     sizedBoxWT5,
              //     // Search Button
              //     ElevatedButton(
              //       style: ElevatedButton.styleFrom(
              //         elevation: 0,
              //         padding: EdgeInsets.zero,
              //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              //       ),
              //       onPressed: () {
              //         provider.applyInitalActivityLogs("OTHERCALL");
              //       },
              //       child: Container(
              //         width: width / 11.7,
              //         height: height / 17,
              //         decoration: BoxDecoration(
              //           color: blue3F9D,
              //           borderRadius: BorderRadius.circular(28),
              //           boxShadow: [
              //             BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
              //             BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
              //           ],
              //         ),
              //         child: Row(
              //           mainAxisAlignment: MainAxisAlignment.center,
              //           children: [
              //             Icon(Icons.search, color: whiteFFFF, size: width / 50),
              //             sizedBoxWT5,
              //             Text_Widget(text: "Search", fontSize: width / 118, fontweight: wt500, color: whiteFFFF),
              //           ],
              //         ),
              //       ),
              //     ),
              //     sizedBoxWT5,
              //     // Replay Button
              //     ElevatedButton(
              //       style: ElevatedButton.styleFrom(
              //         elevation: 0,
              //         padding: EdgeInsets.zero,
              //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              //       ),
              //       onPressed: () {
              //         provider.resetAndFetchActivityLogProvider("OTHERCALL");
              //       },
              //       child: Container(
              //         width: width / 40,
              //         height: height / 17,
              //         decoration: BoxDecoration(
              //           shape: BoxShape.circle,
              //           color: blue3F9D,
              //           boxShadow: [
              //             BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
              //             BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
              //           ],
              //         ),
              //         child: Icon(Icons.replay, color: whiteFFFF, size: width / 50),
              //       ),
              //     ),
              //   ],
              // ),
              // sizedBoxHT16,
              // Consumer<ActivityLogsProvider>(
              //   builder: (context, val, child) {
              //     int verifiedCustomerCount =
              //         val.activityLogsList.where((activity) => activity.customerStatus?.trim().toLowerCase() == "verified").length;
              //     int pendingCount = val.activityLogsList.length - verifiedCustomerCount;
              //     return Row(
              //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //       children: [
              //         Container(
              //           height: height / 12.5,
              //           width: width / 3.8,
              //           decoration: BoxDecoration(color: blueF3FF, borderRadius: BorderRadius.circular(8)),
              //           child: Padding(
              //             padding: const EdgeInsets.all(5),
              //             child: Column(
              //               mainAxisAlignment: MainAxisAlignment.center,
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 Text_Widget(text: "Total Other Calls", fontSize: width / 138, fontweight: FontWeight.w500),
              //                 sizedBoxHT5,
              //                 Text_Widget(text: val.activityLogsDocCount.toString(), fontSize: width / 98, fontweight: FontWeight.w700, color: blue3F9D),
              //               ],
              //             ),
              //           ),
              //         ),
              //         sizedBoxWT5,
              //         Container(
              //           height: height / 12.5,
              //           width: width / 3.8,
              //           decoration: BoxDecoration(color: blueF3FF, borderRadius: BorderRadius.circular(8)),
              //           child: Padding(
              //             padding: const EdgeInsets.all(5),
              //             child: Column(
              //               mainAxisAlignment: MainAxisAlignment.center,
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 Text_Widget(text: "Verified", fontSize: width / 138, fontweight: FontWeight.w500),
              //                 sizedBoxHT5,
              //                 Text_Widget(text: verifiedCustomerCount.toString(), fontSize: width / 98, fontweight: FontWeight.w700, color: blue3F9D),
              //               ],
              //             ),
              //           ),
              //         ),
              //         sizedBoxWT5,
              //         Container(
              //           height: height / 12.5,
              //           width: width / 3.8,
              //           decoration: BoxDecoration(color: blueF3FF, borderRadius: BorderRadius.circular(8)),
              //           child: Padding(
              //             padding: const EdgeInsets.all(5),
              //             child: Column(
              //               mainAxisAlignment: MainAxisAlignment.center,
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 Text_Widget(text: "Pending", fontSize: width / 138, fontweight: FontWeight.w500),
              //                 sizedBoxHT5,
              //                 Text_Widget(text: pendingCount.toString(), fontSize: width / 98, fontweight: FontWeight.w700, color: blue3F9D),
              //               ],
              //             ),
              //           ),
              //         ),
              //         sizedBoxWT5,
              //         InkWell(
              //           onTap: () {
              //             val.exportActivityReportToExcel("OTHERCALL");
              //           },
              //           child: Container(
              //             height: height / 12.5,
              //             width: width / 7.5,
              //             decoration: BoxDecoration(
              //               color: blue3F9D,
              //               borderRadius: BorderRadius.circular(28),
              //               boxShadow: [
              //                 BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
              //                 BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
              //               ],
              //             ),
              //             child: Row(
              //               mainAxisAlignment: MainAxisAlignment.center,
              //               children: [
              //                 Image.asset("assets/images/excel icon.png", scale: 4.5),
              //                 sizedBoxWT5,
              //                 Text_Widget(text: "Download", fontSize: width / 108, fontweight: wt500, color: whiteFFFF),
              //               ],
              //             ),
              //           ),
              //         ),
              //       ],
              //     );
              //   },
              // ),
              sizedBoxHT20,
              Flexible(
                fit: FlexFit.tight,
                child: Container(
                  height: height / 1.2,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.white),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Flexible(
                        fit: FlexFit.tight,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    color: tableblue,
                                    borderRadius: BorderRadius.circular(8)),
                                height: 54,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: width / 15,
                                      child: Text("  SL.No",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    // SizedBox(
                                    //   width: width / 10,
                                    //   child: Text("Region", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    // SizedBox(
                                    //   width: width / 10,
                                    //   child: Text("Route", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    SizedBox(
                                      width: width / 6,
                                      child: Text("Agent Name",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    // SizedBox(
                                    //   width: width / 7,
                                    //   child: Text("Customer Type", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    // SizedBox(
                                    //   width: width / 7,
                                    //   child: Text("Customer Name", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    // SizedBox(
                                    //   width: width / 9,
                                    //   child: Text("Customer ID", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    // SizedBox(
                                    //   width: width / 9,
                                    //   child: Text("Mobile Number", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    // SizedBox(
                                    //   width: width / 9.5,
                                    //   child: Text("Service Day", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    SizedBox(
                                      width: width / 9,
                                      child: Text("Date",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 8,
                                      child: Text("Time",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 4,
                                      child: Text("Customer Message",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 4,
                                      child: Text("Customer Remark",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 5,
                                      child: Text("Assigned to",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 5,
                                      child: Text("Status",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                  ],
                                ),
                              ),
                              Flexible(
                                fit: FlexFit.tight,
                                child: Scrollbar(
                                  controller: verticalScrollCT,
                                  thumbVisibility: true,
                                  thickness: 8,
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.vertical,
                                    controller: verticalScrollCT,
                                    physics: const BouncingScrollPhysics(),
                                    child: Consumer<ActivityLogsProvider>(
                                      builder: (context, tValue, _) {
                                        if (tValue.isLoadingFetchactivityLogs) {
                                          return Container(
                                            height: height / 2,
                                            width: width,
                                            alignment: Alignment.center,
                                            child: const Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Center(
                                                  child:
                                                      CircularProgressIndicator(
                                                    color: Colors.blue,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        } else if (tValue
                                            .activityLogsList.isEmpty) {
                                          return Container(
                                            height: height / 2,
                                            width: width,
                                            alignment: Alignment.center,
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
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
                                              0: FixedColumnWidth(
                                                  width / 14), // SL.No
                                              // 1: FixedColumnWidth(width / 10), // Region
                                              // 2: FixedColumnWidth(width / 10), // Route
                                              1: FixedColumnWidth(
                                                  width / 7), // Agent Name
                                              // 4: FixedColumnWidth(width / 7), // Customer Type
                                              // 5: FixedColumnWidth(width / 7), // Customer Name
                                              // 6: FixedColumnWidth(width / 9), // Customer ID
                                              // 7: FixedColumnWidth(width / 9), // Mobile Number
                                              // 8: FixedColumnWidth(width / 9.5), // Service Day
                                              2: FixedColumnWidth(
                                                  width / 8), // Date
                                              3: FixedColumnWidth(
                                                  width / 8), // Time
                                              4: FixedColumnWidth(width /
                                                  3.5), // Customer Message
                                              5: FixedColumnWidth(width /
                                                  4.5), // Customer Message
                                          6: FixedColumnWidth(width /
                                                  5), // Assigned to
                                              7: FixedColumnWidth(width / 5),
                                            },
                                            children: List.generate(
                                                tValue.activityLogsList.length,
                                                (index) {
                                              var activity = tValue
                                                  .activityLogsList[index];
                                              Color colorRow = index.isEven
                                                  ? Colors.white
                                                  : whiteF4F4;
                                              return TableRow(
                                                decoration: BoxDecoration(
                                                    color: colorRow),
                                                children: [
                                                  tableCellText(
                                                      ('       ${activity.sl}')
                                                          .toString(),
                                                      width,
                                                      height,
                                                      customHeight:
                                                          height / 15),
                                                  // tableCellText(activity.customerRegion ?? "N/A", width, height),
                                                  // tableCellText(activity.customerRoute ?? "N/A", width, height),
                                                  tableCellText(
                                                      activity.agentName ??
                                                          "N/A",
                                                      width,
                                                      height),
                                                  // tableCellText(activity.customerCategory ?? "N/A", width, height),
                                                  // tableCellText(activity.customerName ?? "N/A", width, height),
                                                  // tableCellText(activity.customerId ?? "N/A", width, height),
                                                  // tableCellText("${activity.customerPhoneNumber[0]}", width, height),
                                                  // tableCellText(activity.deliveryDay ?? "N/A", width, height),
                                                  tableCellText(
                                                      activity.date ?? "N/A",
                                                      width,
                                                      height),
                                                  tableCellText(
                                                      activity.time ?? "N/A",
                                                      width,
                                                      height),
                                                  tableCellText(
                                                      activity.customerMessage ??
                                                          "N/A",
                                                      width,
                                                      height),
                                                  tableCellText(
                                                      activity.complaintBrief ??
                                                          "N/A",
                                                      width,
                                                      height),
                                                  tableCellText(
                                                      activity.assignedRoute.isNotEmpty && activity.assignedRoute != ''
                                                          ? activity.assignedRoute
                                                          : activity.assignedStaffName.isNotEmpty
                                                          ? activity.assignedStaffName.join(', ')
                                                          : '',
                                                      width,
                                                      height),
                                                  TableCell(
                                                    child: Container(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      height: height / 15,
                                                      child:
                                                          SingleChildScrollView(
                                                        scrollDirection:
                                                            Axis.horizontal,
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            // Status Badge
                                                            Container(
                                                              padding: const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal:
                                                                      8), // ✅ fixed width-ന് പകരം padding
                                                              height:
                                                                  height / 26,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: activity
                                                                            .otherCallStatus
                                                                            .trim()
                                                                            .toLowerCase() ==
                                                                        "completed"
                                                                    ? webFC7
                                                                    : webBC8,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            12),
                                                              ),
                                                              child: Center(
                                                                child:
                                                                    Text_Widget(
                                                                  text: activity
                                                                      .otherCallStatus,
                                                                  fontSize:
                                                                      width /
                                                                          135,
                                                                  color: Colors
                                                                      .black,
                                                                  fontweight:
                                                                      FontWeight
                                                                          .w500,
                                                                ),
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                                width: 8),
                                                            // Status Change Button - only show when assigned to Customer Care
                                                            if (activity.assignedTo == "Customer Care")
                                                              Consumer<
                                                                  ActivityLogsProvider>(
                                                                builder: (context,
                                                                    activityProvider,
                                                                    child) {
                                                                  return GestureDetector(
                                                                    onTap:
                                                                        () {},
                                                                    child: activityProvider
                                                                        .buildStatusChangeDialog(
                                                                      activity
                                                                          .otherCallStatus,
                                                                      activity
                                                                          .id,
                                                                      activity
                                                                          .callType,
                                                                      context,
                                                                      activity,
                                                                    ),
                                                                  );
                                                                },
                                                              ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            }),
                                          );
                                        }
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const ActivityLogPaginationWidget(callType: "OTHERCALL"),
                    ],
                  ),
                ),
              ),
            ],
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
              fontSize: width / 135),
        ),
      ),
    );
  }

  String formatDate(DateTime? date) {
    return date != null
        ? "${date.day}/${date.month}/${date.year}"
        : "Select Date";
  }
}
