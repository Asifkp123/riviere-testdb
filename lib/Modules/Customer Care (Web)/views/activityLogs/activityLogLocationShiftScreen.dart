import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/activityLogsProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/ShiftCustomer_showDialogue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activityLogs/widgets/activityLogPaginationWidget.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';

class ActivityLogLocationShiftScreen extends StatelessWidget {
  ActivityLogLocationShiftScreen({super.key});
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
              //           border: Border.all(color: Colors.grey),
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
              //           border: Border.all(color: Colors.grey),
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
              //         border: Border.all(color: Colors.grey),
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
              //         border: Border.all(color: Colors.grey),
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
              //     sizedBoxWT5,
              //     // Region and Route Dropdowns
              //     Row(
              //       children: [
              //         sizedBoxWT5,
              //         buildDropdownField(
              //           'Select region',
              //           provider.regionModelList.map((e) => e.regionName).toList(),
              //           provider.selectedPendingTaskRegion,
              //               (value) {
              //             provider.selectedPendingTaskRegion.value = value;
              //             WidgetsBinding.instance.addPostFrameCallback((_) {
              //               provider.fetchRoutesByRegion(value!);
              //             });
              //             print("Selected status: $value");
              //           },
              //           width / 9.3,
              //           height / 17,
              //           baseIconSize,
              //           baseFontSize,
              //         ),
              //         sizedBoxWT5,
              //         buildDropdownField(
              //           'Select Route',
              //           provider.routeList,
              //           provider.selectedPendingTaskRoute,
              //               (value) {
              //             provider.selectedPendingTaskRoute.value = value;
              //             print("Selected status: $value");
              //           },
              //           width / 9.3,
              //           height / 17,
              //           baseIconSize,
              //           baseFontSize,
              //         ),
              //       ],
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
              //         provider.applyInitalActivityLogs("SHIFT_LOCATION");
              //       },
              //       child: Container(
              //         width: width / 11.5,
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
              //             Text_Widget(text: "Search", fontSize: width / 118, fontweight: wt500, color: Colors.white),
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
              //         provider.resetAndFetchActivityLogProvider("SHIFT_LOCATION");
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
              //         val.activityLogsList.where((activity) => activity.customerStatus.trim().toLowerCase() == "verified").length;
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
              //                 Text_Widget(text: "Total", fontSize: width / 138, fontweight: FontWeight.w500),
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
              //             val.exportActivityReportToExcel("SHIFT_LOCATION");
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
              //                 Text_Widget(text: "Download", fontSize: width / 108, fontweight: wt500, color: Colors.white),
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
                                      width: width / 8,
                                      child: Text("Agent Name",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    // SizedBox(
                                    //   width: width / 9,
                                    //   child: Text("Customer type", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    // SizedBox(
                                    //   width: width / 9,
                                    //   child: Text("Customer Name", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    // SizedBox(
                                    //   width: width / 7,
                                    //   child: Text("Customer ID", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    // SizedBox(
                                    //   width: width / 10,
                                    //   child: Text("Mobile Number", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    // SizedBox(
                                    //   width: width / 9,
                                    //   child: Text("Service Day", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    // SizedBox(
                                    //   width: width / 9,
                                    //   child: Text("DSR Bottles", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    // SizedBox(
                                    //   width: width / 9.5,
                                    //   child: Text("Previous Region", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    // SizedBox(
                                    //   width: width / 9.5,
                                    //   child: Text("Previous Route", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    // SizedBox(
                                    //   width: width / 9,
                                    //   child: Text("Previous Building", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    // SizedBox(
                                    //   width: width / 8,
                                    //   child: Text("Previous Floor", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    // SizedBox(
                                    //   width: width / 9,
                                    //   child: Text("Previous Room", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                    // ),
                                    SizedBox(
                                      width: width / 10,
                                      child: Text("Date",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 10,
                                      child: Text("Time",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 8.5,
                                      child: Text("Shifted Region",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 9,
                                      child: Text("Shifted Route",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    // SizedBox(
                                    //   width: width / 8,
                                    //   child: Text("Address",
                                    //       style: GoogleFonts.poppins(
                                    //           color: Colors.black,
                                    //           fontWeight: FontWeight.w500,
                                    //           fontSize: width / 120)),
                                    // ),
                                    SizedBox(
                                      width: width / 10,
                                      child: Text("Location",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 9,
                                      child: Text("Shifted Building",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 9,
                                      child: Text("Shifted Floor",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 9,
                                      child: Text("Shifted Room",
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
                                    SizedBox(
                                      width: width / 9,
                                      child: Text("Customer Message",
                                          style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120)),
                                    ),
                                    SizedBox(
                                      width: width / 9,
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
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.vertical,
                                  controller: verticalScrollCT,
                                  child: Consumer<ActivityLogsProvider>(
                                    builder: (context, tval, _) {
                                      if (tval.isLoadingFetchactivityLogs) {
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
                                      } else if (tval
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
                                                width / 8), // Agent Name
                                            // 2: FixedColumnWidth(width / 9), // Customer type
                                            // 3: FixedColumnWidth(width / 9), // Customer Name
                                            // 4: FixedColumnWidth(width / 7), // Customer ID
                                            // 5: FixedColumnWidth(width / 10), // Mobile Number
                                            // 6: FixedColumnWidth(width / 9), // Service Day
                                            // 7: FixedColumnWidth(width / 9), // DSR Bottles
                                            // 8: FixedColumnWidth(width / 9.5), // Previous Region
                                            // 9: FixedColumnWidth(width / 9.5), // Previous Route
                                            // 10: FixedColumnWidth(width / 9), // Previous Building
                                            // 11: FixedColumnWidth(width / 8), // Previous Floor
                                            // 12: FixedColumnWidth(width / 9), // Previous Room
                                            2: FixedColumnWidth(
                                                width / 10), // Date
                                            3: FixedColumnWidth(
                                                width / 10), // Time
                                            4: FixedColumnWidth(
                                                width / 8.5), // Shifted Region
                                            5: FixedColumnWidth(
                                                width / 9), // Shifted Route
                                            // 6: FixedColumnWidth(
                                            //     width / 8), // Address
                                            6: FixedColumnWidth(
                                                width / 10), // Location
                                            7: FixedColumnWidth(
                                                width / 9), // Shifted Building
                                            8: FixedColumnWidth(
                                                width / 9), // Shifted Floor
                                            9: FixedColumnWidth(
                                                width / 9), // Shifted Room
                                            10: FixedColumnWidth(
                                                width / 10), // Assigned To
                                            11: FixedColumnWidth(
                                                width / 9), // Customer Message
                                            12: FixedColumnWidth(
                                                width / 9), // Status
                                          },
                                          children: List.generate(
                                              tval.activityLogsList.length,
                                              (index) {
                                            var activity =
                                                tval.activityLogsList[index];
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
                                                    customHeight: height / 15),
                                                tableCellText(
                                                    activity.agentName,
                                                    width,
                                                    height),
                                                // tableCellText(activity.customerCategory, width, height),
                                                // tableCellText(activity.customerName, width, height),
                                                // tableCellText(activity.customerId, width, height),
                                                // tableCellText("${activity.customerPhoneNumber[0]}", width, height),
                                                // tableCellText(activity.deliveryDay, width, height),
                                                // tableCellText(activity.dsrShift, width, height),
                                                // tableCellText(activity.customerRegion, width, height),
                                                // tableCellText(activity.customerRoute, width, height),
                                                // tableCellText(activity.customerBuildingName, width, height),
                                                // tableCellText(activity.customerFloorNo, width, height),
                                                // tableCellText(activity.customerRoomNo, width, height),
                                                tableCellText(
                                                    activity.shiftedDate,
                                                    width,
                                                    height),
                                                tableCellText(activity.time,
                                                    width, height),
                                                tableCellText(
                                                    activity.shiftedRegion,
                                                    width,
                                                    height),
                                                tableCellText(
                                                    activity.shiftedRoute,
                                                    width,
                                                    height),
                                                // tableCellText(
                                                //     activity.shiftedStreet
                                                //                 .isNotEmpty &&
                                                //             activity.shiftedStreet !=
                                                //                 '-'
                                                //         ? "${activity.shiftedStreet}, ${activity.shiftedLandmark}"
                                                //         : activity
                                                //             .shiftedLandmark,
                                                //     width,
                                                //     height),
                                                tableCellText(
                                                    activity.shiftingLocation,
                                                    width,
                                                    height),
                                                // tableCellText(convertToDMS(activity.shiftedLocLat, activity.shiftedLocLong), width, height),
                                                tableCellText(
                                                    activity
                                                        .shiftedBuildingName,
                                                    width,
                                                    height),
                                                tableCellText(
                                                    activity.shiftedFloor,
                                                    width,
                                                    height),
                                                tableCellText(
                                                    activity.shiftedRoomNo,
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
                                                tableCellText(
                                                    activity.customerMessage,
                                                    width,
                                                    height),
                                                // TableCell(
                                                //   child: InkWell(
                                                //     onTap: () async {
                                                //       print("Tapped shift location: ${activity.id}, Customer ID: ${activity.customerId}");
                                                //       tval.isEditing = true;
                                                //       var customers = await tval.fetchCustomerDetails(activity.customerPhoneNumber);
                                                //       if (customers != null && tval.customerDetails != null) {
                                                //         String? region = customers.first['REGION'];
                                                //         showDialog(
                                                //           context: context,
                                                //           builder: (BuildContext context) {
                                                //             return ShiftCustomer_showDialogue(
                                                //               cusID: activity.customerId,
                                                //               docId: activity.id,
                                                //               isEditing: true,
                                                //               region: region!,
                                                //             );
                                                //           },
                                                //         );
                                                //         tval.updateShiftLocation(activity);
                                                //       }
                                                //     },
                                                //     child: Container(
                                                //       alignment: Alignment.centerLeft,
                                                //       height: height / 15,
                                                //       child: Container(
                                                //         width: width / 18,
                                                //         height: height / 26,
                                                //         decoration: BoxDecoration(
                                                //           color: Colors.blueAccent,
                                                //           borderRadius: BorderRadius.circular(8),
                                                //         ),
                                                //         child: Center(
                                                //           child: Text_Widget(text: "Edit", fontSize: width / 135, color: Colors.white),
                                                //         ),
                                                //       ),
                                                //     ),
                                                //   ),
                                                // ),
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
                                                        children: [
                                                          // Existing status badge
                                                          Container(
                                                            width: width / 18,
                                                            height: height / 26,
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
                                                                    width / 135,
                                                                color: Colors
                                                                    .black,
                                                                fontweight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                            ),
                                                          ),
                                                          sizedBoxWT5,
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
                            ],
                          ),
                        ),
                      ),
                      const ActivityLogPaginationWidget(
                          callType: "SHIFT_LOCATION"),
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

  String convertToDMS(double lat, double lon) {
    String latitude = _convert(lat, isLat: true);
    String longitude = _convert(lon, isLat: false);
    return "$latitude $longitude";
  }

  String _convert(double decimalDegree, {required bool isLat}) {
    final direction = isLat
        ? (decimalDegree >= 0 ? 'N' : 'S')
        : (decimalDegree >= 0 ? 'E' : 'W');

    double absValue = decimalDegree.abs();

    int degrees = absValue.floor();
    double minutesFull = (absValue - degrees) * 60;
    int minutes = minutesFull.floor();
    double seconds = (minutesFull - minutes) * 60;

    // Format with 1 decimal place for seconds
    return "$degrees°${minutes.toString().padLeft(2, '0')}'${seconds.toStringAsFixed(1).padLeft(4, '0')}$direction";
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
