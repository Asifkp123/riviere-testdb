import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/activityLogsProvider.dart';
import '../../modalClass/modals.dart';

class ConsumptionHistoryLog extends StatelessWidget {
  const ConsumptionHistoryLog({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Column(
        children: [
          sizedBoxHT16,

          Container(
            height: height / 10,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
                color: whiteFFFF, borderRadius: BorderRadius.circular(30)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child:      InkWell(
                          onTap: () {
                            back(context);
                          },
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            color: grey4F4F,
                            size: 15,
                          )),),
                    const SizedBox(width: 10),
                    const Text_Widget(
                      text: "Consumption History",
                      fontSize: 14,
                      fontweight: FontWeight.w600,
                      color: black1111,
                    ),
                    const SizedBox(width: 10),
                    // const Column(
                    //   children: [
                    //     Text_Widget(
                    //       text: "Name",
                    //       fontSize: 14,
                    //       fontweight: FontWeight.w500,
                    //       color: Colors.black26,
                    //     ),Text_Widget(
                    //       text: "Customer",
                    //       fontSize: 14,
                    //       fontweight: FontWeight.w400,
                    //       color: black1111,
                    //     ),
                    //
                    //   ],
                    // ),
                    // const SizedBox(width: 10),
                    // const Column(
                    //   children: [
                    //     Text_Widget(
                    //       text: "Region",
                    //       fontSize: 14,
                    //       fontweight: FontWeight.w500,
                    //       color: Colors.grey,
                    //     ),Text_Widget(
                    //       text: "Customer",
                    //       fontSize: 14,
                    //       fontweight: FontWeight.w400,
                    //       color: Colors.black26,
                    //     )
                    //
                    //   ],
                    // ),
                    // const SizedBox(width: 10),
                    // Column(
                    //   children: [
                    //     Text_Widget(
                    //       text: "Route",
                    //       fontSize: 14,
                    //       fontweight: FontWeight.w500,
                    //       color: Colors.grey,
                    //     ),Text_Widget(
                    //       text: "Customer",
                    //       fontSize: 14,
                    //       fontweight: FontWeight.w400,
                    //       color: Colors.black45,
                    //     ),
                    //
                    //   ],
                    // ),
                    // const SizedBox(width: 10,),
                    // IconDropDown(),
                    const SizedBox(width: 10,),
                    Consumer<ActivityLogsProvider>(
                      builder: (context, provider, child) {
                        if (provider.dateRanges.isNotEmpty &&
                            !provider.dateRanges.contains(provider.selectedWeek)) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            provider.selectCusWeekDate(provider.dateRanges.first);
                          });
                        }
                        if (!["Select Month", "January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"]
                            .contains(provider.selectedMonth)) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            provider.selectMonth("Select Month");
                          });
                        }

                        return Row(
                          children: [
                            // Calendar Picker - same as your original code
                            Consumer<ActivityLogsProvider>(builder: (context, pendPro, child) {
                              return Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      showDialog(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          title: const Text(" Date "),
                                          content: SizedBox(
                                            height: 300,
                                            width: 300,
                                            child: SfDateRangePicker(
                                              selectionMode: DateRangePickerSelectionMode.range,
                                              onSelectionChanged: (args) {
                                                if (args.value is PickerDateRange) {
                                                  pendPro.setActivityAllDate(args);
                                                }
                                              },
                                              initialSelectedRange:
                                              PickerDateRange(pendPro.fromDate, pendPro.toDate),
                                            ),
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.pop(context),
                                              child: const Text("OK"),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                pendPro.setActivityAllDateClear();
                                              },
                                              child: const Text("Clear"),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                    child: Container(
                                      height: 35,
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Color(0xfff9B9B9B)),
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      child: Row(
                                        children: [
                                          const Icon(Icons.calendar_month, size: 16, color: Colors.black),
                                          const SizedBox(width: 5),
                                          Text(
                                            pendPro.fromDate != null && pendPro.toDate != null
                                                ? "${pendPro.fromDate!.day}/${pendPro.fromDate!.month}/${pendPro.fromDate!.year} - ${pendPro.toDate!.day}/${pendPro.toDate!.month}/${pendPro.toDate!.year}"
                                                : " Date ",
                                            style: TextStyle(fontSize: 14, color: Colors.black),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }),
                            sizedBoxWT10,

                            // Week Dropdown
                            // Container(
                            //   width: width / 9.3,
                            //   height: 35,
                            //   decoration: BoxDecoration(
                            //     color: Colors.white,
                            //     borderRadius: BorderRadius.circular(30),
                            //     border: Border.all(color: Color(0xfff9B9B9B)),
                            //   ),
                            //   child: Padding(
                            //     padding: const EdgeInsets.symmetric(horizontal: 10),
                            //     child: Center(
                            //       child: DropdownButtonHideUnderline(
                            //         child: DropdownButton2<dynamic>(
                            //           iconStyleData: IconStyleData(
                            //             icon: Icon(Icons.keyboard_arrow_down_outlined, color: cl000000, size: width / 123.42857),
                            //           ),
                            //           isExpanded: true,
                            //           items: provider.dateRanges.map((item) {
                            //             return DropdownMenuItem(
                            //               value: item,
                            //               child: Column(
                            //                 crossAxisAlignment: CrossAxisAlignment.start,
                            //                 children: [
                            //                   Text(item, style: TextStyle(fontSize: width / 125, color: cl000000)),
                            //                   const Divider(color: clF2F2F2, thickness: 1),
                            //                 ],
                            //               ),
                            //             );
                            //           }).toList(),
                            //           value: provider.dateRanges.contains(provider.selectedWeek)
                            //               ? provider.selectedWeek
                            //               : provider.dateRanges.isNotEmpty
                            //               ? provider.dateRanges.first
                            //               : null,
                            //           onChanged: (value) {
                            //             provider.selectCusWeekDate(value);
                            //             provider.weekClear();
                            //           },
                            //           buttonStyleData: ButtonStyleData(width: width / 8),
                            //           dropdownStyleData: DropdownStyleData(maxHeight: height / 3),
                            //           menuItemStyleData: MenuItemStyleData(height: height / 12),
                            //           selectedItemBuilder: (context) {
                            //             return provider.dateRanges.map((item) {
                            //               return Container(
                            //                 alignment: Alignment.centerLeft,
                            //                 child: Text(
                            //                   item,
                            //                   style: GoogleFonts.poppins(
                            //                     color: provider.selectedWeek == "Select Week" ? cl000000 : cl000000,
                            //                     fontWeight: FontWeight.w500,
                            //                     fontSize: width / 125,
                            //                   ),
                            //                 ),
                            //               );
                            //             }).toList();
                            //           },
                            //           onMenuStateChange: (isOpen) {},
                            //         ),
                            //       ),
                            //     ),
                            //   ),
                            // ),
                            // sizedBoxWT10,
                            //
                            // // Month Dropdown
                            // Container(
                            //   width: width / 9.3,
                            //   height: 35,
                            //   decoration: BoxDecoration(
                            //     color: Colors.white,
                            //     borderRadius: BorderRadius.circular(30),
                            //     border: Border.all(color: Color(0xfff9B9B9B)),
                            //   ),
                            //   child: Padding(
                            //     padding: const EdgeInsets.symmetric(horizontal: 10),
                            //     child: Center(
                            //       child: DropdownButtonHideUnderline(
                            //         child: DropdownButton2<dynamic>(
                            //           iconStyleData: IconStyleData(
                            //             icon: Icon(Icons.keyboard_arrow_down_outlined, color: cl000000, size: width / 120),
                            //           ),
                            //           isExpanded: true,
                            //           items: [
                            //             "Select Month",
                            //             "January",
                            //             "February",
                            //             "March",
                            //             "April",
                            //             "May",
                            //             "June",
                            //             "July",
                            //             "August",
                            //             "September",
                            //             "October",
                            //             "November",
                            //             "December"
                            //           ].map((item) {
                            //             return DropdownMenuItem(
                            //               value: item,
                            //               child: Column(
                            //                 crossAxisAlignment: CrossAxisAlignment.start,
                            //                 children: [
                            //                   Text(item, style: TextStyle(fontSize: width / 125, color: cl000000)),
                            //                   const Divider(color: clF2F2F2, thickness: 1),
                            //                 ],
                            //               ),
                            //             );
                            //           }).toList(),
                            //           value: [
                            //             "Select Month",
                            //             "January",
                            //             "February",
                            //             "March",
                            //             "April",
                            //             "May",
                            //             "June",
                            //             "July",
                            //             "August",
                            //             "September",
                            //             "October",
                            //             "November",
                            //             "December"
                            //           ].contains(provider.selectedMonth)
                            //               ? provider.selectedMonth
                            //               : "Select Month",
                            //           onChanged: (value) {
                            //             provider.selectMonth(value);
                            //             provider.monthClear();
                            //           },
                            //           buttonStyleData: ButtonStyleData(height: height / 5, width: width / 8),
                            //           dropdownStyleData: DropdownStyleData(maxHeight: height / 3),
                            //           menuItemStyleData: const MenuItemStyleData(),
                            //           selectedItemBuilder: (context) {
                            //             return [
                            //               "Select Month",
                            //               "January",
                            //               "February",
                            //               "March",
                            //               "April",
                            //               "May",
                            //               "June",
                            //               "July",
                            //               "August",
                            //               "September",
                            //               "October",
                            //               "November",
                            //               "December"
                            //             ].map((item) {
                            //               return Container(
                            //                 height: height / 18,
                            //                 alignment: Alignment.centerLeft,
                            //                 child: Text(
                            //                   item,
                            //                   style: GoogleFonts.poppins(
                            //                     color: provider.selectedMonth == "Select Month" ? cl000000 : cl000000,
                            //                     fontWeight: FontWeight.w500,
                            //                     fontSize: width / 125,
                            //                   ),
                            //                 ),
                            //               );
                            //             }).toList();
                            //           },
                            //           onMenuStateChange: (isOpen) {},
                            //         ),
                            //       ),
                            //     ),
                            //   ),
                            // ),
                            // sizedBoxWT10,
                          ],
                        );


                      },
                    ),
                  ],
                ),
                Consumer<ActivityLogsProvider>(
                    builder: (context, provider, child) {
                      return Row(children: [  ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        onPressed: () {
                          provider.applyInitalActivityLogs(provider.tabOptions[ provider. selectedTabIndex]['tab']);
                        },
                        child: Container(
                          width: width / 11.5,
                          height: 35,
                          decoration: BoxDecoration(
                            color: blue3F9D,
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                              BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                            ],
                          ),

                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.search, color: whiteFFFF, size: width / 50),
                              sizedBoxWT5,
                              Text_Widget(text: "Search", fontSize: width / 118, fontweight: wt500, color: Colors.white),
                            ],
                          ),
                        ),
                      ),
                        sizedBoxWT5,
                        // Reset Button
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          ),
                          onPressed: () {
                            provider.resetAndFetchActivityLogProvider(provider.tabOptions[ provider. selectedTabIndex]['tab']);
                          },
                          child: Container(
                            width: width / 40,
                            height: height / 17,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: blue3F9D,
                              boxShadow: [
                                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                              ],
                            ),
                            child: Icon(Icons.replay, color: whiteFFFF, size: width / 50),
                          ),
                        ),
                        sizedBoxWT20,
                        InkWell(
                          onTap: () {
                            print("Tapped Ticket");
                            provider.exportActivityReportToExcel(provider.tabOptions[ provider. selectedTabIndex]['tab']);
                          },
                          child: Container(
                            height: height / 17,
                            width:30,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: [
                                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset("assets/images/excel icon.png", scale: 4.5,color: Colors.black,),
                                // sizedBoxWT5,
                                // Text_Widget(text: "Download", fontSize: width / 108, fontweight: wt500, color: Colors.white),
                              ],
                            ),
                          ),
                        ),],);
                    }
                )
              ],
            ),
          ),
          sizedBoxHT16,
          Consumer<ActivityLogsProvider>(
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
                  //         provider.applyInitalActivityLogs("PHONEORDER");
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
                  //         provider.resetAndFetchActivityLogProvider("PHONEORDER");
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
                  //
                  //
                  // Consumer<ActivityLogsProvider>(
                  //   builder: (context, value, child) {
                  //     final deliveredCount = value.activityLogsList
                  //         .where((activity) => activity.phoneOrderDeliveryStatus != "PENDING" && activity.phoneOrderDeliveryStatus != "CANCELLED")
                  //         .length
                  //         .toString();
                  //     final pendingCount = value.activityLogsList
                  //         .where((activity) => activity.phoneOrderDeliveryStatus == "PENDING")
                  //         .length
                  //         .toString();
                  //     final cancelledCount = value.activityLogsList
                  //         .where((activity) => activity.phoneOrderDeliveryStatus == "CANCELLED")
                  //         .length
                  //         .toString();
                  //     return Row(
                  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       children: [
                  //         Container(
                  //           height: height / 12.5,
                  //           width: width / 5.8,
                  //           decoration: BoxDecoration(color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                  //           child: Padding(
                  //             padding: const EdgeInsets.all(5),
                  //             child: Column(
                  //               mainAxisAlignment: MainAxisAlignment.center,
                  //               crossAxisAlignment: CrossAxisAlignment.start,
                  //               children: [
                  //                 Text_Widget(text: "Total Orders", fontSize: width / 138, fontweight: FontWeight.w500),
                  //                 sizedBoxHT5,
                  //                 Text_Widget(
                  //                   text: value.activityLogsDocCount.toString(),
                  //                   fontSize: width / 98,
                  //                   fontweight: FontWeight.w700,
                  //                   color: blue3F9D,
                  //                 ),
                  //               ],
                  //             ),
                  //           ),
                  //         ),
                  //         sizedBoxWT5,
                  //         Container(
                  //           height: height / 12.5,
                  //           width: width / 5.8,
                  //           decoration: BoxDecoration(color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                  //           child: Padding(
                  //             padding: const EdgeInsets.all(5),
                  //             child: Column(
                  //               mainAxisAlignment: MainAxisAlignment.center,
                  //               crossAxisAlignment: CrossAxisAlignment.start,
                  //               children: [
                  //                 Text_Widget(text: "Delivered Orders", fontSize: width / 138, fontweight: FontWeight.w500),
                  //                 sizedBoxHT5,
                  //                 Text_Widget(
                  //                   text: deliveredCount,
                  //                   fontSize: width / 98,
                  //                   fontweight: FontWeight.w700,
                  //                   color: blue3F9D,
                  //                 ),
                  //               ],
                  //             ),
                  //           ),
                  //         ),
                  //         sizedBoxWT5,
                  //         Container(
                  //           height: height / 12.5,
                  //           width: width / 4.8,
                  //           decoration: BoxDecoration(color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                  //           child: Padding(
                  //             padding: const EdgeInsets.all(5),
                  //             child: Column(
                  //               mainAxisAlignment: MainAxisAlignment.center,
                  //               crossAxisAlignment: CrossAxisAlignment.start,
                  //               children: [
                  //                 Text_Widget(text: "Pending Orders", fontSize: width / 138, fontweight: FontWeight.w500),
                  //                 sizedBoxHT5,
                  //                 Text_Widget(
                  //                   text: pendingCount,
                  //                   fontSize: width / 98,
                  //                   fontweight: FontWeight.w700,
                  //                   color: blue3F9D,
                  //                 ),
                  //               ],
                  //             ),
                  //           ),
                  //         ),
                  //         sizedBoxWT5,
                  //         Container(
                  //           height: height / 12.5,
                  //           width: width / 5.8,
                  //           decoration: BoxDecoration(color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                  //           child: Padding(
                  //             padding: const EdgeInsets.all(5),
                  //             child: Column(
                  //               mainAxisAlignment: MainAxisAlignment.center,
                  //               crossAxisAlignment: CrossAxisAlignment.start,
                  //               children: [
                  //                 Text_Widget(text: "Cancelled Orders", fontSize: width / 138, fontweight: FontWeight.w500),
                  //                 sizedBoxHT5,
                  //                 Text_Widget(
                  //                   text: cancelledCount,
                  //                   fontSize: width / 98,
                  //                   fontweight: FontWeight.w700,
                  //                   color: blue3F9D,
                  //                 ),
                  //               ],
                  //             ),
                  //           ),
                  //         ),
                  //         sizedBoxWT5,
                  //         InkWell(
                  //           onTap: () {
                  //             value.exportActivityReportToExcel("PHONEORDER");
                  //           },
                  //           child: Container(
                  //             height: height / 12.5,
                  //             width: width / 8.5,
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
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: Colors.white),
                      child: Column(
                        children: [
                          Flexible(
                            fit: FlexFit.tight,
                            child: Consumer<ActivityLogsProvider>(
                              builder: (context, val, child) {
                                return SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(color: tableblue, borderRadius: BorderRadius.circular(8)),
                                        height: 54,
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              width: width / 19,
                                              child: Text("  SL.No", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                            ),
                                            // SizedBox(
                                            //   width: width / 8,
                                            //   child: Text("Region", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                            // ),
                                            // SizedBox(
                                            //   width: width / 9,
                                            //   child: Text("Route", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                            // ),
                                            SizedBox(
                                              width: width / 9,
                                              child: Text("Agent Name", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                            ),
                                            // SizedBox(
                                            //   width: width / 7,
                                            //   child: Text("Customer type", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                            // ),
                                            // SizedBox(
                                            //   width: width / 10,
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
                                            // SizedBox(
                                            //   width: width / 9,
                                            //   child: Text("Building Name", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                            // ),
                                            // SizedBox(
                                            //   width: width / 8,
                                            //   child: Text("Floor Number", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                            // ),
                                            // SizedBox(
                                            //   width: width / 9,
                                            //   child: Text("Room Number", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                            // ),
                                            SizedBox(
                                              width: width / 6,
                                              child: Text("Product", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                            ),
                                            SizedBox(
                                              width: width / 10,
                                              child: Text("Quantity", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                            ),
                                            // Accessories headers
                                            // ...val.accessoriesListNew.map((product) {
                                            //   return SizedBox(
                                            //     width: screenWidth / 9,
                                            //     child: Text(
                                            //       product.productName,
                                            //       style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: screenWidth / 120),
                                            //       overflow: TextOverflow.ellipsis,
                                            //     ),
                                            //   );
                                            // }).toList(),
                                            // // Pet Bottles headers
                                            // ...val.petBottlesListNew.map((product) {
                                            //   return SizedBox(
                                            //     width: screenWidth / 9,
                                            //     child: Text(
                                            //       product.productName,
                                            //       style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: screenWidth / 120),
                                            //       overflow: TextOverflow.ellipsis,
                                            //     ),
                                            //   );
                                            // }).toList(),
                                            // // Five Gallon headers
                                            // ...val.fiveGallonListNew.map((product) {
                                            //   return SizedBox(
                                            //     width: screenWidth / 9,
                                            //     child: Text(
                                            //       product.productName,
                                            //       style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: screenWidth / 120),
                                            //       overflow: TextOverflow.ellipsis,
                                            //     ),
                                            //   );
                                            // }).toList(),
                                            // Static headers
                                            SizedBox(
                                              width: width / 10,
                                              child: Text("Payment Type", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                            ),
                                            SizedBox(
                                              width: width / 10,
                                              child: Text("Urgent Order", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                            ),
                                            SizedBox(
                                              width: width / 10,
                                              child: Text("Date Of Order", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                            ),
                                            SizedBox(
                                              width: width / 10,
                                              child: Text("Time Of Order", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                            ),

                                            SizedBox(
                                              width: width / 10,
                                              child: Text("Assigned To", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                            ),
                                            SizedBox(
                                              width: width / 10,
                                              child: Text("Date Of Delivery", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                            ),
                                            SizedBox(
                                              width: width / 9,
                                              child: Text("Customer Message", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                            ),
                                            SizedBox(
                                              width: width / 9,
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  Text("Delivery Status", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                                  const SizedBox(width: 8),
                                                  Image.asset("assets/images/sort icon.png", scale: height / 125),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Flexible(
                                        fit: FlexFit.tight,
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.vertical,
                                          child: Consumer<ActivityLogsProvider>(
                                            builder: (context, tValue, _) {

                                              if (tValue.isLoadingFetchactivityLogs) {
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
                                              else if (tValue.activityLogsList.isEmpty) {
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
                                                    0: FixedColumnWidth(width / 19), // SL.No
                                                    // 1: FixedColumnWidth(width / 8), // Region
                                                    // 2: FixedColumnWidth(width / 9), // Route
                                                    1: FixedColumnWidth(width / 9), // Agent Name
                                                    // 4: FixedColumnWidth(width / 7), // Customer type
                                                    // 5: FixedColumnWidth(width / 10), // Customer Name
                                                    // 6: FixedColumnWidth(width / 9), // Customer ID
                                                    // 7: FixedColumnWidth(width / 9), // Mobile Number
                                                    // 8: FixedColumnWidth(width / 9.5), // Service Day
                                                    // 9: FixedColumnWidth(width / 9), // Building Name
                                                    // 10: FixedColumnWidth(width / 8), // Floor Number
                                                    // 11: FixedColumnWidth(width / 9), // Room Number
                                                    2: FixedColumnWidth(width / 6), // Product
                                                    3: FixedColumnWidth(width / 10), // Quantity
                                                    // Dynamic widths for Accessories products
                                                    // for (int i = 0; i < tValue.accessoriesListNew.length; i++)
                                                    //   14 + i: FixedColumnWidth(screenWidth / 9),
                                                    // // Dynamic widths for Pet Bottles products
                                                    // for (int i = 0; i < tValue.petBottlesListNew.length; i++)
                                                    //   14 + tValue.accessoriesListNew.length + i: FixedColumnWidth(screenWidth / 9),
                                                    // // Dynamic widths for Five Gallon products
                                                    // for (int i = 0; i < tValue.fiveGallonListNew.length; i++)
                                                    //   14 + tValue.accessoriesListNew.length + tValue.petBottlesListNew.length + i: FixedColumnWidth(screenWidth / 9),
                                                    ///
                                                    // Static widths for remaining columns
                                                    4 : FixedColumnWidth(width / 10), // Payment Type
                                                    5 : FixedColumnWidth(width / 10), // Urgent Order
                                                    6 : FixedColumnWidth(width / 10), // Date Of Order
                                                    7 : FixedColumnWidth(width / 10), // Time Of Order
                                                    8 : FixedColumnWidth(width / 10), // Assigned To
                                                    9 : FixedColumnWidth(width / 10), // Date Of Delivery
                                                    10 : FixedColumnWidth(width / 9), // Customer Message
                                                    11 : FixedColumnWidth(width / 9), // Delivery Status
                                                    // 14 + tValue.accessoriesListNew.length + tValue.petBottlesListNew.length + tValue.fiveGallonListNew.length: FixedColumnWidth(width / 10), // Payment Type
                                                    // 15 + tValue.accessoriesListNew.length + tValue.petBottlesListNew.length + tValue.fiveGallonListNew.length: FixedColumnWidth(width / 10), // Urgent Order
                                                    // 16 + tValue.accessoriesListNew.length + tValue.petBottlesListNew.length + tValue.fiveGallonListNew.length: FixedColumnWidth(width / 10), // Date Of Order
                                                    // 17 + tValue.accessoriesListNew.length + tValue.petBottlesListNew.length + tValue.fiveGallonListNew.length: FixedColumnWidth(width / 10), // Time Of Order
                                                    // 18 + tValue.accessoriesListNew.length + tValue.petBottlesListNew.length + tValue.fiveGallonListNew.length: FixedColumnWidth(width / 10), // Assigned To
                                                    // 19 + tValue.accessoriesListNew.length + tValue.petBottlesListNew.length + tValue.fiveGallonListNew.length: FixedColumnWidth(width / 10), // Date Of Delivery
                                                    // 20 + tValue.accessoriesListNew.length + tValue.petBottlesListNew.length + tValue.fiveGallonListNew.length: FixedColumnWidth(width / 10), // Customer Message
                                                    // 21 + tValue.accessoriesListNew.length + tValue.petBottlesListNew.length + tValue.fiveGallonListNew.length: FixedColumnWidth(width / 9), // Delivery Status
                                                  },
                                                  children: List.generate(tValue.activityLogsList.length, (index) {
                                                    var activity = tValue.activityLogsList[index];
                                                    Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                                    // Collect all products with non-zero quantities
                                                    List<Map<String, dynamic>> productsList = [];

                                                    // Accessories
                                                    for (var product in tValue.accessoriesListNew) {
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
                                                    for (var product in tValue.petBottlesListNew) {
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
                                                    for (var product in tValue.fiveGallonListNew) {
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
                                                    return TableRow(
                                                      decoration: BoxDecoration(color: colorRow),
                                                      children: [
                                                        tableCellText(('       ${activity.sl}').toString(), width, height, customHeight: height / 20),
                                                        // tableCellText(activity.customerRegion, width, height),
                                                        // tableCellText(activity.customerRoute, width, height),
                                                        tableCellText(activity.agentName, width, height),
                                                        // tableCellText(activity.customerCategory, width, height),
                                                        // tableCellText(activity.customerName, width, height),
                                                        // tableCellText(activity.customerId, width, height),
                                                        // tableCellText("${activity.customerPhoneNumber[0]}", width, height),
                                                        // tableCellText(activity.customerDeliveryDay, width, height),
                                                        // tableCellText(activity.customerBuildingName, width, height),
                                                        // tableCellText(activity.customerFloorNo, width, height),
                                                        // tableCellText(activity.customerRoomNo, width, height),
                                                        /// Products Column
                                                        TableCell(
                                                          child: Container(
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
                                                        ),
                                                        /// Quantity Column
                                                        TableCell(
                                                          child: Container(
                                                            width: width / 10,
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
                                                        ),
                                                        // Accessories quantities
                                                        // for (var product in tValue.accessoriesListNew)
                                                        //   tableCellText(
                                                        //         () {
                                                        //       var matchedProduct = activity.productModel.firstWhere(
                                                        //             (p) => p.productID == product.productId,
                                                        //         orElse: () => SelectedProduct(productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                                        //       );
                                                        //       return matchedProduct.quantity == 0 ? "-------" : matchedProduct.quantity.toString();
                                                        //     }(),
                                                        //     screenWidth,
                                                        //     screenHeight,
                                                        //   ),
                                                        // // Pet Bottles quantities
                                                        // for (var product in tValue.petBottlesListNew)
                                                        //   tableCellText(
                                                        //         () {
                                                        //       var matchedProduct = activity.productModel.firstWhere(
                                                        //             (p) => p.productID == product.productId,
                                                        //         orElse: () => SelectedProduct(productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                                        //       );
                                                        //       return matchedProduct.quantity == 0 ? "-------" : matchedProduct.quantity.toString();
                                                        //     }(),
                                                        //     screenWidth,
                                                        //     screenHeight,
                                                        //   ),
                                                        // // Five Gallon quantities
                                                        // for (var product in tValue.fiveGallonListNew)
                                                        //   tableCellText(
                                                        //         () {
                                                        //       var matchedProduct = activity.productModel.firstWhere(
                                                        //             (p) => p.productID == product.productId,
                                                        //         orElse: () => SelectedProduct(productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                                        //       );
                                                        //       return matchedProduct.quantity == 0 ? "-------" : matchedProduct.quantity.toString();
                                                        //     }(),
                                                        //     screenWidth,
                                                        //     screenHeight,
                                                        //   ),
                                                        tableCellText(activity.paymentType, width, height), // Payment Type
                                                        tableCellText(activity.urgentOrder == true ? "Urgent Order" : "---", width, height), // Urgent Order
                                                        tableCellText(activity.date, width, height), // Date Of Order
                                                        tableCellText(activity.time, width, height), // Time Of Order

                                                        tableCellText(activity.assignedTo, width, height), // Assigned To
                                                        tableCellText(activity.deliveryDate, width, height), // Date Of Delivery
                                                        tableCellText(activity.customerMessage.isEmpty ? "------" : activity.customerMessage, width, height), // Customer Message
                                                        TableCell(
                                                          child: Container(
                                                            alignment: Alignment.centerLeft,
                                                            height: height / 15,
                                                            child: Container(
                                                              width: width / 18,
                                                              height: height / 26,
                                                              decoration: BoxDecoration(
                                                                color:activity.phoneOrderDeliveryStatus=="PENDING" ?

                                                                webBC8:activity.phoneOrderDeliveryStatus=="CANCELLED"?webBC8:webFC7,
// webBC8 : webFC7,
                                                                borderRadius: BorderRadius.circular(12),
                                                              ),
                                                              child: Center(
                                                                child: Text_Widget(
                                                                  text: activity.phoneOrderDeliveryStatus=="PENDING"?"Pending":
                                                                  activity.phoneOrderDeliveryStatus=="CANCELLED"?"Cancelled":"Delivered",
                                                                  fontSize: width / 135,
                                                                  color: Colors.black,
                                                                  fontweight: FontWeight.w500,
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
                          // const ActivityLogPaginationWidget(callType: "PHONEORDER"),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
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
          style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
        ),
      ),
    );
  }
  String formatDate(DateTime? date) {
    return date != null ? "${date.day}/${date.month}/${date.year}" : "From Date";
  }
}
