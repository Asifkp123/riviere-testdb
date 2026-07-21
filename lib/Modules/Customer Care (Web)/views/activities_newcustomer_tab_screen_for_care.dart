import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/widgets/count_card.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../Widgets/paginationForCustomerCare/paginationForCustomerCare.dart';

class ActivitiesNewcustomerTabScreenForCare extends StatelessWidget {
  ActivitiesNewcustomerTabScreenForCare({super.key});

  final ValueNotifier<String?> selectedRouteNotifier =
      ValueNotifier<String?>(null);
  final ValueNotifier<String?> selectedNewStatus =
      ValueNotifier<String?>('Select Status');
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
      body: Consumer<CustomerCareWebMainProvider>(
        builder: (context, provider, child) {
          return Column(
            children: [
              sizedBoxHT8,
              Consumer<CustomerCareWebMainProvider>(
                builder: (context, value, child) {
                  int activeCustomerCount = value.activityList
                      .where((activity) =>
                          activity.customerStatus.toLowerCase() == "active")
                      .length;
                  int pendingCount =
                      value.activityList.length - activeCustomerCount;
                  return
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CountCard2(
                          title: "Total Enquiries",
                          // value: provider.activityList.length.toString(),
                          value: value.activityDocCount.toString(),

                        ),
                        CountCard2(
                          title: "Active",
                          // value: provider.resolvedCount.toString(),
                          value: value.newCustomer_ActiveCount.toString(),
                        ),
                        CountCard2(
                          title: "Pending",
                          value: value.newCustomer_PendingCount.toString(),
                        ),
                        InkWell(
                          onTap: () {
                            value.exportActivityReportToExcel("NEW CUSTOMER");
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
                                Image.asset("assets/web/images/excel icon.png",
                                    scale: 4.5),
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
                  //       width: width / 3.8,
                  //       decoration: BoxDecoration(
                  //           color: blueF3FF,
                  //           borderRadius: BorderRadius.circular(8)),
                  //       child: Padding(
                  //         padding: const EdgeInsets.only(bottom: 5,top: 5,left: 10),
                  //         child: Column(
                  //           mainAxisAlignment: MainAxisAlignment.center,
                  //           crossAxisAlignment: CrossAxisAlignment.start,
                  //           children: [
                  //             Text_Widget(
                  //                 text: "Total Enquiries",
                  //                 fontSize: width / 138,
                  //                 fontweight: FontWeight.w500),
                  //             sizedBoxHT5,
                  //             Text_Widget(
                  //                 text: value.activityDocCount.toString(),
                  //                 fontSize: width / 98,
                  //                 fontweight: FontWeight.w700,
                  //                 color: blue3F9D),
                  //           ],
                  //         ),
                  //       ),
                  //     ),
                  //     sizedBoxWT5,
                  //     Container(
                  //       height: height / 12.5,
                  //       width: width / 3.8,
                  //       decoration: BoxDecoration(
                  //           color: blueF3FF,
                  //           borderRadius: BorderRadius.circular(8)),
                  //       child: Padding(
                  //         padding: const EdgeInsets.only(bottom: 5,top: 5,left: 10),
                  //         child: Column(
                  //           mainAxisAlignment: MainAxisAlignment.center,
                  //           crossAxisAlignment: CrossAxisAlignment.start,
                  //           children: [
                  //             Text_Widget(
                  //                 text: "Active",
                  //                 fontSize: width / 138,
                  //                 fontweight: FontWeight.w500),
                  //             sizedBoxHT5,
                  //             Text_Widget(
                  //                 text: value.newCustomer_ActiveCount.toString(),
                  //                 fontSize: width / 98,
                  //                 fontweight: FontWeight.w700,
                  //                 color: blue3F9D),
                  //           ],
                  //         ),
                  //       ),
                  //     ),
                  //     sizedBoxWT5,
                  //     Container(
                  //       height: height / 12.5,
                  //       width: width / 3.8,
                  //       decoration: BoxDecoration(
                  //           color: blueF3FF,
                  //           borderRadius: BorderRadius.circular(8)),
                  //       child: Padding(
                  //         padding: const EdgeInsets.only(bottom: 5,top: 5,left: 10),
                  //         child: Column(
                  //           mainAxisAlignment: MainAxisAlignment.center,
                  //           crossAxisAlignment: CrossAxisAlignment.start,
                  //           children: [
                  //             Text_Widget(
                  //                 text: "Pending",
                  //                 fontSize: width / 138,
                  //                 fontweight: FontWeight.w500),
                  //             sizedBoxHT5,
                  //             Text_Widget(
                  //                 text: value.newCustomer_PendingCount.toString(),
                  //                 fontSize: width / 98,
                  //                 fontweight: FontWeight.w700,
                  //                 color: blue3F9D),
                  //           ],
                  //         ),
                  //       ),
                  //     ),
                  //     sizedBoxWT5,
                  //     InkWell(
                  //       onTap: () {
                  //         value.exportActivityReportToExcel("NEW CUSTOMER");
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
                  //             Image.asset("assets/web/images/excel icon.png",
                  //                 scale: 4.5),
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: width / 19,
                                          child: Text(
                                            "  SL.No",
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
                                            "Agent",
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
                                          width: width / 10,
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
                                          width: width / 9.5,
                                          child: Text(
                                            "Address",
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
                                        SizedBox(
                                          width: width / 7,
                                          child: Text(
                                            "Date Of Enquiry",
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
                                            "Follow Up Date",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 8.5,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                "5 Gallon Water",
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 120,
                                                ),
                                              ),
                                              SizedBox(width: 8),
                                              Image.asset(
                                                  "assets/web/images/sort icon.png",
                                                  scale: height / 125),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 9,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Mini Dispenser",
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 120,
                                                ),
                                              ),
                                              SizedBox(width: 8),
                                              Image.asset(
                                                  "assets/web/images/sort icon.png",
                                                  scale: height / 125),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 10,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Assigned to",
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 120,
                                                ),
                                              ),
                                              SizedBox(width: 8),
                                              Image.asset(
                                                  "assets/web/images/sort icon.png",
                                                  scale: height / 125),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 10,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Customer Status",
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 120,
                                                ),
                                              ),
                                              SizedBox(width: 8),
                                              Image.asset(
                                                  "assets/web/images/sort icon.png",
                                                  scale: height / 125),
                                            ],
                                          ),
                                        ),
                                        // SizedBox(
                                        //   width: width / 10,
                                        //   child: Text(
                                        //     "Call",
                                        //     style: GoogleFonts.poppins(
                                        //       color: Colors.black,
                                        //       fontWeight: FontWeight.w500,
                                        //       fontSize: width / 120,
                                        //     ),
                                        //   ),
                                        // ),
                                      ],
                                    ),
                                  ),
                                  Flexible(
                                    fit: FlexFit.tight,
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.vertical,
                                      child:
                                          Consumer<CustomerCareWebMainProvider>(
                                        builder: (context, tVal, _) {
                                          if (tVal.isLoadingFetchActivity) {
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
                                          else if (tVal.activityList.isEmpty) {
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
                                                0: FixedColumnWidth(width / 19),
                                                1: FixedColumnWidth(width / 8),
                                                2: FixedColumnWidth(width / 9),
                                                3: FixedColumnWidth(width / 9),
                                                4: FixedColumnWidth(width / 7),
                                                5: FixedColumnWidth(width / 10),
                                                6: FixedColumnWidth(width / 9),
                                                7: FixedColumnWidth(width / 9),
                                                8: FixedColumnWidth(width / 9.5),
                                                9: FixedColumnWidth(width / 9.5),
                                                10: FixedColumnWidth(width / 9),
                                                11: FixedColumnWidth(width / 8),
                                                12: FixedColumnWidth(width / 9),
                                                13: FixedColumnWidth(width / 7),
                                                14: FixedColumnWidth(width / 9),
                                                15: FixedColumnWidth(width / 8.5),
                                                16: FixedColumnWidth(width / 9),
                                                17: FixedColumnWidth(width / 10),
                                                18: FixedColumnWidth(width / 10),
                                                19: FixedColumnWidth(width / 10),
                                              },
                                              children: List.generate(
                                                  tVal.activityList.length,
                                                      (index) {
                                                    var activity =
                                                    tVal.activityList[index];
                                                    Color colorRow = index.isEven
                                                        ? Colors.white
                                                        : whiteF4F4;
                                                    return TableRow(
                                                      decoration: BoxDecoration(
                                                        color: colorRow,
                                                      ),
                                                      children: [
                                                        tableCellText(('       ${activity.sl}').toString(), width, height, customHeight: height / 20),

                                                        tableCellText(
                                                            activity.agentName,
                                                            width,
                                                            height),
                                                        tableCellText(
                                                            activity.customerRegion,
                                                            width,
                                                            height),
                                                        tableCellText(
                                                            activity.customerRoute,
                                                            width,
                                                            height),
                                                        tableCellText(
                                                            activity.customerName,
                                                            width,
                                                            height),
                                                        tableCellText(
                                                            activity.customerId,
                                                            width,
                                                            height),
                                                        // tableCellText(
                                                        //     "+ ${activity.customerPhoneNumber}",
                                                        //     width,
                                                        //     height),
                                                        tableCellText("${activity.customerPhoneNumber[0]}", width, height),

                                                        tableCellText(
                                                            activity.deliveryDay.join(', '),
                                                            width,
                                                            height),
                                                        tableCellText(
                                                            activity.dsrBottles,
                                                            width,
                                                            height),
                                                        tableCellText(
                                                            "${activity.streetName},${activity.mainRoad},${activity.landMark}",
                                                            width,
                                                            height),
                                                        tableCellText(
                                                            activity
                                                                .customerBuildingName,
                                                            width,
                                                            height),
                                                        tableCellText(
                                                            activity.customerFloorNo,
                                                            width,
                                                            height),
                                                        tableCellText(
                                                            activity.customerRoomNo,
                                                            width,
                                                            height),
                                                        tableCellText(activity.date,
                                                            width, height),
                                                        tableCellText(
                                                            activity.deliveryDate,
                                                            width,
                                                            height),
                                                        tableCellText(
                                                            activity.fiveGallon,
                                                            width,
                                                            height),
                                                        tableCellText(
                                                            activity.minidispenser,
                                                            width,
                                                            height),
                                                        tableCellText(
                                                            activity.assignedTo,
                                                            width,
                                                            height),
                                                        TableCell(
                                                          child: Container(
                                                            alignment:
                                                            Alignment.centerLeft,
                                                            height: height / 15,
                                                            child: Container(
                                                              width: width / 18,
                                                              height: height / 26,
                                                              decoration:
                                                              BoxDecoration(
                                                                color: activity
                                                                    .customerStatus
                                                                    .toLowerCase() ==
                                                                    "active"
                                                                    ? webFC7
                                                                    : webBC8,
                                                                borderRadius:
                                                                BorderRadius
                                                                    .circular(12),
                                                              ),
                                                              child: Center(
                                                                child: Text_Widget(
                                                                  text: activity
                                                                      .customerStatus,
                                                                  fontSize:
                                                                  width / 135,
                                                                  color: Colors.black,
                                                                  fontweight:
                                                                  FontWeight.w500,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        // TableCell(
                                                        //   child: Container(
                                                        //     alignment: Alignment.centerLeft,
                                                        //     height: height / 15,
                                                        //     child: Container(
                                                        //       width: width / 18,
                                                        //       height: height / 26,
                                                        //       decoration:
                                                        //       BoxDecoration(
                                                        //         color:
                                                        //         Colors.blueAccent,
                                                        //         borderRadius:
                                                        //         BorderRadius
                                                        //             .circular(8),
                                                        //       ),
                                                        //       child: Center(
                                                        //         child: Text_Widget(
                                                        //           text: "Call",
                                                        //           fontSize:
                                                        //           width / 135,
                                                        //           color: Colors.white,
                                                        //         ),
                                                        //       ),
                                                        //     ),
                                                        //   ),
                                                        // ),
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
                        child: PaginationWidget(callType: "NEW CUSTOMER"),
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
            fontSize: width / 135,
          ),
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
