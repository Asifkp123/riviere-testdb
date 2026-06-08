import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activityLogs/widgets/activityLogPaginationWidget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/activityLogsProvider.dart';

class ActivityLogsNewConnectionScreen extends StatelessWidget {
  ActivityLogsNewConnectionScreen({super.key});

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
              //
              //
              //     buildDropdownField(
              //       'Category',
              //       provider.complaintCategoryList.map((e) => e.complaintName).toList(),
              //       provider.selectedActivityComplaint,
              //           (value) {
              //         provider.selectedActivityComplaint.value = value;
              //         print("Selected Complaint: $value");
              //       },
              //       width / 9.3,
              //       height / 17,
              //       baseIconSize,
              //       baseFontSize,
              //     ),
              //     sizedBoxWT5,
              //     // Region Dropdown
              //     buildDropdownField(
              //       'Select region',
              //       provider.activityRegionList.map((e) => e.regionName).toList(),
              //       provider.selectedActivityRegion,
              //           (value) {
              //         provider.selectedActivityRegion.value = value;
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
              //       provider.selectedActivityRoute, (value) {
              //       provider.selectedActivityRoute.value = value;
              //       print("Selected status: $value");
              //     },
              //       width / 9.3,
              //       height / 17,
              //       baseIconSize,
              //       baseFontSize,
              //     ),
              //   ],
              // ),
              // sizedBoxHT16,
              // Row(
              //   children: [
              //     // Category Dropdown
              //     buildDropdownField(
              //       'Category',
              //       provider.complaintCategoryList.map((e) => e.complaintName).toList(),
              //       provider.selectedActivityComplaint,
              //           (value) {
              //         provider.selectedActivityComplaint.value = value;
              //         print("Selected Complaint: $value");
              //       },
              //       width / 9.3,
              //       height / 17,
              //       baseIconSize,
              //       baseFontSize,
              //     ),
              //     sizedBoxWT5,
              //     // Region Dropdown
              //     buildDropdownField(
              //       'Select region',
              //       provider.activityRegionList.map((e) => e.regionName).toList(),
              //       provider.selectedActivityRegion,
              //           (value) {
              //         provider.selectedActivityRegion.value = value;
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
              //       provider.selectedActivityRoute, (value) {
              //         provider.selectedActivityRoute.value = value;
              //         print("Selected status: $value");
              //       },
              //       width / 9.3,
              //       height / 17,
              //       baseIconSize,
              //       baseFontSize,
              //     ),
              //     sizedBoxWT5,
              //
              //     ElevatedButton(
              //       style: ElevatedButton.styleFrom(
              //         elevation: 0,
              //         padding: EdgeInsets.zero,
              //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              //       ),
              //       onPressed: () {
              //         provider.applyInitalActivityLogs("SERVICE_REQUEST");
              //       },
              //       child: Container(
              //         width: width / 10.5,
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
              //         provider.resetAndFetchActivityLogProvider("SERVICE_REQUEST");
              //       },
              //       child: Container(
              //         width: width / 38,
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
              // // Row(
              // //   children: [
              // //     // Search Button
              // //
              // //   ],
              // // ),
              // sizedBoxHT16,
              // Consumer<ActivityLogsProvider>(
              //   builder: (context, val, child) {
              //     int verifiedCustomerCount =
              //         val.activityLogsList.where((activity) => activity.customerStatus?.trim().toLowerCase() == "resolved").length;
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
              //                 Text_Widget(text: "Total Service Requests", fontSize: width / 138, fontweight: FontWeight.w500),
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
              //             val.exportActivityReportToExcel("SERVICE_REQUEST");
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
                                      width: width / 19,
                                      child: Text("  SL.No",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),

