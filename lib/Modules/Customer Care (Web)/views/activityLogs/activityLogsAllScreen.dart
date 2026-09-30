import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/activityLogsProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activityLogs/widgets/activityLogPaginationWidget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/modalClass/activityModel.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';

class ActivityLogsAllScreen extends StatelessWidget {
  ActivityLogsAllScreen({super.key});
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
                                        width: width / 10,
                                        child: Text("Added Date&Time",
                                            style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width / 120)),
                                      ),
                                      SizedBox(
                                        width: width / 10,
                                        child: Text("Order Number ",
                                            style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width / 120)),
                                      ),
                                      SizedBox(
                                        width: width / 10,
                                        child: Text("Call Type",
                                            style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width / 120)),
                                      ),
                                      SizedBox(
                                        width: width / 10,
                                        child: Text("Agent Name",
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
                                        width: width / 6.5,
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
                                                "assets/web/images/sort icon.png",
                                                scale: height / 125),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        width: width / 9,
                                        child: Text(" Date&Time",
                                            style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width / 120)),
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
                                              1: FixedColumnWidth(width / 10),
                                              2: FixedColumnWidth(width / 10),
                                              3: FixedColumnWidth(width / 10),
                                              4: FixedColumnWidth(width / 10),
                                              5: FixedColumnWidth(width / 10),
                                              6: FixedColumnWidth(width / 7),
                                              7: FixedColumnWidth(width / 6.5),
                                              8: FixedColumnWidth(width / 9),
                                            },
                                            children: List.generate(
                                                tValue.activityLogsList.length,
                                                    (index) {

                                                  var activity = tValue
                                                      .activityLogsList[index];
                                                  final status = _getStatusText(activity).trim().toLowerCase();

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
                                                          '${activity.date} ${activity.time}',
                                                          width,
                                                          height),
                                                      tableCellText(
                                                          activity.orderNumber.isEmpty?"-":activity.orderNumber,
                                                          width,
                                                          height),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: height / 15,
                                                          child: Column(
                                                            mainAxisAlignment: MainAxisAlignment.center,
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              Text(
                                                                activity.callType,
                                                                style: GoogleFonts.poppins(
                                                                    color: Colors.black,
                                                                    fontWeight: FontWeight.w500,
                                                                    fontSize: width / 135),
                                                              ),
                                                              if ((activity.callType.trim().toUpperCase() == 'PHONEORDER' ||
                                                                      activity.callType.trim().toUpperCase() == 'PHONE ORDER' ||
                                                                      activity.callType.trim().toUpperCase() == 'PHONE_ORDER' ||
                                                                      activity.callType.trim().toUpperCase() == 'PHONEORDERS' ||
                                                                      activity.callType.trim().toUpperCase() == 'PHONE_ORDERS' ||
                                                                      activity.callType.trim().toUpperCase() == 'PHONE ORDERS') &&
                                                                  (activity.paymentType.trim().toUpperCase() == 'BANK TRANSFER' ||
                                                                       activity.paymentType.trim().toUpperCase() == 'PAYMENT LINK' ||
                                                                      activity.paymentType == 'Bank Transfer') &&
                                                                  activity.referenceCode.isNotEmpty)
                                                                Text(
                                                                  'Ref Code: ${activity.referenceCode}',
                                                                  style: GoogleFonts.poppins(
                                                                      color: grey5454,
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: width / 150),
                                                                ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      tableCellText(
                                                          activity.agentName,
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
                                                          activity.customerMessage.isEmpty?"-":activity.customerMessage,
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
                                                                // Dynamic Status badge using correspondedStatus
                                                                Container(
                                                                  width: width / 15,
                                                                  height:
                                                                  height / 26,
                                                                  decoration:
                                                                  BoxDecoration(
                                                                    color: status == "completed" || status == "delivered"
                                                                        ? const Color(0xFF4CAF50) // Green
                                                                        : status == "cancelled"
                                                                        ? const Color(0xFFC62828) // Red
                                                                        : status == "pending"
                                                                        ? const Color(0xFFFFCC80) // Orange
                                                                        : status == "reschedule"
                                                                        ? const Color(0xFF78909C) // Blue Grey
                                                                        : const Color(0xFF91C4BF), // Default
                                                                    borderRadius: BorderRadius.circular(12),
                                                                  ),
                                                                  child: Center(
                                                                    child:
                                                                    Text_Widget(
                                                                      text: _getStatusText(activity),
                                                                      fontSize:
                                                                      width /
                                                                          135,
                                                                      color: Colors
                                                                          .white,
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
                                                                          _getDialogStatus(activity),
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
                                                      tableCellText(
                                                          activity.statusActionDateTime.isEmpty?"-":activity.statusActionDateTime,
                                                          width,
                                                          height),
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
                    const ActivityLogPaginationWidget(callType: "ALL"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getStatusText(ActivityModel activity) {
    switch (activity.callType.toUpperCase().trim()) {
      case 'CALL_BACK':
        return activity.calledStatus;
      case 'TICKET':
        return activity.otherCallStatus;
      case 'PHONEORDER':
        final status = activity.phoneOrderDeliveryStatus.toUpperCase().trim();
        return status == "PENDING"
            ? "Pending"
            : status == "ATTENDING"
                ? "Attending"
                : status == "CANCELLED"
                    ? "Cancelled"
                    : status == "RESCHEDULED"
                        ? "Rescheduled"
                        : "Delivered";
      case 'SHIFT_LOCATION':
        return activity.otherCallStatus;
      case 'PRODUCT RETURN':
      case 'RETURN PRODUCT':
      case 'RETURN_PRODUCT':
        final retStatus = activity.returnStatus.toUpperCase().trim();
        return retStatus == "PENDING"
            ? "Pending"
            : (retStatus == "CANCELLED" || retStatus == "CANCELED")
                ? "Cancelled"
                : (retStatus == "RESCHEDULED" || retStatus == "RESCHEDULE")
                    ? "Rescheduled"
                    : retStatus == "COMPLETED"
                        ? "Completed"
                        : activity.returnStatus.isEmpty
                            ? "Pending"
                            : activity.returnStatus;
      case 'OTHERCALL':
        return activity.otherCallStatus;
      case 'NEW_CONNECTION':
      case 'SERVICE_REQUEST':
      case 'NEW CUSTOMER':
        return activity.customerStatus.isEmpty || activity.customerStatus == "-" ? "N/A" : activity.customerStatus;
      default:
        return activity.correspondedStatus;
    }
  }

  String _getDialogStatus(ActivityModel activity) {
    switch (activity.callType.toUpperCase().trim()) {
      case 'CALL_BACK':
        return activity.calledStatus;
      case 'TICKET':
        return activity.otherCallStatus;
      case 'PHONEORDER':
        return activity.otherCallStatus;
      case 'SHIFT_LOCATION':
        return activity.otherCallStatus;
      case 'PRODUCT RETURN':
        return activity.calledStatus;
      case 'OTHERCALL':
        return activity.otherCallStatus;
      case 'NEW_CONNECTION':
      case 'SERVICE_REQUEST':
      case 'NEW CUSTOMER':
        return activity.otherCallStatus;
      default:
        return activity.correspondedStatus;
    }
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