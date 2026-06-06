import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/activityLogsProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activityLogs/widgets/activityLogPaginationWidget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';

class ActivityLogsTicketRisedScreen extends StatelessWidget {
  ActivityLogsTicketRisedScreen({super.key});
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

    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: whiteF4F4,
        body: Column(
          children: [
            sizedBoxHT16,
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
                                        width: width / 9,
                                        child: Text("Ticket Raised Date",
                                            style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width / 120)),
                                      ),
                                      SizedBox(
                                        width: width / 7,
                                        child: Text("Ticket Raised Time",
                                            style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width / 120)),
                                      ),
                                      SizedBox(
                                        width: width / 9,
                                        child: Text("Complaint Category",
                                            style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width / 120)),
                                      ),
                                      SizedBox(
                                        width: width / 8.5,
                                        child: Text("Complaint",
                                            style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width / 120)),
                                      ),
                                      SizedBox(
                                        width: width / 10,
                                        child: Text("Assigned to",
                                            style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width / 120)),
                                      ),
                                      SizedBox(
                                        width: width / 7,
                                        child: Text("Customer Message",
                                            style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width / 120)),
                                      ),
                                      SizedBox(
                                        width: width / 9,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Text("Status",
                                                style: GoogleFonts.poppins(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: width / 120)),
                                            const SizedBox(width: 8),
                                            Image.asset(
                                                "assets/images/sort icon.png",
                                                scale: height / 125),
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
                                              0: FixedColumnWidth(width / 19),
                                              // 1: FixedColumnWidth(width / 8),
                                              // 2: FixedColumnWidth(width / 9),
                                              1: FixedColumnWidth(width / 9),
                                              // 4: FixedColumnWidth(width / 7),
                                              // 5: FixedColumnWidth(width / 10),
                                              // 6: FixedColumnWidth(width / 9),
                                              // 7: FixedColumnWidth(width / 9),
                                              // 8: FixedColumnWidth(width / 9.5),
                                              // 9: FixedColumnWidth(width / 9.5),
                                              // 10: FixedColumnWidth(width / 9),
                                              // 11: FixedColumnWidth(width / 8),
                                              2: FixedColumnWidth(width / 9),
                                              3: FixedColumnWidth(width / 7),
                                              4: FixedColumnWidth(width / 9),
                                              5: FixedColumnWidth(width / 8.5),
                                              6: FixedColumnWidth(width / 10),
                                              7: FixedColumnWidth(width / 7),
                                              8: FixedColumnWidth(width / 9),
                                            },
                                            children: List.generate(
                                                tValue.activityLogsList.length,
                                                (index) {
                                              var activity = tValue
                                                  .activityLogsList[index];
                                              final complaint = activity
                                                  .complaintBrief
                                                  ?.trim();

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
                                                  // tableCellText(activity.customerRegion, width, height),
                                                  // tableCellText(activity.customerRoute, width, height),
                                                  tableCellText(
                                                      activity.agentName,
                                                      width,
                                                      height),
                                                  // tableCellText(activity.customerCategory, width, height),
                                                  // tableCellText(activity.customerName, width, height),
                                                  // tableCellText(activity.customerId, width, height),
                                                  // tableCellText(" ${activity.customerMainPhoneNumber}", width, height),
                                                  // tableCellText(activity.deliveryDay, width, height),
                                                  // tableCellText(activity.customerBuildingName, width, height),
                                                  // tableCellText(activity.customerFloorNo, width, height),
                                                  // tableCellText(activity.customerRoomNo, width, height),
                                                  tableCellText(activity.date,
                                                      width, height),
                                                  tableCellText(activity.time,
                                                      width, height),
                                                  tableCellText(
                                                      activity.mainIssue,
                                                      width,
                                                      height),
                                                  tableCellText(
                                                    complaint != null &&
                                                            complaint
                                                                .isNotEmpty &&
                                                            complaint != "-" &&
                                                            complaint
                                                                    .toLowerCase() !=
                                                                "null"
                                                        ? complaint
                                                        : activity.subIssue,
                                                    width,
                                                    height,
                                                  ),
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
                                                            sizedBoxWT5,
                                                            // Status change dropdown - only show when assigned to Customer Care
                                                            if (activity
                                                                    .assignedTo ==
                                                                "Customer Care")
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
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    const ActivityLogPaginationWidget(callType: "TICKET"),
                  ],
                ),
              ),
            ),
          ],
        ),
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
}

String formatDate(DateTime? date) {
  return date != null ? "${date.day}/${date.month}/${date.year}" : "From Date";
}
