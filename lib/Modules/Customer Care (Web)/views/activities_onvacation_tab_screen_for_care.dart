import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/widgets/count_card.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Branch Manager (web)/views/Store/Store Operators/Widget/AddStoreOperators.dart';
import '../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../Widgets/paginationForCustomerCare/paginationForCustomerCare.dart';
import 'PendingTasksForCustomerCare/pending_task_location_task_widget.dart';

class ActivitiesOnvacationTabScreenForCare extends StatelessWidget {
  ActivitiesOnvacationTabScreenForCare({super.key});
  final selectedRouteNotifier = ValueNotifier<String?>(null);
  ScrollController verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Consumer<CustomerCareWebMainProvider>(
        builder: (context, provider, child) {
          // Defer state updates for dropdowns to avoid build phase issues
          // if (provider.dateRanges.isNotEmpty &&
          //     !provider.dateRanges.contains(provider.selectedWeek)) {
          //   WidgetsBinding.instance.addPostFrameCallback((_) {
          //     provider.selectCusWeekDate(provider.dateRanges.first);
          //   });
          // }
          // if (![
          //   "Select Month",
          //   "January",
          //   "February",
          //   "March",
          //   "April",
          //   "May",
          //   "June",
          //   "July",
          //   "August",
          //   "September",
          //   "October",
          //   "November",
          //   "December"
          // ].contains(provider.selectedActivityMonth)) {
          //   WidgetsBinding.instance.addPostFrameCallback((_) {
          //     provider.selectMonth("Select Month");
          //   });
          // }

          return Column(
            children: [
              // Row(
              //   children: [
              //     Container(
              //       width: width / 5.5,
              //       height: height / 17,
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
              //         controller: provider.activitySearchController,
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
              //                 icon: Icon(
              //                   Icons.keyboard_arrow_down_outlined,
              //                   color: cl000000,
              //                   size: width / 123.42857,
              //                 ),
              //               ),
              //               isExpanded: true,
              //               items: provider.dateRanges.map((item) {
              //                 return DropdownMenuItem(
              //                   value: item,
              //                   child: Column(
              //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //                     crossAxisAlignment: CrossAxisAlignment.start,
              //                     children: [
              //                       Text(
              //                         item,
              //                         style: TextStyle(
              //                           fontSize: width / 125,
              //                           color: cl000000,
              //                         ),
              //                       ),
              //                       const Divider(
              //                         color: clF2F2F2,
              //                         thickness: 1,
              //                       ),
              //                     ],
              //                   ),
              //                 );
              //               }).toList(),
              //               value: provider.selectedWeek,
              //               onChanged: (value) {
              //                 provider.selectCusWeekDate(value);
              //                 provider.weekClear();
              //               },
              //               buttonStyleData: ButtonStyleData(
              //                 width: width / 8,
              //               ),
              //               dropdownStyleData: DropdownStyleData(
              //                 maxHeight: height / 3,
              //               ),
              //               menuItemStyleData: MenuItemStyleData(
              //                 height: height / 12,
              //               ),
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
              //                 icon: Icon(
              //                   Icons.keyboard_arrow_down_outlined,
              //                   color: cl000000,
              //                   size: width / 120,
              //                 ),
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
              //                       Text(
              //                         item,
              //                         style: TextStyle(
              //                           fontSize: width / 125,
              //                           color: cl000000,
              //                         ),
              //                       ),
              //                       const Divider(
              //                         color: clF2F2F2,
              //                         thickness: 1,
              //                       ),
              //                     ],
              //                   ),
              //                 );
              //               }).toList(),
              //               value: provider.selectedActivityMonth,
              //               onChanged: (value) {
              //                 provider.selectMonth(value);
              //                 provider.monthClear();
              //               },
              //               buttonStyleData: ButtonStyleData(
              //                 height: height / 5,
              //                 width: width / 8,
              //               ),
              //               dropdownStyleData: DropdownStyleData(
              //                 maxHeight: height / 3,
              //               ),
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
              //                         color: provider.selectedActivityMonth == "Select Month" ? clB4B4B4 : cl000000,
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
              //     buildDropdownField(
              //       'Select region',
              //       provider.activityRegionList.map((e) => e.regionName).toList(),
              //       provider.selectedActivityRegion,
              //           (value) {
              //         provider.selectedActivityRegionn = value;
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
              //     buildDropdownField(
              //       'Select Route',
              //       provider.routeList,
              //       provider.selectedActivityRoute,
              //           (value) {
              //         provider.selectedActivityRoutee = value;
              //         print("Selected status: $value");
              //       },
              //       width / 9.3,
              //       height / 17,
              //       baseIconSize,
              //       baseFontSize,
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
              //         provider.fetchInitalActivitySearch("MARK VACATION");
              //       },
              //       child: Container(
              //         width: width / 10.5,
              //         height: height / 17,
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
              //             Icon(Icons.search, color: whiteFFFF, size: width / 50),
              //             sizedBoxWT5,
              //             Text_Widget(
              //               text: "Search",
              //               fontSize: width / 118,
              //               fontweight: wt500,
              //               color: Colors.white,
              //             ),
              //           ],
              //         ),
              //       ),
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
              //         provider.resetAndFetchActivities("MARK VACATION");
              //       },
              //       child: Container(
              //         width: width / 38,
              //         height: height / 17,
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
              //         child: Icon(Icons.replay, color: whiteFFFF, size: width / 50),
              //       ),
              //     ),
              //   ],
              // ),
              sizedBoxHT8,
              Consumer<CustomerCareWebMainProvider>(
                builder: (context, val, child) {
                  return
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CountCard(
                          title: "Customer On Vacation",
                          // value: provider.activityList.length.toString(),
                          value: val.activityDocCount.toString(),
                        ),
                        InkWell(
                          onTap: () {
                            val.exportActivityReportToExcel("MARK VACATION");
                          },
                          child: Container(
                            height: height / 16.5,
                            width: width / 7.5,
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
                                Image.asset("assets/images/excel icon.png", scale: 4.5),
                                sizedBoxWT5,
                                Text_Widget(
                                  text: "Download",
                                  fontSize: width / 108,
                                  fontweight: wt500,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  //   Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     Container(
                  //       height: height / 12.5,
                  //       // width: width / 3.8,
                  //       width: width /1.2,
                  //       decoration: BoxDecoration(color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                  //       child: Padding(
                  //         padding: const EdgeInsets.all(5),
                  //         child: Column(
                  //           mainAxisAlignment: MainAxisAlignment.center,
                  //           crossAxisAlignment: CrossAxisAlignment.start,
                  //           children: [
                  //             Text_Widget(text: "Customer On Vacation", fontSize: width / 138, fontweight: FontWeight.w500),
                  //             sizedBoxHT5,
                  //             Text_Widget(text: val.activityDocCount.toString(), fontSize: width / 98, fontweight: FontWeight.w700, color: blue3F9D),
                  //           ],
                  //         ),
                  //       ),
                  //     ),
                  //     sizedBoxWT5,
                  //     InkWell(
                  //       onTap: () {
                  //         val.exportActivityReportToExcel("MARK VACATION");
                  //       },
                  //       child: Container(
                  //         height: height / 12.5,
                  //         width: width / 7.5,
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
                  //             Image.asset("assets/images/excel icon.png", scale: 4.5),
                  //             sizedBoxWT5,
                  //             Text_Widget(
                  //               text: "Download",
                  //               fontSize: width / 108,
                  //               fontweight: wt500,
                  //               color: Colors.white,
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // );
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
                      Flexible(
                        fit: FlexFit.tight,
                        child: Consumer<CustomerCareWebMainProvider>(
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
                                            " SL.No",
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
                                            "Region",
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
                                            "Customer Type",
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
                                          width: width / 9,
                                          child: Text(
                                            "Vacation Start Date",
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
                                            "Vacation End Date",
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
                                            "Next Delivery Date",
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
                                            "Message",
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
                                      ],
                                    ),
                                  ),
                                  Flexible(
                                    fit: FlexFit.tight,
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.vertical,
                                      child: Consumer<CustomerCareWebMainProvider>(
                                        builder: (context, tValue, _) {
                                          if (tValue.isLoadingFetchActivity) {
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
                                          else if (tValue.activityList.isEmpty) {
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
                                          } else { return Table(
                                            columnWidths: {
                                              0: FixedColumnWidth(width / 19),
                                              1: FixedColumnWidth(width / 10),
                                              2: FixedColumnWidth(width / 10),
                                              3: FixedColumnWidth(width / 9),
                                              4: FixedColumnWidth(width / 7),
                                              5: FixedColumnWidth(width / 7),
                                              6: FixedColumnWidth(width / 9),
                                              7: FixedColumnWidth(width / 9),
                                              8: FixedColumnWidth(width / 9.5),
                                              9: FixedColumnWidth(width / 9.5),
                                              10: FixedColumnWidth(width / 9),
                                              11: FixedColumnWidth(width / 9),
                                              12: FixedColumnWidth(width / 9),
                                              13: FixedColumnWidth(width / 9),
                                              14: FixedColumnWidth(width / 9),
                                              15: FixedColumnWidth(width / 10),
                                            },
                                            children: List.generate(tValue.activityList.length, (index) {
                                              var activity = tValue.activityList[index];
                                              Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                              return TableRow(
                                                decoration: BoxDecoration(
                                                  color: colorRow,
                                                ),
                                                children: [
                                                  tableCellText("    "+(activity.sl).toString(), width, height, customHeight: height / 20),
                                                  tableCellText(activity.customerRegion, width, height),
                                                  tableCellText(activity.customerRoute, width, height),
                                                  tableCellText(activity.agentName, width, height),
                                                  tableCellText(activity.customerCategory, width, height),
                                                  tableCellText(activity.customerName, width, height),
                                                  tableCellText(activity.customerId, width, height),
                                                  tableCellText("${activity.customerPhoneNumber[0]}", width, height),
                                                  tableCellText(activity.deliveryDay, width, height),
                                                  tableCellText(activity.date, width, height),
                                                  tableCellText(activity.time, width, height),
                                                  tableCellText(activity.vacationFromDate, width, height),
                                                  tableCellText(activity.vacationToDate, width, height),
                                                  tableCellText(activity.customerNextDeliveryDate, width, height),
                                                  tableCellText(activity.customerMessage, width, height),
                                                  TableCell(
                                                    child: InkWell(
                                                      onTap: () {
                                                        showVacationDialog(
                                                          context,
                                                          activity.id,
                                                          activity.customerMessage,
                                                          activity.vacationFromDate,
                                                          activity.vacationToDate,
                                                          activity.customerNextDeliveryDate,
                                                        );
                                                      },
                                                      child: Container(
                                                        alignment: Alignment.centerLeft,
                                                        height: height / 15,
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
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: PaginationWidget(callType: "MARK VACATION"),
                      ),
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

  Widget tableCellText(String text, double width, double height, {double? customHeight}) {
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

  String formatDate(DateTime? date) {
    return date != null ? "${date.day}/${date.month}/${date.year}" : "Select Date";
  }

  void showVacationDialog(
      BuildContext context,
      String customerId,
      String message,
      String fromDate,
      String toDate,
      String nextDeliveryDate,
      ) {
    TextEditingController messageController = TextEditingController(text: message);

    // Safely parse dates with try-catch to handle empty or invalid formats
    DateTime? selectedFromDate;
    DateTime? selectedToDate;
    DateTime? selectedNextDeliveryDate;

    try {
      selectedFromDate = fromDate.isNotEmpty ? DateFormat("dd-MM-yyyy").parse(fromDate) : DateTime.now();
    } catch (e) {
      selectedFromDate = DateTime.now();
    }

    try {
      selectedToDate = toDate.isNotEmpty ? DateFormat("dd-MM-yyyy").parse(toDate) : DateTime.now();
    } catch (e) {
      selectedToDate = DateTime.now();
    }

    try {
      selectedNextDeliveryDate = nextDeliveryDate.isNotEmpty ? DateFormat("dd-MM-yyyy").parse(nextDeliveryDate) : DateTime.now();
    } catch (e) {
      selectedNextDeliveryDate = DateTime.now();
    }

    showDialog(
      context: context,
      builder: (context) {
        return Consumer<CustomerCareWebMainProvider>(
          builder: (context, provider, child) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: StatefulBuilder(
                builder: (context, setState) {
                  return Container(
                    padding: EdgeInsets.all(20),
                    width: 550,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text_Widget(text: "Mark Vacation", fontSize: 18, fontweight: FontWeight.w600),
                        SizedBox(height: 15),
                        TextField(
                          controller: messageController,
                          decoration: InputDecoration(
                            hintText: "Customer Message",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.grey, width: 2),
                            ),
                          ),
                          maxLines: 2,
                        ),
                        SizedBox(height: 15),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  Text(
                                    "Vacation Start Date",
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(height: 5),
                                  GestureDetector(
                                    onTap: () async {
                                      DateTime? picked = await showDatePicker(
                                        context: context,
                                        initialDate: selectedFromDate ?? DateTime.now(),
                                        firstDate: DateTime(2000),
                                        lastDate: DateTime(2100),
                                      );
                                      if (picked != null) {
                                        setState(() {
                                          selectedFromDate = picked;
                                        });
                                      }
                                    },
                                    child: Container(
                                      height: 45,
                                      padding: EdgeInsets.symmetric(horizontal: 10),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(color: Colors.grey),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text_Widget(
                                            text: selectedFromDate != null
                                                ? DateFormat("dd-MM-yyyy").format(selectedFromDate!)
                                                : "From Date",
                                            fontSize: 12,
                                          ),
                                          Icon(Icons.calendar_month, color: violet3F9D),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Vacation End Date",
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(height: 5),
                                  GestureDetector(
                                    onTap: () async {
                                      DateTime? picked = await showDatePicker(
                                        context: context,
                                        initialDate: selectedToDate ?? DateTime.now(),
                                        firstDate: DateTime(2000),
                                        lastDate: DateTime(2100),
                                      );
                                      if (picked != null) {
                                        setState(() {
                                          selectedToDate = picked;
                                          if(selectedToDate!.isAfter(selectedNextDeliveryDate!)){
                                            selectedNextDeliveryDate = null;
                                          }
                                        });
                                      }
                                    },
                                    child: Container(
                                      height: 45,
                                      padding: EdgeInsets.symmetric(horizontal: 10),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(color: Colors.grey),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text_Widget(
                                            text: selectedToDate != null
                                                ? DateFormat("dd-MM-yyyy").format(selectedToDate!)
                                                : "To Date",
                                            fontSize: 12,
                                          ),
                                          Icon(Icons.calendar_month, color: violet3F9D),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Next Delivery Date",
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(height: 5),
                                  GestureDetector(
                                    onTap: () async {
                                      DateTime? picked = await showDatePicker(
                                        context: context,
                                        // initialDate: selectedNextDeliveryDate ?? DateTime.now(),
                                        // firstDate: DateTime(2000),
                                        initialDate: selectedNextDeliveryDate ?? selectedToDate!.add(const Duration(days: 1)) ?? DateTime.now(),
                                        firstDate: selectedToDate!.add(const Duration(days: 1))  ?? DateTime.now(),
                                        lastDate: DateTime(2100),
                                      );
                                      if (picked != null) {
                                        setState(() {
                                          selectedNextDeliveryDate = picked;
                                        });
                                      }
                                    },
                                    child: Container(
                                      height: 45,
                                      padding: EdgeInsets.symmetric(horizontal: 10),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(color: Colors.grey),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text_Widget(
                                            text: selectedNextDeliveryDate != null
                                                ? DateFormat("dd-MM-yyyy").format(selectedNextDeliveryDate!)
                                                : "Next Delivery Date",
                                            fontSize: 12,
                                          ),
                                          Icon(Icons.calendar_month, color: violet3F9D),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            SecondaryButton_Widget(
                              text: "Cancel",
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                            PrimaryButton_Widget_Branch(
                              text: "Submit",
                              onPressed: () async {
                                print("sddsddd+$customerId");
                                if (selectedFromDate != null && selectedToDate != null && selectedNextDeliveryDate != null) {
                                  await provider.updateVacationDetails(
                                    customerId,
                                    messageController.text,
                                    DateFormat("dd-MM-yyyy").format(selectedFromDate!),
                                    DateFormat("dd-MM-yyyy").format(selectedToDate!),
                                    DateFormat("dd-MM-yyyy").format(selectedNextDeliveryDate!),
                                    "MARK VACATION",
                                    context,
                                  );
                                  Navigator.pop(context);
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text("Please select all dates")),
                                  );
                                }
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}