                                    SizedBox(
                                      width: width / 9,
                                      child: Text("Agent Name",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 8,
                                      child: Text("New Region",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 9,
                                      child: Text("New Route",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 7,
                                      child: Text("Customer Type",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 10,
                                      child: Text("Customer Name",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    // SizedBox(
                                    //   width: width / 9,
                                    //   child: Text("Customer ID", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    // SizedBox(
                                    //   width: width / 9,
                                    //   child: Text("Mobile Number", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    SizedBox(
                                      width: width / 9.5,
                                      child: Text("Service Day",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 9.5,
                                      child: Text("Building Name",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 9,
                                      child: Text("Floor Number",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 8,
                                      child: Text("Room Number",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),

                                    // SizedBox(
                                    //   width: width / 8.5,
                                    //   child: Text("Complaint", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    // SizedBox(
                                    //   width: width / 9,
                                    //   child: Text("Complaint brief", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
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
                                      width: width / 7,
                                      child: Text("Time",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 10,
                                      child: Text("Assigned To",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    // SizedBox(
                                    //   width: width / 8,
                                    //   child: Text("Customer Message", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    SizedBox(
                                      width: width / 9,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Text("Customer Status",
                                              style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 120)),
                                          SizedBox(width: 8),
                                          Image.asset(
                                              "assets/images/sort icon.png",
                                              scale: height / 125),
                                        ],
                                      ),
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
                                                  width / 19), // SL.No

                                              1: FixedColumnWidth(
                                                  width / 9), // Agent Name
                                              2: FixedColumnWidth(
                                                  width / 8), // Region
                                              3: FixedColumnWidth(
                                                  width / 9), // Route
                                              4: FixedColumnWidth(
                                                  width / 7), // Customer Type
                                              5: FixedColumnWidth(
                                                  width / 10), // Customer Name
                                              // 6: FixedColumnWidth(width / 9), // Customer ID
                                              // 7: FixedColumnWidth(width / 9), // Mobile Number
                                              6: FixedColumnWidth(
                                                  width / 9.5), // Service Day
                                              7: FixedColumnWidth(
                                                  width / 9.5), // Building Name
                                              8: FixedColumnWidth(
                                                  width / 9), // Floor Number
                                              9: FixedColumnWidth(
                                                  width / 8), // Room Number
                                              // 2: FixedColumnWidth(width / 8.5), // Complaint
                                              // 3: FixedColumnWidth(width / 9), // Complaint Category
                                              10: FixedColumnWidth(
                                                  width / 9), //  Date
                                              11: FixedColumnWidth(
                                                  width / 7), //  Time

                                              12: FixedColumnWidth(
                                                  width / 10), // Assigned To
                                              // 7: FixedColumnWidth(width / 8), // Customer Message
                                              13: FixedColumnWidth(
                                                  width / 9), // Customer Status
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

                                                  tableCellText(
                                                      activity.agentName ??
                                                          "N/A",
                                                      width,
                                                      height),
                                                  tableCellText(
                                                      activity.customerRegion ??
                                                          "N/A",
                                                      width,
                                                      height),
                                                  tableCellText(
                                                      activity.customerRoute ??
                                                          "N/A",
                                                      width,
                                                      height),
                                                  tableCellText(
                                                      activity.customerCategory ??
                                                          "N/A",
                                                      width,
                                                      height),
                                                  tableCellText(
                                                      activity.customerName ??
                                                          "N/A",
                                                      width,
                                                      height),
                                                  // tableCellText(activity.customerId ?? "N/A", width, height),
                                                  // tableCellText("${activity.customerPhoneNumber[0]}", width, height),
                                                  tableCellText(
                                                      _getSafeListAsString(activity
                                                              .customerDeliveryDay) ??
                                                          "N/A",
                                                      width,
                                                      height),
                                                  tableCellText(
                                                      activity.customerBuildingName ??
                                                          "N/A",
                                                      width,
                                                      height),
                                                  tableCellText(
                                                      activity.customerFloorNo ??
                                                          "N/A",
                                                      width,
                                                      height),
                                                  tableCellText(
                                                      activity.customerRoomNo ??
                                                          "N/A",
                                                      width,
                                                      height),
                                                  // tableCellText(activity.mainIssue ?? "N/A", width, height),
                                                  // tableCellText(activity.complaintBrief ?? "N/A", width, height),
                                                  tableCellText(
                                                      activity.date ?? "N/A",
                                                      width,
                                                      height),
                                                  tableCellText(
                                                      activity.time ?? "N/A",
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
                                                  // tableCellText(activity.customerMessage ?? "N/A", width, height),
                                                  TableCell(
                                                    child: Container(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Row(
                                                        children: [
                                                          Container(
                                                            width: width / 18,
                                                            height: height / 26,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: activity
                                                                          .customerStatus
                                                                          ?.trim()
                                                                          .toLowerCase() ==
                                                                      "pending"
                                                                  ? webBC8
                                                                  : webFC7,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          12),
                                                            ),
                                                            child: Center(
                                                              child:
                                                                  Text_Widget(
                                                                text: activity
                                                                        .customerStatus ??
                                                                    "N/A",
                                                                fontSize:
                                                                    width / 135,
                                                                color: Colors
                                                                    .black,
                                                                fontweight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(
                                                              width:
                                                                  8), // sizedBoxWT5 → horizontal spacing
                                                          // Status change dropdown - only show when assigned to Customer Care
                                                          if (activity.assignedTo == "Customer Care")
                                                            Consumer<
                                                                ActivityLogsProvider>(
                                                              builder: (context,
                                                                  activityProvider,
                                                                  child) {
                                                                return GestureDetector(
                                                                  onTap: () {},
                                                                  child: activityProvider
                                                                      .buildStatusChangeDialog(
                                                                    activity
                                                                        .otherCallStatus,
                                                                    activity.id,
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
                      const ActivityLogPaginationWidget(
                          callType: "NEW_CONNECTION"),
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

  String _getSafeListAsString(List<dynamic>? values) {
    if (values == null || values.isEmpty) {
      return 'N/A';
    }

    final filtered = values
        .where((e) =>
            e != null &&
            e.toString().trim().isNotEmpty &&
            e.toString().trim() != '-')
        .map((e) => e.toString().trim().toLowerCase())
        .toList();

    if (filtered.isEmpty) {
      return 'N/A';
    }

    return filtered.join(', ');
  }
}
