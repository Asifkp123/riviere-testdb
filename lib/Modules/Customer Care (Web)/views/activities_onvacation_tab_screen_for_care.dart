import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import 'PendingTasksForCustomerCare/pending_task_location_task_widget.dart';

class ActivitiesOnvacationTabScreenForCare extends StatelessWidget {
   ActivitiesOnvacationTabScreenForCare({super.key});
   final selectedRouteNotifier = ValueNotifier<String?>(null);
   ScrollController verticalScrollCT= ScrollController();
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Consumer<CustomerCareWebMainProvider>(
        builder: (context1,provider,child) {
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
              //     Consumer<MainProvider>(
              //         builder: (context,value,child) {
              //         return ElevatedButton(
              //           style: ElevatedButton.styleFrom(
              //             elevation: 0,
              //             padding: EdgeInsets.zero,
              //             shape: RoundedRectangleBorder(
              //               borderRadius: BorderRadius.circular(30),
              //             ),
              //           ),
              //           onPressed: () {
              //             value.selectCusFromDate(context);
              //           },
              //           child: Container(
              //             width: width/9.3,
              //             height: height/17,
              //             decoration: BoxDecoration(
              //               color: Colors.white,
              //               borderRadius: BorderRadius.circular(30),
              //               border: Border.all(color: Color(0xFF9B9B9B)),
              //               boxShadow: [
              //                 BoxShadow(
              //                   color: Colors.black.withOpacity(0.1),
              //                   blurRadius: 4,
              //                   offset: const Offset(0, 2),
              //                 ),
              //                 BoxShadow(
              //                   color: Colors.black.withOpacity(0.2),
              //                   blurRadius: 6,
              //                   spreadRadius: -0.25,
              //                   offset: const Offset(0, 4),
              //                 ),
              //               ],
              //             ),
              //             child: Row(
              //               mainAxisAlignment: MainAxisAlignment.center,
              //               children:  [
              //                 Icon(Icons.calendar_month_outlined, color: Colors.black, size: width/70),
              //                 SizedBox(width: 8),
              //                 Text_Widget(text: "From Date", fontSize: width/118,fontweight: FontWeight.w500,)
              //               ],
              //             ),
              //           ),
              //         );
              //       }
              //     ),
              //     sizedBoxWT5,
              //     Consumer<MainProvider>(
              //         builder: (context,value,child) {
              //         return ElevatedButton(
              //           style: ElevatedButton.styleFrom(
              //             elevation: 0,
              //             padding: EdgeInsets.zero,
              //             shape: RoundedRectangleBorder(
              //               borderRadius: BorderRadius.circular(30),
              //             ),
              //           ),
              //           onPressed: () {
              //             value.selectCusToDate(context);
              //           },
              //           child: Container(
              //             width: width/9.3,
              //             height: height/17,
              //             decoration: BoxDecoration(
              //               color: Colors.white,
              //               borderRadius: BorderRadius.circular(30),
              //               border: Border.all(color: Color(0xFF9B9B9B)),
              //               boxShadow: [
              //                 BoxShadow(
              //                   color: Colors.black.withOpacity(0.1),
              //                   blurRadius: 4,
              //                   offset: const Offset(0, 2),
              //                 ),
              //                 BoxShadow(
              //                   color: Colors.black.withOpacity(0.2),
              //                   blurRadius: 6,
              //                   spreadRadius: -0.25,
              //                   offset: const Offset(0, 4),
              //                 ),
              //               ],
              //             ),
              //             child: Row(
              //               mainAxisAlignment: MainAxisAlignment.center,
              //               children:  [
              //                 Icon(Icons.calendar_month_outlined, color: Colors.black, size: width/70),
              //                 SizedBox(width: 8),
              //                 Text_Widget(text: "To Date", fontSize: width/118,fontweight: FontWeight.w500,)
              //               ],
              //             ),
              //           ),
              //         );
              //       }
              //     ),
              //     sizedBoxWT5,
              //     Consumer<MainProvider>(
              //         builder: (context,value,child) {
              //         return ElevatedButton(
              //           style: ElevatedButton.styleFrom(
              //             elevation: 0,
              //             padding: EdgeInsets.zero,
              //             shape: RoundedRectangleBorder(
              //               borderRadius: BorderRadius.circular(30),
              //             ),
              //           ),
              //           onPressed: () {
              //             value.selectCusWeekDate(context);
              //           },
              //           child: Container(
              //             width: width/9.3,
              //             height: height/17,
              //             decoration: BoxDecoration(
              //               color: Colors.white,
              //               borderRadius: BorderRadius.circular(30),
              //               border: Border.all(color: Color(0xFF9B9B9B)),
              //               boxShadow: [
              //                 BoxShadow(
              //                   color: Colors.black.withOpacity(0.1),
              //                   blurRadius: 4,
              //                   offset: const Offset(0, 2),
              //                 ),
              //                 BoxShadow(
              //                   color: Colors.black.withOpacity(0.2),
              //                   blurRadius: 6,
              //                   spreadRadius: -0.25,
              //                   offset: const Offset(0, 4),
              //                 ),
              //               ],
              //             ),
              //             child: Row(
              //               mainAxisAlignment: MainAxisAlignment.center,
              //               children:  [
              //                 Icon(Icons.calendar_month_outlined, color: Colors.black, size: width/70),
              //                 SizedBox(width: 8),
              //                 Text_Widget(text: "Select Week",fontSize: width/118,fontweight: FontWeight.w500,)
              //               ],
              //             ),
              //           ),
              //         );
              //       }
              //     ),
              //     sizedBoxWT5,
              //     Consumer<MainProvider>(
              //         builder: (context,value,child) {
              //         return ElevatedButton(
              //           style: ElevatedButton.styleFrom(
              //             elevation: 0,
              //             padding: EdgeInsets.zero,
              //             shape: RoundedRectangleBorder(
              //               borderRadius: BorderRadius.circular(30),
              //             ),
              //           ),
              //           onPressed: () {
              //             value.selectCusMonthDate(context);
              //           },
              //           child: Container(
              //             width: width/9.3,
              //             height: height/17,
              //             decoration: BoxDecoration(
              //               color: Colors.white,
              //               borderRadius: BorderRadius.circular(30),
              //               border: Border.all(color: Color(0xFF9B9B9B)),
              //               boxShadow: [
              //                 BoxShadow(
              //                   color: Colors.black.withOpacity(0.1),
              //                   blurRadius: 4,
              //                   offset: const Offset(0, 2),
              //                 ),
              //                 BoxShadow(
              //                   color: Colors.black.withOpacity(0.2),
              //                   blurRadius: 6,
              //                   spreadRadius: -0.25,
              //                   offset: const Offset(0, 4),
              //                 ),
              //               ],
              //             ),
              //             child: Row(
              //               mainAxisAlignment: MainAxisAlignment.center,
              //               children:  [
              //                 Icon(Icons.calendar_month_outlined, color: Colors.black, size: width/70),
              //                 SizedBox(width: 8),
              //                 Text_Widget(text: "Select Month", fontSize: width/118,fontweight: FontWeight.w500,)
              //               ],
              //             ),
              //           ),
              //         );
              //       }
              //     ),
              //     sizedBoxWT5,
              //     buildDropdownField( 'Select region',
              //         ['Status 1', 'Status 2', 'Status 3'],
              //         selectedRouteNotifier,
              //             (value) {
              //           print("Selected status: $value");
              //         }, width/9.3,height/17,baseIconSize,baseFontSize),
              //     sizedBoxWT5,
              //
              //     buildDropdownField( 'Select Route',
              //         ['Status 1', 'Status 2', 'Status 3'],
              //         selectedRouteNotifier,
              //             (value) {
              //           print("Selected status: $value");
              //         },width/9.3,height/17,baseIconSize,baseFontSize),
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
              //
              //       },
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
              //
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
              Row(
                children: [
                  Container(
                    width: width/5.5,
                    height: height/17,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: grey9B9B),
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
                    child: TextField(
                      controller: provider.activitySearchController,
                      decoration: InputDecoration(
                        prefixIcon:  Icon(Icons.search, color: grey9B9B,size: width/70,),
                        hintText: "Search Customer Name, ID",
                        hintStyle:  TextStyle(color: grey9B9B,fontSize: width/125),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT5,
                  Consumer<CustomerCareWebMainProvider>(
                    builder: (context, value, child) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        onPressed: () => value.selectCusFromDate(context),
                        child: Container(
                          width: width / 9.3,
                          height: height / 17,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Colors.grey),
                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                              BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
                              SizedBox(width: 8),
                              Text(  formatDate(value.fromDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(width: 5),
                  Consumer<CustomerCareWebMainProvider>(
                    builder: (context, value, child) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        onPressed: () => value.selectCusToDate(context),
                        child: Container(
                          width: width / 9.3,
                          height: height / 17,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Colors.grey),
                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                              BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
                              SizedBox(width: 8),
                              Text( formatDate(value.toDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(width: 5),

                  Consumer<CustomerCareWebMainProvider>(
                      builder: (context, cu, _) {
                        return Consumer<CustomerCareWebMainProvider>(
                            builder: (context, val, child) {
                              return Container(
                                width: width / 9.3,
                                height: height / 17,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: Colors.grey),
                                  boxShadow: [
                                    BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                    BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                  ],
                                ),
                                child:  Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                  child: Center(
                                    child: Consumer<CustomerCareWebMainProvider>(
                                      builder:
                                          (context, dropdownState, child) {
                                        if (dropdownState
                                            .dateRanges.isNotEmpty &&
                                            !dropdownState.dateRanges
                                                .contains(dropdownState
                                                .selectedWeek)) {
                                          dropdownState.selectCusWeekDate(dropdownState.dateRanges.first);
                                        }
                                        return DropdownButtonHideUnderline(
                                          child: DropdownButton2<dynamic>(
                                            iconStyleData: IconStyleData(
                                              icon: Icon(
                                                Icons
                                                    .keyboard_arrow_down_outlined,
                                                color: cl000000,
                                                size: width / 123.42857,
                                              ),
                                            ),
                                            isExpanded: true,
                                            items: dropdownState.dateRanges
                                                .map((item) {
                                              return DropdownMenuItem(
                                                value: item,
                                                child: Column(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                                  crossAxisAlignment:
                                                  CrossAxisAlignment
                                                      .start,
                                                  children: [
                                                    Text(
                                                      item,
                                                      style: TextStyle(
                                                        fontSize: width / 125,
                                                        color: cl000000,
                                                      ),
                                                    ),
                                                    const Divider(
                                                      color: clF2F2F2,
                                                      thickness: 1,
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }).toList(),
                                            value: dropdownState.selectedWeek,
                                            onChanged: (value) {
                                              dropdownState.selectCusWeekDate(value);
                                              dropdownState.weekClear();
                                            },
                                            buttonStyleData: ButtonStyleData(
                                              // height: height / 18,
                                              width: width / 8,
                                            ),
                                            dropdownStyleData:
                                            DropdownStyleData(
                                              maxHeight: height / 3,
                                            ),
                                            menuItemStyleData:
                                            MenuItemStyleData(
                                              height: height / 12,
                                            ),
                                            selectedItemBuilder:
                                                (BuildContext context) {
                                              return dropdownState.dateRanges
                                                  .map((item) {
                                                return Container(
                                                  // height: height /
                                                  //     18,
                                                  // Ensuring the selected item text height matches
                                                  alignment:
                                                  Alignment.centerLeft,
                                                  child: Text(
                                                    item,
                                                    style:
                                                    GoogleFonts.poppins(
                                                      color: dropdownState
                                                          .selectedWeek ==
                                                          "Select Week"
                                                          ? clB4B4B4
                                                          : cl000000,
                                                      fontWeight:
                                                      FontWeight.w500,
                                                      fontSize: width / 125,
                                                    ),
                                                  ),
                                                );
                                              }).toList();
                                            },
                                            onMenuStateChange: (isOpen) {
                                              if (!isOpen) {}
                                            },
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              );
                            });
                      }),

                  SizedBox(width: 5),

                  Consumer<CustomerCareWebMainProvider>(
                      builder: (context, cu, _) {
                        return Consumer<CustomerCareWebMainProvider>(
                            builder: (context, val, child) {
                              return  Container(
                                  width: width / 9.3,
                                  height: height / 17,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(color: Colors.grey),
                                    boxShadow: [
                                      BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                      BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                    ],
                                  ),
                                  child:  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 10),
                                    child: Center(
                                      child:Consumer<CustomerCareWebMainProvider>(
                                        builder:
                                            (context, dropdownState, child) {
                                          List<String> months = [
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
                                          ];
                                          if (months.isNotEmpty &&
                                              !months.contains(dropdownState
                                                  .selectedActivityMonth)) {
                                            dropdownState
                                                .selectMonth(months.first);
                                          }
                                          return DropdownButtonHideUnderline(
                                            child: DropdownButton2<dynamic>(
                                              iconStyleData: IconStyleData(
                                                icon: Icon(
                                                  Icons
                                                      .keyboard_arrow_down_outlined,
                                                  color: cl000000,
                                                  size: width / 120,
                                                ),
                                              ),
                                              isExpanded: true,
                                              items: months.map((item) {
                                                return DropdownMenuItem(
                                                  value: item,
                                                  child: Column(
                                                    mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .start,
                                                    children: [
                                                      Text(
                                                        item,
                                                        style: TextStyle(
                                                          fontSize: width / 125,
                                                          color: cl000000,
                                                        ),
                                                      ),
                                                      const Divider(
                                                        color: clF2F2F2,
                                                        thickness: 1,
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              }).toList(),
                                              value:
                                              dropdownState.selectedActivityMonth,
                                              onChanged: (value) {
                                                dropdownState
                                                    .selectMonth(value);
                                                dropdownState.monthClear();
                                              },
                                              buttonStyleData: ButtonStyleData(
                                                height: height / 5,
                                                width: width / 8,
                                              ),
                                              dropdownStyleData:
                                              DropdownStyleData(
                                                maxHeight: height / 3,
                                              ),
                                              menuItemStyleData:
                                              const MenuItemStyleData(
                                                // height: height / 18,
                                              ),
                                              selectedItemBuilder:
                                                  (BuildContext context) {
                                                return months.map((item) {
                                                  return Container(
                                                    height: height /
                                                        18, // Ensuring the selected item text height matches
                                                    alignment:
                                                    Alignment.centerLeft,
                                                    child: Text(
                                                      item,
                                                      style:
                                                      GoogleFonts.poppins(
                                                        color: dropdownState
                                                            .selectedActivityMonth == "Select Month"
                                                            ? clB4B4B4
                                                            : cl000000,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: width / 125,
                                                      ),
                                                    ),
                                                  );
                                                }).toList();
                                              },
                                              onMenuStateChange: (isOpen) {
                                                if (!isOpen) {}
                                              },
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ));
                            });
                      }),
                  sizedBoxWT5,
                  buildDropdownField( 'Select region',
                      provider.activityRegionList.map((e) => e.regionName,).toList(),
                      provider.selectedActivityRegion,
                          (value) {
                        provider.selectedActivityRegionn=value;
                        provider.fetchRoutesByRegion(value!);
                        print("Selected status: $value");
                      }, width/9.3,height/17,baseIconSize,baseFontSize),
                  sizedBoxWT5,
                  buildDropdownField( 'Select Route',
                      provider.routeList,
                      provider.selectedActivityRoute,

                          (value) {
                        provider.selectedActivityRoutee= value;
                        print("Selected status: $value");
                      },width/9.3,height/17,baseIconSize,baseFontSize),
                  sizedBoxWT5,
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      provider.fetchInitalActivitySearch("MARK VACATION");
                    },

                    child: Container(
                      width: width/10.5,
                      height: height/17,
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
                          Icon(Icons.search, color: whiteFFFF,size: width/50,),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Search",
                            fontSize: width/118,
                            fontweight: wt500,
                            color: Colors.white,
                          )
                        ],
                      ),
                    ),
                  ),
                  sizedBoxWT5,
                  // Replay button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      provider.resetAndFetchActivities("OTHERCALL");
                    },
                    child: Container(
                      width: width/38,
                      height: height/17,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: blue3F9D,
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
                      child: Icon(Icons.replay, color: whiteFFFF,size: width/50,),
                    ),
                  )
                ],
              ),
              sizedBoxHT16,
              Consumer<CustomerCareWebMainProvider>(
                builder: (context,val,child) {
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
                              Text_Widget(text: "Customer On Vacation", fontSize: width/138,fontweight: FontWeight.w500,),
                              sizedBoxHT5,
                              Text_Widget(text: val.activityDocCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                            ],
                          ),
                        ),
                      ),
                      sizedBoxWT5,
                      InkWell(
                       onTap: () {
                         val.exportActivityReportToExcel("MARK VACATION",);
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
                        child: Consumer<MainProvider>(
                            builder: (context, val, child) {
                              return SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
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
                                            width: width / 10,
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
                                            width: width / 10,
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
                                                "Customer Type"),
                                          ),
                                          SizedBox(
                                            width: width / 7,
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
                                              "Date",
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
                                              "Time",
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
                                              "Vacation Start Date",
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
                                              "Vacation End Date",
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
                                              "Next Delivery Date",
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
                                              "Message",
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
                                              "Edit",
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize:  width/ 120,
                                              ),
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
                                    Flexible(
                                      fit: FlexFit.tight,
                                      child: SingleChildScrollView(
                                          scrollDirection: Axis.vertical,
                                          child: Consumer<CustomerCareWebMainProvider>(builder: (context, tValue, _) {
                                            return Table(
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
                                                9: FixedColumnWidth(width/9.5),
                                                10:FixedColumnWidth(width/9),
                                                11:FixedColumnWidth(width/9),
                                                12:FixedColumnWidth(width/9),
                                                13:FixedColumnWidth(width/9),
                                                14:FixedColumnWidth(width/9),
                                                15:FixedColumnWidth(width/9),
                                                16:FixedColumnWidth(width/10),
                                              },
                                              children:List.generate(tValue.activityList.length, (index) {
                                                var activity=tValue.activityList[index];
                                                Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                                return TableRow(
                                                  decoration: BoxDecoration(
                                                    color: colorRow,
                                                  ),
                                                  children: [

                                                    tableCellText((activity.sl).toString(), width, height, customHeight: height / 20),
                                                    tableCellText(activity.customerRegion, width, height),
                                                    tableCellText(activity.customerRoute, width, height),
                                                    tableCellText(activity.forwardedByName, width, height),
                                                    tableCellText(activity.customerCategory, width, height),
                                                    tableCellText(activity.customerName, width, height),
                                                    tableCellText(activity.customerId, width, height),
                                                    tableCellText("+ ${activity.customerPhoneNumber}", width, height),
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
                                                          showVacationDialog(context,
                                                              activity.id,
                                                              activity.customerMessage,
                                                              activity.vacationFromDate,
                                                              activity.customerNextDeliveryDate);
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
                                                      ),
                                                    ),
                                                  ],
                                                );
                                              }),

                                            );

                                          })),
                                    ),
                                  ],
                                ),
                              );
                            }
                        ),
                      ),
                      Consumer<CustomerCareWebMainProvider>(
                          builder: (context,val,child) {
                            int totalPages = (val.activityDocCount / val.activityPageSize).ceil();

                            return Container(
                              height: height / 12,
                              padding: EdgeInsets.only(left: height / 97),
                              decoration: BoxDecoration(
                                color: Colors.white,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      print("Pevioussss");
                                      val.fetchPreviousActivity();
                                    },
                                    child: Icon(Icons.arrow_back_ios_rounded,size: 15,),
                                  ),
                                  SizedBox(width: 20),
                                  Row(
                                    children: [
                                      if (val.activityCurrentPageIndex > 1)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                          child: Text(
                                            '1',
                                            style: TextStyle(
                                              fontWeight: 1 == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                              color: 1 == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                                            ),
                                          ),
                                        ),
                                      if (val.activityCurrentPageIndex > 2)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                          child: Text(
                                            '2',
                                            style: TextStyle(
                                              fontWeight: 2 == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                              color: 2 == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                                            ),
                                          ),
                                        ),

                                      if (val.activityCurrentPageIndex > 3 && totalPages > 5)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                          child: Text("..."),
                                        ),

                                      // This condition ensures we only show the previous pages relevant to the current page
                                      if (val.activityCurrentPageIndex > 3)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                          child: Text(
                                            (val.activityCurrentPageIndex - 2).toString(),
                                            style: TextStyle(
                                              fontWeight: (val.activityCurrentPageIndex - 2) == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                              color: (val.activityCurrentPageIndex - 2) == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                                            ),
                                          ),
                                        ),
                                      if (val.activityCurrentPageIndex > 2)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                          child: Text(
                                            (val.activityCurrentPageIndex - 1).toString(),
                                            style: TextStyle(
                                              fontWeight: (val.activityCurrentPageIndex - 1) == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                              color: (val.activityCurrentPageIndex - 1) == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                                            ),
                                          ),
                                        ),

                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                        child: Text(
                                          val.activityCurrentPageIndex.toString(),
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xffEE2724),
                                          ),
                                        ),
                                      ),

                                      // Make sure to check totalPages to prevent index out of bounds
                                      if (val.activityCurrentPageIndex < val.activityCurrentPageIndex)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                          child: Text(
                                            (val.activityCurrentPageIndex + 1).toString(),
                                            style: TextStyle(
                                              fontWeight: (val.activityCurrentPageIndex + 1) == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                              color: (val.activityCurrentPageIndex + 1) == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                                            ),
                                          ),
                                        ),

                                      if (val.activityCurrentPageIndex < val.activityCurrentPageIndex - 1)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                          child: Text(
                                            (val.activityCurrentPageIndex + 2).toString(),
                                            style: TextStyle(
                                              fontWeight: (val.activityCurrentPageIndex + 2) == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                              color: (val.activityCurrentPageIndex + 2) == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                                            ),
                                          ),
                                        ),

                                      if (val.activityCurrentPageIndex < totalPages - 3)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                          child: Text("..."),
                                        ),
                                      if (val.activityCurrentPageIndex > 5)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                          child: Text(
                                            val.activityCurrentPageIndex.toString(),
                                            style: TextStyle(
                                              fontWeight: val.activityCurrentPageIndex == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                              color: val.activityCurrentPageIndex == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),

                                  SizedBox(width: 20),

                                  InkWell(
                                    onTap: () {
                                      print("NEXTtTTTT");
                                      val.fetchNextActivity("TICKET");


                                    },
                                    child: Icon(Icons.arrow_forward_ios_outlined,size: 15,),
                                  ),
                                ],
                              ),
                            );
                          }
                      )
                    ],
                  ),
                ),
              ),
            ],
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


   void showVacationDialog(BuildContext context, String customerId, String message, String fromDate, String toDate) {
     TextEditingController messageController = TextEditingController(text: message);

     // Correctly parse the date in "dd-MM-yyyy" format
     DateTime? selectedFromDate = fromDate.isNotEmpty
         ? DateFormat("dd-MM-yyyy").parse(fromDate)
         : null;
     DateTime? selectedToDate = toDate.isNotEmpty
         ? DateFormat("dd-MM-yyyy").parse(toDate)
         : null;
     DateTime? selectedNextDeliveryDate = toDate.isNotEmpty
         ? DateFormat("dd-MM-yyyy").parse(toDate)
         : null;

     showDialog(
       context: context,
       builder: (context) {
         return Consumer<CustomerCareWebMainProvider>(
           builder: (context,provider,child) {
             return Dialog(
               shape: RoundedRectangleBorder(
                 borderRadius: BorderRadius.circular(20),
               ),
               child: StatefulBuilder(
                 builder: (context, setState) {
                   return Container(
                     padding: EdgeInsets.all(20),
                     width: 500,
                     decoration: BoxDecoration(
                       borderRadius: BorderRadius.circular(20),
                       color: Colors.white,
                     ),
                     child: Column(
                       mainAxisSize: MainAxisSize.min,
                       children: [
                         Text_Widget(text: "Mark Vacation", fontSize: 18, fontweight: FontWeight.w600),
                         SizedBox(height: 15),

                         // Message Field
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

                         // Date Pickers
                         Row(
                           children: [
                             Expanded(
                               child: GestureDetector(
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
                             ),
                             SizedBox(width: 10),
                             Expanded(
                               child: GestureDetector(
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
                             ),
                             SizedBox(width: 10),
                             Expanded(
                               child: GestureDetector(
                                 onTap: () async {
                                   DateTime? picked = await showDatePicker(
                                     context: context,
                                     initialDate: selectedNextDeliveryDate ?? DateTime.now(),
                                     firstDate: DateTime(2000),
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
                             ),
                           ],
                         ),
                         SizedBox(height: 20),

                         // Buttons
                         Row(
                           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                           children: [
                             SecondaryButton_Widget(text: "Cancel", onPressed: () {
                               Navigator.pop(context);
                             }),
                             PrimaryButton_Widget_Branch(text: "Submit", onPressed: () async {
                               print("sddsddd+$customerId");
                               await provider.updateVacationDetails(
                                 customerId,  // Pass the document key
                                 messageController.text,  // Edited Customer Message
                                 DateFormat("dd-MM-yyyy").format(selectedFromDate!),  // Edited From Date
                                 DateFormat("dd-MM-yyyy").format(selectedToDate!),
                                 DateFormat("dd-MM-yyyy").format(selectedNextDeliveryDate!),
                                 "MARK VACATION"// Edited To Date
                               );
                               Navigator.pop(context);
                             }),
                           ],
                         ),
                       ],
                     ),
                   );
                 },
               ),
             );
           }
         );
       },
     );
   }



}
