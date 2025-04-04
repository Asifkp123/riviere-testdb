import 'dart:math';
import 'dart:typed_data';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../Widgets/showDialogs/raise_a_ticket.dart';
import 'PendingTasksForCustomerCare/pending_task_location_task_widget.dart';

class ActivitesTicketraisedTabScreenForCare extends StatelessWidget {
  ActivitesTicketraisedTabScreenForCare({super.key});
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
    return  Scaffold(
      backgroundColor: whiteF4F4,
      body: Consumer<CustomerCareWebMainProvider>(
        builder: (context,provider,child) {
          return Column(
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: width/1.92,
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
                  sizedBoxWT5,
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
                  sizedBoxWT5,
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
                  sizedBoxWT5,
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
                ],
              ),
              sizedBoxHT16,
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      buildDropdownField( 'Category',
                          provider.complaintCategoryList.map((e) => e.complaintName,).toList(),
                          provider.selectedActivityComplaint,
                              (value) {
                            print("Selected Complaint: $value");
                          }, width/9.3,height/17,baseIconSize,baseFontSize),
                      sizedBoxWT5,
                      // buildDropdownField( 'Assigned To',
                      //     ['Status 1', 'Status 2', 'Status 3'],
                      //     selectedRouteNotifier,
                      //         (value) {
                      //       print("Selected status: $value");
                      //     }, width/9.3,height/17,baseIconSize,baseFontSize),
                      // sizedBoxWT5,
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

                    ],
                  ),
                  Row(
                    children: [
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
                          provider.fetchInitalActivitySearch("TICKET");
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
                          provider.resetAndFetchActivities("TICKET");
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
                  )
                ],
              ),
              sizedBoxHT16,
              Consumer<CustomerCareWebMainProvider>(
                builder: (context1,val,child) {
                  int verifiedCustomerCount = val.activityList.where((activity) => activity.customerStatus.trim().toLowerCase() == "resolved").length;
                  int pendingCount = val.activityList.length - verifiedCustomerCount;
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
                              Text_Widget(text: "Total Tickets Raised", fontSize: width/138,fontweight: FontWeight.w500,),
                              sizedBoxHT5,
                              Text_Widget(text: val.activityDocCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                            ],
                          ),
                        ),
                      ),
                      sizedBoxWT5,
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
                              Text_Widget(text: "Resolved", fontSize: width/138,fontweight: FontWeight.w500,),
                              sizedBoxHT5,
                              Text_Widget(text: verifiedCustomerCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                            ],
                          ),
                        ),
                      ),
                      sizedBoxWT5,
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
                              Text_Widget(text: "Pending", fontSize: width/138,fontweight: FontWeight.w500,),
                              sizedBoxHT5,
                              Text_Widget(text:  pendingCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                            ],
                          ),
                        ),
                      ),
                      sizedBoxWT5,
                      InkWell(
                        onTap: () {
                          val.exportActivityReportToExcel("TICKET",);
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
                                              "Ticket Raised Date",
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
                                              "Ticket Raised Time",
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
                                          // SizedBox(
                                          //   width: width / 9,
                                          //   child: Text(
                                          //     "Remark",
                                          //     style: GoogleFonts.poppins(
                                          //       color:Colors.black,
                                          //       fontWeight: FontWeight.w500,
                                          //       fontSize: width/ 120,
                                          //     ),
                                          //   ),
                                          // ),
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
                                          SizedBox(
                                            width: width / 10,
                                            child: Text(
                                              "Edit",
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width/ 120,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 9,
                                            child: Row(mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "Status",
                                                  style: GoogleFonts.poppins(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize:  width/ 120,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width:8,
                                                ),
                                                Image.asset("assets/images/sort icon.png",scale: height/125,)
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
                                    Flexible(
                                      fit: FlexFit.tight,
                                      child: SingleChildScrollView(
                                          scrollDirection: Axis.vertical,
                                          child: Consumer<CustomerCareWebMainProvider>(
                                              builder: (context, tValue, _) {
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
                                                // 16:FixedColumnWidth(width/9),
                                                16:FixedColumnWidth(width/10),
                                                17:FixedColumnWidth(width/10),
                                                18:FixedColumnWidth(width/9),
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
                                                    tableCellText(activity. forwardedByName, width, height),
                                                    tableCellText(activity.customerCategory, width, height),
                                                    tableCellText(activity.customerName, width, height),
                                                    tableCellText(activity.customerId, width, height),
                                                    tableCellText("+ ${activity.customerPhoneNumber}", width, height),
                                                    tableCellText(activity.deliveryDay, width, height),
                                                    tableCellText(activity.customerBuildingName, width, height),
                                                    tableCellText(activity.customerFloorNo, width, height),
                                                    tableCellText(activity.customerRoomNo, width, height),
                                                    tableCellText(activity.date, width, height),
                                                    tableCellText(activity.time, width, height),
                                                    tableCellText(activity.issue, width, height),
                                                    tableCellText(activity.complaintBrief, width, height),
                                                    // tableCellText("-----------", width, height),
                                                    tableCellText(activity.assignedTo, width, height),
                                                    ///edit
                                                    TableCell(
                                                      child: InkWell(
                                                        onTap: () {
                                                          showDialog(
                                                            context: context,
                                                            builder: (context) {
                                                              print("Customer message+${activity .customerMessage}");
                                                              print("Customer complaint+${activity .complaintBrief}");
                                                              print("Customer issue+${activity .issue}");
                                                              print("Assigned to+${activity .assignedTo}");
                                                              return raise_a_ticket(
                                                                id: activity.id,
                                                                customerMessage: activity.customerMessage,
                                                                issue: activity.issue,
                                                                briefComplaint: activity.complaintBrief,
                                                                assignedTo: activity.assignedTo,

                                                              );
                                                            },
                                                          );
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
                                                    ///status
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment.centerLeft,
                                                        height: height / 15,
                                                        child: Container(
                                                          width: width/18,
                                                          height: height/26,
                                                          decoration: BoxDecoration(
                                                            color:activity.customerStatus.trim().toLowerCase() == "resolved" ?   webFC7:webBC8,
                                                            borderRadius: BorderRadius.circular(12),
                                                          ),
                                                          child: Center(
                                                              child: Text_Widget(text: activity.customerStatus, fontSize:  width/ 135,color: Colors.black,fontweight: FontWeight.w500,)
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

                      ///pagination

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
}

// class ActivitesTicketraisedTabScreenForCare extends StatelessWidget {
//   ActivitesTicketraisedTabScreenForCare({super.key});
//   final selectedRouteNotifier = ValueNotifier<String?>(null);
//   ScrollController verticalScrollCT= ScrollController();
//   @override
//   Widget build(BuildContext context) {
//     double screenWidth = MediaQuery.of(context).size.width;
//     double screenHeight = MediaQuery.of(context).size.height;
//     double baseFontSize = (screenWidth / 1920) * 14;
//     double baseIconSize = (screenWidth / 1920) * 20;
//     double basePadding = (screenWidth / 1920) * 10;
//     var height=MediaQuery.of(context).size.height;
//     var width=MediaQuery.of(context).size.width;
//     return  Scaffold(
//       backgroundColor: whiteF4F4,
//       body: Column(
//         children: [
//           Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Container(
//                 width: width/1.92,
//                 height: height/17,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(30),
//                   border: Border.all(color: grey9B9B),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 4,
//                       offset: const Offset(0, 2),
//                     ),
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.2),
//                       blurRadius: 6,
//                       spreadRadius: -0.25,
//                       offset: const Offset(0, 4),
//                     ),
//                   ],
//                 ),
//                 child: TextField(
//                   decoration: InputDecoration(
//                     prefixIcon:  Icon(Icons.search, color: grey9B9B,size: width/70,),
//                     hintText: "Search Customer Name, ID",
//                     hintStyle:  TextStyle(color: grey9B9B,fontSize: width/125),
//                     filled: true,
//                     fillColor: Colors.white,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(30),
//                       borderSide: BorderSide.none,
//                     ),
//                   ),
//                 ),
//               ),
//               sizedBoxWT5,
//               Consumer<MainProvider>(
//                   builder: (context,value,child) {
//                     return ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         elevation: 0,
//                         padding: EdgeInsets.zero,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                       ),
//                       onPressed: () {
//                         value.selectCusFromDate(context);
//                       },
//                       child: Container(
//                         width: width/9.3,
//                         height: height/17,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(30),
//                           border: Border.all(color: Color(0xFF9B9B9B)),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.1),
//                               blurRadius: 4,
//                               offset: const Offset(0, 2),
//                             ),
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.2),
//                               blurRadius: 6,
//                               spreadRadius: -0.25,
//                               offset: const Offset(0, 4),
//                             ),
//                           ],
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children:  [
//                             Icon(Icons.calendar_month_outlined, color: Colors.black, size: width/70),
//                             SizedBox(width: 8),
//                             Text_Widget(text: "From Date", fontSize: width/118,fontweight: FontWeight.w500,)
//                           ],
//                         ),
//                       ),
//                     );
//                   }
//               ),
//               sizedBoxWT5,
//               Consumer<MainProvider>(
//                   builder: (context,value,child) {
//                     return ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         elevation: 0,
//                         padding: EdgeInsets.zero,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                       ),
//                       onPressed: () {
//                         value.selectCusToDate(context);
//                       },
//                       child: Container(
//                         width: width/9.3,
//                         height: height/17,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(30),
//                           border: Border.all(color: Color(0xFF9B9B9B)),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.1),
//                               blurRadius: 4,
//                               offset: const Offset(0, 2),
//                             ),
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.2),
//                               blurRadius: 6,
//                               spreadRadius: -0.25,
//                               offset: const Offset(0, 4),
//                             ),
//                           ],
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children:  [
//                             Icon(Icons.calendar_month_outlined, color: Colors.black, size: width/70),
//                             SizedBox(width: 8),
//                             Text_Widget(text: "To Date", fontSize: width/118,fontweight: FontWeight.w500,)
//                           ],
//                         ),
//                       ),
//                     );
//                   }
//               ),
//               sizedBoxWT5,
//               Consumer<MainProvider>(
//                   builder: (context,value,child) {
//                     return ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         elevation: 0,
//                         padding: EdgeInsets.zero,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                       ),
//                       onPressed: () {
//                         value.selectCusWeekDate(context);
//                       },
//                       child: Container(
//                         width: width/9.3,
//                         height: height/17,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(30),
//                           border: Border.all(color: Color(0xFF9B9B9B)),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.1),
//                               blurRadius: 4,
//                               offset: const Offset(0, 2),
//                             ),
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.2),
//                               blurRadius: 6,
//                               spreadRadius: -0.25,
//                               offset: const Offset(0, 4),
//                             ),
//                           ],
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children:  [
//                             Icon(Icons.calendar_month_outlined, color: Colors.black, size: width/70),
//                             SizedBox(width: 8),
//                             Text_Widget(text: "Select Week",fontSize: width/118,fontweight: FontWeight.w500,)
//                           ],
//                         ),
//                       ),
//                     );
//                   }
//               ),
//               sizedBoxWT5,
//               Consumer<MainProvider>(
//                   builder: (context,value,child) {
//                     return ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         elevation: 0,
//                         padding: EdgeInsets.zero,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                       ),
//                       onPressed: () {
//                         value.selectCusMonthDate(context);
//                       },
//                       child: Container  (
//                         width: width/9.3,
//                         height: height/17,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(30),
//                           border: Border.all(color: Color(0xFF9B9B9B)),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.1),
//                               blurRadius: 4,
//                               offset: const Offset(0, 2),
//                             ),
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.2),
//                               blurRadius: 6,
//                               spreadRadius: -0.25,
//                               offset: const Offset(0, 4),
//                             ),
//                           ],
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children:  [
//                             Icon(Icons.calendar_month_outlined, color: Colors.black, size: width/70),
//                             SizedBox(width: 8),
//                             Text_Widget(text: "Select Month", fontSize: width/118,fontweight: FontWeight.w500,)
//                           ],
//                         ),
//                       ),
//                     );
//                   }
//               ),
//             ],
//           ),
//           sizedBoxHT16,
//           Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Row(
//                 children: [
//                   buildDropdownField( 'Category',
//                       ['Status 1', 'Status 2', 'Status 3'],
//                       selectedRouteNotifier,
//                           (value) {
//                         print("Selected status: $value");
//                       }, width/9.3,height/17,baseIconSize,baseFontSize),
//                   sizedBoxWT5,
//                   buildDropdownField( 'Assigned To',
//                       ['Status 1', 'Status 2', 'Status 3'],
//                       selectedRouteNotifier,
//                           (value) {
//                         print("Selected status: $value");
//                       }, width/9.3,height/17,baseIconSize,baseFontSize),
//                   sizedBoxWT5,
//                   buildDropdownField( 'Select region',
//                       ['Status 1', 'Status 2', 'Status 3'],
//                       selectedRouteNotifier,
//                           (value) {
//                         print("Selected status: $value");
//                       }, width/9.3,height/17,baseIconSize,baseFontSize),
//                   sizedBoxWT5,
//                   buildDropdownField( 'Select Route',
//                       ['Status 1', 'Status 2', 'Status 3'],
//                       selectedRouteNotifier,
//                           (value) {
//                         print("Selected status: $value");
//                       },width/9.3,height/17,baseIconSize,baseFontSize),
//
//                 ],
//               ),
//               Row(
//                 children: [
//                   sizedBoxWT5,
//                   ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       elevation: 0,
//                       padding: EdgeInsets.zero,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(30),
//                       ),
//                     ),
//                     onPressed: () {},
//                     child: Container(
//                       width: width/10.5,
//                       height: height/17,
//                       decoration: BoxDecoration(
//                         color: blue3F9D,
//                         borderRadius: BorderRadius.circular(28),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.1),
//                             blurRadius: 4,
//                             offset: const Offset(0, 2),
//                           ),
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.2),
//                             blurRadius: 6,
//                             spreadRadius: -0.25,
//                             offset: const Offset(0, 4),
//                           ),
//                         ],
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(Icons.search, color: whiteFFFF,size: width/50,),
//                           sizedBoxWT5,
//                           Text_Widget(
//                             text: "Search",
//                             fontSize: width/118,
//                             fontweight: wt500,
//                             color: Colors.white,
//                           )
//                         ],
//                       ),
//                     ),
//                   ),
//                   sizedBoxWT5,
//                   // Replay button
//                   ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       elevation: 0,
//                       padding: EdgeInsets.zero,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(30),
//                       ),
//                     ),
//                     onPressed: () {},
//                     child: Container(
//                       width: width/38,
//                       height: height/17,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: blue3F9D,
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.1),
//                             blurRadius: 4,
//                             offset: const Offset(0, 2),
//                           ),
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.2),
//                             blurRadius: 6,
//                             spreadRadius: -0.25,
//                             offset: const Offset(0, 4),
//                           ),
//                         ],
//                       ),
//                       child: Icon(Icons.replay, color: whiteFFFF,size: width/50,),
//                     ),
//                   )
//                 ],
//               )
//             ],
//           ),
//           sizedBoxHT16,
//           Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Container(
//                 height: height/12.5,
//                 width: width/3.8,
//                 decoration: BoxDecoration(
//                     color: blueF3FF,
//                     borderRadius: BorderRadius.circular(8)
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(5),
//                   child: Column(mainAxisAlignment: MainAxisAlignment.center,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text_Widget(text: "Total Tickets Raised", fontSize: width/138,fontweight: FontWeight.w500,),
//                       sizedBoxHT5,
//                       Text_Widget(text: "60", fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
//                     ],
//                   ),
//                 ),
//               ),
//               sizedBoxWT5,
//               Container(
//                 height: height/12.5,
//                 width: width/3.8,
//                 decoration: BoxDecoration(
//                     color: blueF3FF,
//                     borderRadius: BorderRadius.circular(8)
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(5),
//                   child: Column(mainAxisAlignment: MainAxisAlignment.center,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text_Widget(text: "Resolved", fontSize: width/138,fontweight: FontWeight.w500,),
//                       sizedBoxHT5,
//                       Text_Widget(text: "40", fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
//                     ],
//                   ),
//                 ),
//               ),
//               sizedBoxWT5,
//               Container(
//                 height: height/12.5,
//                 width: width/3.8,
//                 decoration: BoxDecoration(
//                     color: blueF3FF,
//                     borderRadius: BorderRadius.circular(8)
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(5),
//                   child: Column(mainAxisAlignment: MainAxisAlignment.center,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text_Widget(text: "Pending", fontSize: width/138,fontweight: FontWeight.w500,),
//                       sizedBoxHT5,
//                       Text_Widget(text: "20", fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
//                     ],
//                   ),
//                 ),
//               ),
//               sizedBoxWT5,
//               Container(
//                 height: height/12.5,
//                 width: width/7.5,
//                 decoration: BoxDecoration(
//                   color: blue3F9D,
//                   borderRadius: BorderRadius.circular(28),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 4,
//                       offset: const Offset(0, 2),
//                     ),
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.2),
//                       blurRadius: 6,
//                       spreadRadius: -0.25,
//                       offset: const Offset(0, 4),
//                     ),
//                   ],
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Image.asset("assets/images/excel icon.png",scale:4.5,),
//                     sizedBoxWT5,
//                     Text_Widget(
//                       text: "Download",
//                       fontSize: width/108,
//                       fontweight: wt500,
//                       color: Colors.white,
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           sizedBoxHT20,
//           Flexible(
//             fit: FlexFit.tight,
//             child: Container(
//               height: height / 1.2,
//               // width: width,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(8),
//                 color: Colors.white,
//               ),
//               child: Column(
//                 children: [
//                   Flexible(
//                     fit: FlexFit.tight,
//                     child: Consumer<MainProvider>(
//                         builder: (context, val, child) {
//                           return SingleChildScrollView(
//                             scrollDirection: Axis.horizontal,
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Container(
//                                   decoration: BoxDecoration(
//                                       color: tableblue,
//                                       borderRadius: BorderRadius.circular(8)
//                                   ),
//                                   height: 54,
//                                   // width: width,
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.start,
//                                     children: [
//                                       SizedBox(
//                                         width: width / 19,
//                                         child: Text(
//                                           "SL.No",
//                                           style: GoogleFonts.poppins(
//                                             color:Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                         ),
//                                       ),
//                                       // SizedBox(
//                                       //   width: width / 9,
//                                       //   child: Center(
//                                       //     child: Text(
//                                       //       "Customer ID",
//                                       //       style: GoogleFonts.poppins(
//                                       //         color: primary,
//                                       //         fontWeight: FontWeight.w500,
//                                       //         fontSize: width / 100,
//                                       //       ),
//                                       //     ),
//                                       //   ),
//                                       // ),
//                                       SizedBox(
//                                         width: width / 8,
//                                         child: Text(
//                                           "Region",
//                                           style: GoogleFonts.poppins(
//                                             color:Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width: width / 9,
//                                         child: Text(
//                                           "Route",
//                                           style: GoogleFonts.poppins(
//                                             color: Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                         ),),
//                                       SizedBox(
//                                         width: width / 9,
//                                         child:  Text(
//                                             style: GoogleFonts.poppins(
//                                               color: Colors.black,
//                                               fontWeight: FontWeight.w500,
//                                               fontSize: width/ 120,
//                                             ),
//                                             "Agent Name"),
//                                       ),
//                                       SizedBox(
//                                         width: width / 7,
//                                         child: Text(
//                                             style: GoogleFonts.poppins(
//                                               color: Colors.black,
//                                               fontWeight: FontWeight.w500,
//                                               fontSize: width/ 120,
//                                             ),
//                                             "Customer type"),
//                                       ),
//
//
//                                       SizedBox(
//                                         width: width / 10,
//                                         child: Text(
//                                           "Customer Name",
//                                           style: GoogleFonts.poppins(
//                                             color:Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width: width/ 9,
//                                         child: Text(
//                                           "Customer ID",
//                                           style: GoogleFonts.poppins(
//                                             color:Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                         ),
//                                       ),
//
//
//                                       SizedBox(
//                                         width: width / 9,
//                                         child: Text(
//                                           "Mobile Number",
//                                           style: GoogleFonts.poppins(
//                                             color: Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width: width / 9.5,
//                                         child: Text(
//                                           "Service Day",
//                                           style: GoogleFonts.poppins(
//                                             color: Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width: width / 9.5,
//                                         child: Text(
//                                           "Building Name",
//                                           style: GoogleFonts.poppins(
//                                             color: Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width: width / 9,
//                                         child: Text(
//                                           "Floor Number",
//                                           style: GoogleFonts.poppins(
//                                             color: Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width: width / 8,
//                                         child: Text(
//                                           "Room Number",
//                                           style: GoogleFonts.poppins(
//                                             color:Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width: width / 9,
//                                         child: Text(
//                                           "Ticket Raised Date",
//                                           style: GoogleFonts.poppins(
//                                             color: Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width: width / 7,
//                                         child: Text(
//                                           "Ticket Raised Time",
//                                           style: GoogleFonts.poppins(
//                                             color: Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width: width / 9,
//                                         child: Text(
//                                           "Complaint Category",
//                                           style: GoogleFonts.poppins(
//                                             color:Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width: width / 8.5,
//                                         child: Text(
//                                           "Complaint",
//                                           style: GoogleFonts.poppins(
//                                             color:Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width: width / 9,
//                                         child: Text(
//                                           "Remark",
//                                           style: GoogleFonts.poppins(
//                                             color:Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width: width / 10,
//                                         child: Text(
//                                           "Assigned to",
//                                           style: GoogleFonts.poppins(
//                                             color:Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width: width / 10,
//                                         child: Text(
//                                           "Edit",
//                                           style: GoogleFonts.poppins(
//                                             color: Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width: width / 9,
//                                         child: Row(mainAxisAlignment: MainAxisAlignment.start,
//                                           children: [
//                                             Text(
//                                               "Status",
//                                               style: GoogleFonts.poppins(
//                                                 color: Colors.black,
//                                                 fontWeight: FontWeight.w500,
//                                                 fontSize:  width/ 120,
//                                               ),
//                                             ),
//                                             SizedBox(
//                                               width:8,
//                                             ),
//                                             Image.asset("assets/images/sort icon.png",scale: height/125,)
//                                           ],
//                                         ),
//                                       ),
//                                       Scrollbar(
//                                         controller: verticalScrollCT,
//                                         scrollbarOrientation:
//                                         ScrollbarOrientation.right,
//                                         thumbVisibility: true,
//                                         thickness: 8,
//                                         child: SingleChildScrollView(
//                                           controller: verticalScrollCT,
//                                           physics:
//                                           const BouncingScrollPhysics(),
//                                           padding:
//                                           const EdgeInsets.only(left: 8),
//                                           scrollDirection: Axis.vertical,
//                                           child: child,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 Flexible(
//                                   fit: FlexFit.tight,
//                                   child: SingleChildScrollView(
//                                       scrollDirection: Axis.vertical,
//                                       child: Consumer<MainProvider>(builder: (context, val, _) {
//                                         return Table(
//                                           columnWidths: {
//                                             0: FixedColumnWidth(width / 19),
//                                             1: FixedColumnWidth(width / 8),
//                                             2: FixedColumnWidth(width / 9),
//                                             3: FixedColumnWidth(width / 9),
//                                             4: FixedColumnWidth(width / 7),
//                                             5: FixedColumnWidth(width / 10),
//                                             6: FixedColumnWidth(width / 9),
//                                             7: FixedColumnWidth(width / 9),
//                                             8: FixedColumnWidth(width / 9.5),
//                                             9:FixedColumnWidth(width/9.5),
//                                             10:FixedColumnWidth(width/9),
//                                             11:FixedColumnWidth(width/8),
//                                             12:FixedColumnWidth(width/9),
//                                             13:FixedColumnWidth(width/7),
//                                             14:FixedColumnWidth(width/9),
//                                             15:FixedColumnWidth(width/8.5),
//                                             16:FixedColumnWidth(width/9),
//                                             17:FixedColumnWidth(width/10),
//                                             18:FixedColumnWidth(width/10),
//                                             19:FixedColumnWidth(width/9),
//                                           },
//                                           children:List.generate(10, (index) {
//                                             Color colorRow = index.isEven ? Colors.white : whiteF4F4;
//                                             return TableRow(
//                                               decoration: BoxDecoration(
//                                                 color: colorRow,
//                                               ),
//                                               children: [
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height: height / 20,
//                                                     child: Text(
//                                                       "1",
//                                                       style: GoogleFonts.poppins(
//                                                         color: Colors.black,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontSize: width/ 135,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height: height / 15,
//                                                     child: Text(
//                                                       "Dubai",
//                                                       style: GoogleFonts.poppins(
//                                                         color: Colors.black,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontSize:  width/ 135,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height:height / 15,
//                                                     child: Text(
//                                                       "106",
//                                                       style: GoogleFonts.poppins(
//                                                         color:Colors.black,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontSize:  width/ 135,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height: height / 15,
//                                                     child: Text(
//                                                       "Muhammed Faris",
//                                                       style: GoogleFonts.poppins(
//                                                         color:Colors.black,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontSize:  width/ 135,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height:height / 15,
//                                                     child: Text(
//                                                       "Residence Customer",
//                                                       // DateFormat('dd-MM-yyyy hh:mm a').format("f"),
//                                                       style: GoogleFonts.poppins(
//                                                         color:Colors.black,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontSize:  width/ 135,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height: height / 15,
//                                                     child: Text(
//                                                       "Asif Rahman",
//                                                       style: GoogleFonts.poppins(
//                                                         color: Colors.black,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontSize: width/ 135,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height: height / 15,
//                                                     child: Text(
//                                                       "10265",
//                                                       style: GoogleFonts.poppins(
//                                                         color: Colors.black,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontSize: width/ 135,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.center,
//                                                     height: height / 15,
//                                                     child: Align(
//                                                       alignment: Alignment.centerLeft,
//                                                       child: Padding(
//                                                         padding: const EdgeInsets.only(right: 10),
//                                                         child: Text(
//                                                           "+91345-67584",
//                                                           style: GoogleFonts.poppins(
//                                                             color:Colors.black,
//                                                             fontWeight: FontWeight.w500,
//                                                             fontSize:  width/ 135,
//                                                           ),
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height: height / 15,
//                                                     child: Text(
//                                                       "Monday",
//                                                       style: GoogleFonts.poppins(
//                                                         color: Colors.black,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontSize:  width/ 135,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height: height / 15,
//                                                     child: Text(
//                                                       "Shadhiya STS",
//                                                       style: GoogleFonts.poppins(
//                                                         color: Colors.black,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontSize: width/ 135,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height: height / 15,
//                                                     child: Text(
//                                                       "8",
//                                                       style: GoogleFonts.poppins(
//                                                         color:Colors.black,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontSize:  width/ 135,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height: height / 15,
//                                                     child: Text(
//                                                       "52",
//                                                       style: GoogleFonts.poppins(
//                                                         color: Colors.black,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontSize:  width/ 135,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height: height / 15,
//                                                     child: Text(
//                                                       "08/12/2024",
//                                                       style: GoogleFonts.poppins(
//                                                         color: Colors.black,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontSize: width/ 135,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height: height / 15,
//                                                     child: Text(
//                                                       "10:30 AM",
//                                                       style: GoogleFonts.poppins(
//                                                         color: Colors.black,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontSize: width/ 135,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height: height / 15,
//                                                     child: Text(
//                                                       "Five Gallon Bottle",
//                                                       style: GoogleFonts.poppins(
//                                                         color: Colors.black,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontSize: width/ 135,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height: height / 15,
//                                                     child: Text(
//                                                       "Leaking Gallon Bottle",
//                                                       style: GoogleFonts.poppins(
//                                                         color: Colors.black,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontSize: width/ 135,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height: height / 15,
//                                                     child: Text(
//                                                       "-----------",
//                                                       style: GoogleFonts.poppins(
//                                                         color: Colors.black,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontSize:  width/ 135,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height: height / 15,
//                                                     child: Text(
//                                                       "Service Technician",
//                                                       style: GoogleFonts.poppins(
//                                                         color: Colors.black,
//                                                         fontWeight: FontWeight.w500,
//                                                         fontSize:  width/ 135,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height: height / 15,
//                                                     child: Container(
//                                                       width: width/18,
//                                                       height: height/26,
//                                                       decoration: BoxDecoration(
//                                                         color: Colors.blueAccent,
//                                                         borderRadius: BorderRadius.circular(8),
//                                                       ),
//                                                       child: Center(
//                                                           child: Text_Widget(text: "Edit", fontSize: width/ 135,color: Colors.white,)
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 TableCell(
//                                                   child: Container(
//                                                     alignment: Alignment.centerLeft,
//                                                     height: height / 15,
//                                                     child: Container(
//                                                       width: width/18,
//                                                       height: height/26,
//                                                       decoration: BoxDecoration(
//                                                         color: index==1||index==2?webBC8:webFC7,
//                                                         borderRadius: BorderRadius.circular(12),
//                                                       ),
//                                                       child: Center(
//                                                           child: Text_Widget(text:index==1||index==2? "Pending":"Resolved", fontSize:  width/ 135,color: Colors.black,)
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             );
//                                           }),
//
//                                         );
//
//                                       })),
//                                 ),
//                               ],
//                             ),
//                           );
//                         }
//                     ),
//                   ),
//                   Consumer<MainProvider>(
//                       builder: (context,val,child) {
//                         return Container(
//                           height: height / 12,
//                           padding: EdgeInsets.only(left: height / 97),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                           ),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               InkWell(
//                                 onTap: () {
//                                   val.previousPage();
//                                 },
//                                 child: Icon(Icons.arrow_back_ios_rounded,size: 15,),
//                               ),
//                               SizedBox(width: 20),
//                               Row(
//                                 children: [
//                                   if (val.currentPage > 1)
//                                     Padding(
//                                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                                       child: Text(
//                                         '1',
//                                         style: TextStyle(
//                                           fontWeight: 1 == val.currentPage ? FontWeight.bold : FontWeight.normal,
//                                           color: 1 == val.currentPage ? Color(0xffEE2724) : Colors.black,
//                                         ),
//                                       ),
//                                     ),
//                                   if (val.currentPage > 2)
//                                     Padding(
//                                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                                       child: Text(
//                                         '2',
//                                         style: TextStyle(
//                                           fontWeight: 2 == val.currentPage ? FontWeight.bold : FontWeight.normal,
//                                           color: 2 == val.currentPage ? Color(0xffEE2724) : Colors.black,
//                                         ),
//                                       ),
//                                     ),
//
//                                   if (val.currentPage > 3 && val.totalPages > 5)
//                                     Padding(
//                                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                                       child: Text("..."),
//                                     ),
//
//                                   // This condition ensures we only show the previous pages relevant to the current page
//                                   if (val.currentPage > 3)
//                                     Padding(
//                                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                                       child: Text(
//                                         (val.currentPage - 2).toString(),
//                                         style: TextStyle(
//                                           fontWeight: (val.currentPage - 2) == val.currentPage ? FontWeight.bold : FontWeight.normal,
//                                           color: (val.currentPage - 2) == val.currentPage ? Color(0xffEE2724) : Colors.black,
//                                         ),
//                                       ),
//                                     ),
//                                   if (val.currentPage > 2)
//                                     Padding(
//                                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                                       child: Text(
//                                         (val.currentPage - 1).toString(),
//                                         style: TextStyle(
//                                           fontWeight: (val.currentPage - 1) == val.currentPage ? FontWeight.bold : FontWeight.normal,
//                                           color: (val.currentPage - 1) == val.currentPage ? Color(0xffEE2724) : Colors.black,
//                                         ),
//                                       ),
//                                     ),
//
//                                   Padding(
//                                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                                     child: Text(
//                                       val.currentPage.toString(),
//                                       style: TextStyle(
//                                         fontWeight: FontWeight.bold,
//                                         color: Color(0xffEE2724),
//                                       ),
//                                     ),
//                                   ),
//
//                                   // Make sure to check totalPages to prevent index out of bounds
//                                   if (val.currentPage < val.totalPages)
//                                     Padding(
//                                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                                       child: Text(
//                                         (val.currentPage + 1).toString(),
//                                         style: TextStyle(
//                                           fontWeight: (val.currentPage + 1) == val.currentPage ? FontWeight.bold : FontWeight.normal,
//                                           color: (val.currentPage + 1) == val.currentPage ? Color(0xffEE2724) : Colors.black,
//                                         ),
//                                       ),
//                                     ),
//
//                                   if (val.currentPage < val.totalPages - 1)
//                                     Padding(
//                                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                                       child: Text(
//                                         (val.currentPage + 2).toString(),
//                                         style: TextStyle(
//                                           fontWeight: (val.currentPage + 2) == val.currentPage ? FontWeight.bold : FontWeight.normal,
//                                           color: (val.currentPage + 2) == val.currentPage ? Color(0xffEE2724) : Colors.black,
//                                         ),
//                                       ),
//                                     ),
//
//                                   if (val.currentPage < val.totalPages - 3)
//                                     Padding(
//                                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                                       child: Text("..."),
//                                     ),
//                                   if (val.totalPages > 5)
//                                     Padding(
//                                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                                       child: Text(
//                                         val.totalPages.toString(),
//                                         style: TextStyle(
//                                           fontWeight: val.currentPage == val.totalPages ? FontWeight.bold : FontWeight.normal,
//                                           color: val.currentPage == val.totalPages ? Color(0xffEE2724) : Colors.black,
//                                         ),
//                                       ),
//                                     ),
//                                 ],
//                               ),
//                               SizedBox(width: 20),
//
//                               InkWell(
//                                 onTap: () {
//                                   val.nextPage();
//                                 },
//                                 child: Icon(Icons.arrow_forward_ios_outlined,size: 15,),
//                               ),
//                             ],
//                           ),
//                         );
//                       }
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }