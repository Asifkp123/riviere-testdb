import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../Widgets/paginationForCustomerCare/paginationForCustomerCare.dart';
import '../modalClass/modals.dart';
import 'PendingTasksForCustomerCare/pending_task_location_task_widget.dart';
import 'PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';

class ActivitiesPhoneordersTabScreenForCare extends StatelessWidget {
  ActivitiesPhoneordersTabScreenForCare({super.key});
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
                      buildDropdownField( 'Select Product',
                          provider.complaintCategoryList.map((e) => e.complaintName,).toList(),
                          provider.selectedActivityComplaint,
                              (value) {
                            print("Selected Complaint: $value");
                          }, width/9.3,height/17,baseIconSize,baseFontSize),
                      sizedBoxWT5,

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
                          provider.fetchInitalActivitySearch("PHONEORDER");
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
                          provider.resetAndFetchActivities("PHONEORDER");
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
                builder: (context,value,child) {
                  int deliveredCount = value.activityList
                      .where((activity) => activity.customerStatus.trim().toLowerCase() == "delivered")
                      .length;

                  int cancelledCount = value.activityList
                      .where((activity) => activity.customerStatus.trim().toLowerCase() == "cancelled")
                      .length;

                  int pendingCount = value.activityList
                      .where((activity) => activity.customerStatus.trim().toLowerCase() == "pending")
                      .length;


                  return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: height/12.5,
                        width: width/4.8,
                        decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(8)
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Column(mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(text: "Total Orders", fontSize: width/138,fontweight: FontWeight.w500,),
                              sizedBoxHT5,
                              Text_Widget(text: value.activityDocCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                            ],
                          ),
                        ),
                      ),
                      sizedBoxWT5,
                      Container(
                        height: height/12.5,
                        width: width/4.8,
                        decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(8)
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Column(mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(text: "Delivered Orders", fontSize: width/138,fontweight: FontWeight.w500,),
                              sizedBoxHT5,
                              Text_Widget(text: deliveredCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                            ],
                          ),
                        ),
                      ),
                      sizedBoxWT5,
                      Container(
                        height: height/12.5,
                        width: width/4.8,
                        decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(8)
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Column(mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(text: "Pending Orders", fontSize: width/138,fontweight: FontWeight.w500,),
                              sizedBoxHT5,
                              Text_Widget(text: pendingCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                            ],
                          ),
                        ),
                      ),
                      sizedBoxWT5,
                      Container(
                        height: height/12.5,
                        width: width/4.8,
                        decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(8)
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Column(mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(text: "Cancelled Orders", fontSize: width/138,fontweight: FontWeight.w500,),
                              sizedBoxHT5,
                              Text_Widget(text:cancelledCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                            ],
                          ),
                        ),
                      ),
                      sizedBoxWT5,
                      InkWell(
                        onTap: () {
                          value.exportActivityReportToExcel("PHONEORDER",);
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
                                        borderRadius: BorderRadius.circular(8)
                                    ),
                                    height: 54,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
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
                                        ...val.accessoriesListNew.map((product) {
                                          return SizedBox(
                                            width: screenWidth / 9,
                                            child: Text(
                                              product.productName,
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: screenWidth / 120,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          );
                                        }).toList(),
                                        ...val.petBottlesListNew.map((product) {
                                          return SizedBox(
                                            width: screenWidth / 9,
                                            child: Text(
                                              product.productName,
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: screenWidth / 120,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          );
                                        }).toList(),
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
                                        SizedBox(
                                          width: width / 10,
                                          child: Text(
                                            "Call",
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
                                          return Table(
                                            columnWidths: {
                                              0: FixedColumnWidth(width / 19), // SL.No
                                              1: FixedColumnWidth(width / 8),  // Region
                                              2: FixedColumnWidth(width / 9),  // Route
                                              3: FixedColumnWidth(width / 9),  // Agent Name
                                              4: FixedColumnWidth(width / 7),  // Customer type
                                              5: FixedColumnWidth(width / 10), // Customer Name
                                              6: FixedColumnWidth(width / 9),  // Customer ID
                                              7: FixedColumnWidth(width / 9),  // Mobile Number
                                              8: FixedColumnWidth(width / 9.5), // Service Day
                                              9: FixedColumnWidth(width / 9.5), // DSR Bottles
                                              10: FixedColumnWidth(width / 9), // Building Name
                                              11: FixedColumnWidth(width / 8), // Floor Number
                                              12: FixedColumnWidth(width / 9), // Room Number
                                              // Dynamic widths for Accessories products (starting at index 13)
                                              for (int i = 0; i < val.accessoriesListNew.length; i++)
                                                13 + i: FixedColumnWidth(screenWidth / 9),
                                              // Dynamic widths for Pet Bottles products
                                              for (int i = 0; i < val.petBottlesListNew.length; i++)
                                                13 + val.accessoriesListNew.length + i: FixedColumnWidth(screenWidth / 9),
                                              // Static widths for remaining columns
                                              13 + val.accessoriesListNew.length + val.petBottlesListNew.length: FixedColumnWidth(width / 10), // Payment Type
                                              14 + val.accessoriesListNew.length + val.petBottlesListNew.length: FixedColumnWidth(width / 10), // Urgent Order
                                              15 + val.accessoriesListNew.length + val.petBottlesListNew.length: FixedColumnWidth(width / 10), // Date Of Order
                                              16 + val.accessoriesListNew.length + val.petBottlesListNew.length: FixedColumnWidth(width / 10), // Time Of Order
                                              17 + val.accessoriesListNew.length + val.petBottlesListNew.length: FixedColumnWidth(width / 10), // Customer Message
                                              18 + val.accessoriesListNew.length + val.petBottlesListNew.length: FixedColumnWidth(width / 10), // Assigned To
                                              19 + val.accessoriesListNew.length + val.petBottlesListNew.length: FixedColumnWidth(width / 10), // Date Of Delivery
                                              20 + val.accessoriesListNew.length + val.petBottlesListNew.length: FixedColumnWidth(width / 10), // Edit
                                              21 + val.accessoriesListNew.length + val.petBottlesListNew.length: FixedColumnWidth(width / 9),  // Delivery Status
                                              22 + val.accessoriesListNew.length + val.petBottlesListNew.length: FixedColumnWidth(width / 10), // Call
                                            },
                                            children: List.generate(tValue.activityList.length, (index) {
                                              var activity = tValue.activityList[index];

                                              Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                              return TableRow(
                                                decoration: BoxDecoration(color: colorRow),
                                                children: [
                                                  tableCellText((activity.sl).toString(), width, height, customHeight: height / 20),
                                                  tableCellText(activity.customerRegion, width, height),
                                                  tableCellText(activity.customerRoute, width, height),
                                                  tableCellText(activity.agentName, width, height),
                                                  tableCellText(activity.customerCategory, width, height),
                                                  tableCellText(activity.customerName, width, height),
                                                  tableCellText(activity.customerId, width, height),
                                                  tableCellText("+ ${activity.customerPhoneNumber}", width, height),
                                                  tableCellText(activity.deliveryDay, width, height),
                                                  tableCellText(activity.dsrBottles, width, height),

                                                  tableCellText(activity.customerBuildingName, width, height),
                                                  tableCellText(activity.customerFloorNo, width, height),
                                                  tableCellText(activity.customerRoomNo, width, height),
                                                  // Accessories quantities
                                                  for (var product in val.accessoriesListNew)
                                                    tableCellText(
                                                          () {
                                                        // print('Checking actitvity productId: ${product.productId}'); // Debug print
                                                        var matchedProduct = activity.productModel.firstWhere(
                                                              (p) => p.productID == product.productId,
                                                          orElse: () => SelectedProduct(productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                                        );
                                                        // print('actitvity product name : ${matchedProduct.productName}'); // Debug print
                                                        // print(' actitvity product : ${matchedProduct.quantity}'); // Debug print

                                                        return matchedProduct.quantity == 0 ? "-------" : matchedProduct.quantity.toString();
                                                      }(),
                                                      screenWidth,
                                                      screenHeight,
                                                    ),
                                                  // Pet Bottles quantities
                                                  for (var product in val.petBottlesListNew)
                                                    tableCellText(
                                                          () {
                                                        // print('accessoriesListNew actitvity productId: ${product.productId}');
                                                        //
                                                        // // Print all productIds from activity.productModel
                                                        // for (var modelProduct in activity.productModel) {
                                                        //   print('activity.productModel  actitvity productId: ${modelProduct.productName}');
                                                        // }
                                                        // print('Checking  actitvityactitvity productId: ${product.productId}'); // Debug print
                                                        var matchedProduct = activity.productModel.firstWhere(
                                                              (p) => p.productID == product.productId,
                                                          orElse: () => SelectedProduct(productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                                        );
                                                        return matchedProduct.quantity == 0 ? "-------" : matchedProduct.quantity.toString();
                                                      }(),
                                                      screenWidth,
                                                      screenHeight,
                                                    ),
                                                  tableCellText(activity.paymentType, width, height),
                                                  tableCellText(activity.urgentOrder ? "Yes" : "No", width, height),
                                                  tableCellText(activity.date, width, height),
                                                  tableCellText(activity.time, width, height),
                                                  tableCellText(activity.customerMessage, width, height),
                                                  tableCellText(activity.assignedTo, width, height),
                                                  tableCellText(activity.phoneOrderDeliveryDate, width, height),
                                                  Consumer<CustomerCareWebMainProvider>(
                                                    builder: (context, value2, child) {
                                                      return TableCell(
                                                        child: InkWell(
                                                          onTap: () async {
                                                            print("pressed edit button");
                                                            var customers = await value2.fetchCustomerDetails(activity.customerPhoneNumber);
                                                            if (customers != null && value2.customerDetails != null) {
                                                              String? region = customers.first['REGION']; // Use first customer's region
                                                              String? cusID = customers.first['CUSTOMER_ID'];
                                                              callNext(
                                                                PhoneOrderPage_CustomerCareWeb(
                                                                  region: region!,
                                                                  cusID: cusID!,
                                                                  docID: activity.id,
                                                                  isEdit: true,
                                                                ),
                                                                context,
                                                              );

                                                              print(activity.id + "editing id");
                                                            }
                                                            value2.updateActivityPhoneOrder(activity);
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
                                                      );
                                                    },
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Container(
                                                        width: width / 18,
                                                        height: height / 26,
                                                        decoration: BoxDecoration(
                                                          color:activity.customerStatus.trim().toLowerCase() == "delivered" ?   webFC7:webBC8,
                                                          // color: index == 1 || index == 2 ? webBC8 : webFC7,
                                                          borderRadius: BorderRadius.circular(12),
                                                        ),
                                                        child: Center(
                                                          child: Text_Widget(
                                                            // text: index == 1 || index == 2 ? "Delivered" : "Cancelled",
                                                            text:activity.customerStatus,
                                                            fontSize: width / 135,
                                                            color: Colors.black,
                                                            fontweight: FontWeight.w500,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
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
                                                            text: "Call",
                                                            fontSize: width / 135,
                                                            color: Colors.white,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            }),
                                          );
                                        },
                                      ),
                                    ),
                                  )],
                              ),
                            );
                          },
                        ),
                      ),
                      PaginationWidget(callType: "PHONEORDER")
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
// Flexible(
//   fit: FlexFit.tight,
//   child: Consumer<MainProvider>(
//       builder: (context, val, child) {
//         return SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Container(
//                 decoration: BoxDecoration(
//                     color: tableblue,
//                     borderRadius: BorderRadius.circular(8)
//                 ),
//                 height: 54,
//                 // width: width,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     SizedBox(
//                       width: width / 19,
//                       child: Text(
//                         "SL.No",
//                         style: GoogleFonts.poppins(
//                           color:Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     // SizedBox(
//                     //   width: width / 9,
//                     //   child: Center(
//                     //     child: Text(
//                     //       "Customer ID",
//                     //       style: GoogleFonts.poppins(
//                     //         color: primary,
//                     //         fontWeight: FontWeight.w500,
//                     //         fontSize: width / 100,
//                     //       ),
//                     //     ),
//                     //   ),
//                     // ),
//                     SizedBox(
//                       width: width / 8,
//                       child: Text(
//                         "Region",
//                         style: GoogleFonts.poppins(
//                           color:Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 9,
//                       child: Text(
//                         "Route",
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),),
//                     SizedBox(
//                       width: width / 9,
//                       child:  Text(
//                           style: GoogleFonts.poppins(
//                             color: Colors.black,
//                             fontWeight: FontWeight.w500,
//                             fontSize: width/ 120,
//                           ),
//                           "Agent Name"),
//                     ),
//                     SizedBox(
//                       width: width / 7,
//                       child: Text(
//                           style: GoogleFonts.poppins(
//                             color: Colors.black,
//                             fontWeight: FontWeight.w500,
//                             fontSize: width/ 120,
//                           ),
//                           "Customer type"),
//                     ),
//
//
//                     SizedBox(
//                       width: width / 10,
//                       child: Text(
//                         "Customer Name",
//                         style: GoogleFonts.poppins(
//                           color:Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: width/ 9,
//                       child: Text(
//                         "Customer ID",
//                         style: GoogleFonts.poppins(
//                           color:Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//
//
//                     SizedBox(
//                       width: width / 9,
//                       child: Text(
//                         "Mobile Number",
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 9.5,
//                       child: Text(
//                         "Service Day",
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 9.5,
//                       child: Text(
//                         "DSR Bottles",
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 9,
//                       child: Text(
//                         "Building Name",
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 8,
//                       child: Text(
//                         "Floor Number",
//                         style: GoogleFonts.poppins(
//                           color:Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 9,
//                       child: Text(
//                         "Room Number",
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 7,
//                       child: Text(
//                         "5 Gallon Bottle",
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     // SizedBox(
//                     //   width: width / 9,
//                     //   child: Text(
//                     //     "Dispenser",
//                     //     style: GoogleFonts.poppins(
//                     //       color:Colors.black,
//                     //       fontWeight: FontWeight.w500,
//                     //       fontSize: width/ 120,
//                     //     ),
//                     //   ),
//                     // ),
//                     SizedBox(
//                       width: width / 8.5,
//                       child: Text(
//                         "Hot&Cool Dispenser",
//                         style: GoogleFonts.poppins(
//                           color:Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 9,
//                       child: Text(
//                         "Mini Water Dispenser",
//                         style: GoogleFonts.poppins(
//                           color:Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 10,
//                       child: Text(
//                         "Bottle Rak",
//                         style: GoogleFonts.poppins(
//                           color:Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     // SizedBox(
//                     //   width: width / 10,
//                     //   child: Text(
//                     //     "Other",
//                     //     style: GoogleFonts.poppins(
//                     //       color: Colors.black,
//                     //       fontWeight: FontWeight.w500,
//                     //       fontSize: width/ 120,
//                     //     ),
//                     //   ),
//                     // ),
//                     SizedBox(
//                       width: width / 10,
//                       child: Text(
//                         "Payment Type",
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 10,
//                       child: Text(
//                         "Urgent Order",
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 10,
//                       child: Text(
//                         "Date Of Order",
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 10,
//                       child: Text(
//                         "Time Of Order",
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 10,
//                       child: Text(
//                         "Customer Message",
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 10,
//                       child: Text(
//                         "Assigned To",
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 10,
//                       child: Text(
//                         "Date Of Delivery",
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 10,
//                       child: Text(
//                         "Edit",
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 9,
//                       child: Row(mainAxisAlignment: MainAxisAlignment.start,
//                         children: [
//                           Text(
//                             "Delivery Status",
//                             style: GoogleFonts.poppins(
//                               color: Colors.black,
//                               fontWeight: FontWeight.w500,
//                               fontSize:  width/ 120,
//                             ),
//                           ),
//                           SizedBox(
//                             width:8,
//                           ),
//                           Image.asset("assets/images/sort icon.png",scale: height/125,)
//                         ],
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 10,
//                       child: Text(
//                         "Call",
//                         style: GoogleFonts.poppins(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: width/ 120,
//                         ),
//                       ),
//                     ),
//                     Scrollbar(
//                       controller: verticalScrollCT,
//                       scrollbarOrientation:
//                       ScrollbarOrientation.right,
//                       thumbVisibility: true,
//                       thickness: 8,
//                       child: SingleChildScrollView(
//                         controller: verticalScrollCT,
//                         physics:
//                         const BouncingScrollPhysics(),
//                         padding:
//                         const EdgeInsets.only(left: 8),
//                         scrollDirection: Axis.vertical,
//                         child: child,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Flexible(
//                 fit: FlexFit.tight,
//                 child: SingleChildScrollView(
//                     scrollDirection: Axis.vertical,
//                     child: Consumer<CustomerCareWebMainProvider>(
//                         builder: (context, tValue, _) {
//                           if (tValue.activityList.isEmpty) {
//                             return Container(
//                               height: height / 2,
//                               width: width,
//                               alignment: Alignment.center,
//                               child: Column(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Text(
//                                     "No records found",
//                                     style: GoogleFonts.poppins(
//                                       color: Colors.black54,
//                                       fontWeight: FontWeight.w500,
//                                       fontSize: width / 80,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           }
//                       return Table(
//                         columnWidths: {
//                           0: FixedColumnWidth(width / 19),
//                           1: FixedColumnWidth(width / 8),
//                           2: FixedColumnWidth(width / 9),
//                           3: FixedColumnWidth(width / 9),
//                           4: FixedColumnWidth(width / 7),
//                           5: FixedColumnWidth(width / 10),
//                           6: FixedColumnWidth(width / 9),
//                           7: FixedColumnWidth(width / 9),
//                           8: FixedColumnWidth(width / 9.5),
//                           9:FixedColumnWidth(width/9.5),
//                           10:FixedColumnWidth(width/9),
//                           11:FixedColumnWidth(width/8),
//                           12:FixedColumnWidth(width/7),
//                           // 13:FixedColumnWidth(width/7),
//                           13:FixedColumnWidth(width/9),
//                           14:FixedColumnWidth(width/8.5),
//                           15:FixedColumnWidth(width/9),
//                           16:FixedColumnWidth(width/10),
//                           // 17:FixedColumnWidth(width/10),
//                           17:FixedColumnWidth(width/10),
//                           18:FixedColumnWidth(width/10),
//                           19:FixedColumnWidth(width/10),
//                           20:FixedColumnWidth(width/10),
//                           21:FixedColumnWidth(width/10),
//                           22:FixedColumnWidth(width/10),
//                           23:FixedColumnWidth(width/10),
//                           24:FixedColumnWidth(width/10),
//                           25:FixedColumnWidth(width/9),
//                           26:FixedColumnWidth(width/10),
//                         },
//                         children:List.generate(tValue.activityList.length, (index) {
//
//                           var activity=tValue.activityList[index];
//                           print("mmmmmmmmmm ${activity.assignedTo}");
//                           print("kmkk ${activity.deliveryDate}");
//
//                           Color colorRow = index.isEven ? Colors.white : whiteF4F4;
//                           return TableRow(
//                             decoration: BoxDecoration(
//                               color: colorRow,
//                             ),
//
//                             children: [
//
//                               tableCellText((activity.sl).toString(), width, height, customHeight: height / 20),
//                               tableCellText(activity.customerRegion, width, height),
//                               tableCellText(activity.customerRoute, width, height),
//                               tableCellText(activity.agentName, width, height),
//                               tableCellText(activity.customerCategory, width, height),
//                               tableCellText(activity.customerName, width, height),
//                               tableCellText(activity.customerId, width, height),
//                               tableCellText("+ ${activity.customerPhoneNumber}", width, height),
//                               tableCellText(activity.deliveryDay, width, height),
//                               tableCellText(activity.dsrBottles, width, height),
//
//                               tableCellText(activity.customerBuildingName, width, height),
//                               tableCellText(activity.customerFloorNo, width, height),
//                               tableCellText(activity.customerRoomNo, width, height),
//                               tableCellText(activity.fiveGallon, width, height),
//                               tableCellText(activity.hotcoolDispenser, width, height),
//                               tableCellText(activity.minidispenser, width, height),
//                               tableCellText(activity.bottleRack, width, height),
//
//                               tableCellText(activity.paymentType, width, height),
//                               // tableCellText(activity.urgentOrder.toString(), width, height),
//                               tableCellText(activity.urgentOrder ? "Yes" : "No", width, height),
//                               tableCellText(activity.date, width, height),
//                               tableCellText(activity.time, width, height),
//                               tableCellText(activity.customerMessage, width, height),
//                               tableCellText(activity.assignedTo, width, height),
//                               tableCellText(activity.deliveryDate, width, height),
//
//                               TableCell(
//                                 child: Container(
//                                   alignment: Alignment.centerLeft,
//                                   height: height / 15,
//                                   child: Container(
//                                     width: width/18,
//                                     height: height/26,
//                                     decoration: BoxDecoration(
//                                       color: Colors.blueAccent,
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                     child: Center(
//                                         child: Text_Widget(text: "Edit", fontSize: width/ 135,color: Colors.white,)
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               TableCell(
//                                 child: Container(
//                                   alignment: Alignment.centerLeft,
//                                   height: height / 15,
//                                   child: Container(
//                                     width: width/18,
//                                     height: height/26,
//                                     decoration: BoxDecoration(
//                                       color: index==1||index==2?webBC8:webFC7,
//                                       borderRadius: BorderRadius.circular(12),
//                                     ),
//                                     child: Center(
//                                         child: Text_Widget(text:index==1||index==2? "Delivered":"Cancelled", fontSize:  width/ 135,color: Colors.black,fontweight: FontWeight.w500,)
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               TableCell(
//                                 child: Container(
//                                   alignment: Alignment.centerLeft,
//                                   height: height / 15,
//                                   child: Container(
//                                     width: width/18,
//                                     height: height/26,
//                                     decoration: BoxDecoration(
//                                       color: Colors.blueAccent,
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                     child: Center(
//                                         child: Text_Widget(text: "Call", fontSize: width/ 135,color: Colors.white,)
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           );
//                         }),
//
//                       );
//
//                     })),
//               ),
//             ],
//           ),
//         );
//       }
//   ),
// ),