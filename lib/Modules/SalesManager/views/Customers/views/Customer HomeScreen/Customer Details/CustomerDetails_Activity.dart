import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../../Constants/fontSize.dart';
import '../../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../../../Salesman/controllers/customerDetailScreenController.dart';
import 'package:riviere/Modules/Customer Care (Web)/modalClass/activityModel.dart';

class CustomerDetailsActivity extends StatefulWidget {
  final String customerId;
  final String from;
  const CustomerDetailsActivity({super.key, required this.customerId, required this.from});

  @override
  State<CustomerDetailsActivity> createState() => _CustomerDetailsActivityState();
}

class _CustomerDetailsActivityState extends State<CustomerDetailsActivity> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final customerPro = Provider.of<CustomerDetailsProvider>(context, listen: false);
      DateTime now = DateTime.now();
      DateTime startDate = DateTime(now.year, now.month, now.day);
      DateTime endDate = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
      customerPro.customerActivityList.clear();
      customerPro.defaultSalesDate(startDate, endDate);
      customerPro.fetchCustomerActivities(widget.customerId, startDate: startDate, endDate: endDate);
    });
  }

  IconData _getCallTypeIcon(String callType) {
    switch (callType.toUpperCase()) {
      case 'PHONEORDER':
      case 'PHONE ORDER':
      case 'PHONE ORDERS':
        return Icons.shopping_bag_outlined;
      case 'TICKET':
      case 'TICKETS RAISED':
        return Icons.confirmation_number_outlined;
      case 'SERVICE_REQUEST':
      case 'SERVICE REQUEST':
        return Icons.build_outlined;
      case 'NEW_CONNECTION':
      case 'NEW CONNECTION':
        return Icons.person_add_alt_1_outlined;
      case 'SHIFT_LOCATION':
      case 'SHIFT LOCATION':
      case 'LOCATION SHIFTED':
        return Icons.location_on_outlined;
      case 'PRODUCT RETURN':
      case 'RETURN PRODUCT':
        return Icons.assignment_return_outlined;
      case 'MARK VACATION':
      case 'ON VACATION':
      case 'VACATION':
        return Icons.flight_takeoff_outlined;
      case 'CANCELLED_ORDER':
      case 'CANCELLED ORDER':
      case 'CANCEL ORDER':
        return Icons.cancel_outlined;
      case 'CALL_BACK':
      case 'CALL BACK':
        return Icons.call_outlined;
      default:
        return Icons.info_outline;
    }
  }

  String _getCardStatusText(ActivityModel log, String callType) {
    switch (callType.toUpperCase()) {
      case 'PHONEORDER':
      case 'PHONE ORDER':
      case 'PHONE ORDERS':
        return log.phoneOrderDeliveryStatus == "-"
            ? "PENDING"
            : log.phoneOrderDeliveryStatus == "CANCELLED"
            ? "CANCELLED"
            : log.phoneOrderDeliveryStatus.toUpperCase();
      case 'PRODUCT RETURN':
      case 'RETURN PRODUCT':
        return log.returnStatus.toUpperCase();
      case 'MARK VACATION':
      case 'ON VACATION':
      case 'VACATION':
        if (log.vacationStatus == "-" || log.vacationStatus == "NO") {
          return "PENDING";
        } else if (log.vacationStatus == "ON_VACATION" &&
            (log.vacationToDate_dateTime?.isAfter(DateTime.now()) ?? false)) {
          return "ON VACATION";
        } else if (log.vacationStatus == "ON_VACATION" &&
            (log.vacationToDate_dateTime?.isBefore(DateTime.now()) ?? true)) {
          return "ACTIVE";
        } else {
          return log.vacationStatus.toUpperCase();
        }
      case 'SHIFT_LOCATION':
      case 'SHIFT LOCATION':
      case 'LOCATION SHIFTED':
        return log.shiftedStatus.isNotEmpty ? log.shiftedStatus.toUpperCase() : log.otherCallStatus.toUpperCase();
      case 'CALL_BACK':
      case 'CALL BACK':
        return log.calledStatus == "Pending" ? "PENDING" : log.calledStatus.toUpperCase();
      case 'NEW_CONNECTION':
      case 'NEW CONNECTION':
        if (log.customerStatus.toUpperCase() == "CANCELLED") {
          return "CANCELLED";
        }
        return log.customerStatus == "PENDING" ? "PENDING" : "COMPLETED";
      case 'OTHERCALL':
      case 'OTHER':
      case 'OTHER CALL':
        return log.calledStatus == "Pending" ? "PENDING" : log.calledStatus.toUpperCase();
      case 'TICKET':
      case 'TICKETS RAISED':
        return log.otherCallStatus == "-" ? "PENDING" : log.otherCallStatus.toUpperCase();
      case 'CANCELLED_ORDER':
      case 'CANCELLED ORDER':
      case 'CANCEL ORDER':
        return log.calledStatus == "Pending" ? "PENDING" : log.calledStatus.toUpperCase();
      default:
        return log.customerStatus == "Resolved" ? "RESOLVED" : log.customerStatus.toUpperCase();
    }
  }

  Color _getCardStatusColor(ActivityModel log, String callType) {
    String status = _getCardStatusText(log, callType).trim().toLowerCase();

    if (status == "completed" ||
        status == "delivered" ||
        status == "active" ||
        status == "resolved" ||
        status == "accepted") {
      return const Color(0xFF4CAF50);
    } else if (status == "pending" ) {
      return const Color(0xFFFFCC80);
    } else if (status == "cancelled" ||
        status == "rejected") {
      return const Color(0xFFC62828);
    } else if (status == "rescheduled" ||
        status == "reschedule") {
      return const Color(0xFF78909C);
    } else if (status == "attending") {
      return const Color(0xFF7986CB);
    } else if (status == "on vacation") {
      return const Color(0xff91c4bf);
    } else {
      return const Color(0xFF78909C);
    }
  }

  @override
  Widget build(BuildContext context) {
    print("from ${widget.from}");
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: const Appbar_Widget(title: "Activity Logs", fontSize: 16, fontWeight: FontWeight.w500),
      backgroundColor: whiteF4F4,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Column(
              children: [
                SizedBox(height: widget.from == "" ? 0 : 15),
                widget.from == ""
                    ? const SizedBox()
                    : Row(
                        children: [
                          Consumer<CustomerDetailsProvider>(
                            builder: (context44, customerDetailsPro, child) {
                              return Expanded(
                                flex: 1,
                                child: InkWell(
                                  onTap: () {
                                    selectDateDialogue(
                                      context: context,
                                      lastDate: DateTime.now(),
                                      firstDate: DateTime(2015),
                                      initialDate: DateTime.now(),
                                      iconColor: blue3F9D,
                                      onDateSelected: (DateTime selectedDate) async {
                                        DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                                        DateTime endDate = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day, 23, 59, 59, 999);
                                        customerDetailsPro.setSalesFromDate(selectedDate);
                                        customerDetailsPro.fetchCustomerActivities(widget.customerId, startDate: firstDate, endDate: endDate);
                                      },
                                    );
                                  },
                                  child: Container(
                                    height: height / 17.5,
                                    padding: const EdgeInsets.symmetric(horizontal: 15),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      color: whiteFFFF,
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: customerDetailsPro.salesFromDate.isEmpty ? "From Date" : customerDetailsPro.salesFromDate,
                                          fontSize: font13,
                                        ),
                                        const SizedBox(width: 7),
                                        const Icon(Icons.calendar_month_outlined, color: violet3F9D)
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                          sizedBoxWT15,
                          Consumer<CustomerDetailsProvider>(
                            builder: (context44, customerDetailsPro, child) {
                              return Expanded(
                                flex: 1,
                                child: InkWell(
                                  onTap: () {
                                    selectDateDialogue(
                                      context: context,
                                      lastDate: DateTime.now(),
                                      firstDate: DateTime(2015),
                                      initialDate: DateTime.now(),
                                      iconColor: blue3F9D,
                                      onDateSelected: (DateTime selectedDate) async {
                                        if (customerDetailsPro.salesFromDateTime != null) {
                                          if (!selectedDate.isBefore(customerDetailsPro.salesFromDateTime!)) {
                                            DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                            customerDetailsPro.setSalesToDate(selectedDate);
                                            customerDetailsPro.fetchCustomerActivities(widget.customerId, startDate: customerDetailsPro.salesFromDateTime, endDate: endDate);
                                          } else {
                                            showSnackbar(context, "Please select a To Date that is after the From Date");
                                          }
                                        } else {
                                          showSnackbar(context, "Please select from Date");
                                        }
                                      },
                                    );
                                  },
                                  child: Container(
                                    height: height / 17.5,
                                    padding: const EdgeInsets.symmetric(horizontal: 15),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      color: whiteFFFF,
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: customerDetailsPro.salesToDate.isEmpty ? "To Date" : customerDetailsPro.salesToDate,
                                          fontSize: font13,
                                        ),
                                        const SizedBox(width: 7),
                                        const Icon(Icons.calendar_month_outlined, color: violet3F9D)
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                sizedBoxHT8,
                Consumer<CustomerDetailsProvider>(
                  builder: (context25, customerPro, child) {
                    return customerPro.customerActivityList.isNotEmpty
                        ? ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            itemCount: customerPro.customerActivityList.length,
                            separatorBuilder: (context58, index) => const SizedBox(height: 10),
                            itemBuilder: (context78, index) {
                              var item = customerPro.customerActivityList[index];
                              String statusText = _getCardStatusText(item, item.callType);
                              Color statusColor = _getCardStatusColor(item, item.callType);
                              IconData iconData = _getCallTypeIcon(item.callType);

                              return Container(
                                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(color: greyE9E9),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.02),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Header: Icon, Activity Type, Status Badge
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(6),
                                          decoration: BoxDecoration(
                                            color: blue3F9D.withOpacity(0.1),
                                            shape: BoxShape.circle,
                                          ),
                                          child: Icon(
                                            iconData,
                                            size: 16,
                                            color: blue3F9D,
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Text(
                                            getActivityType(item.callType),
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: wt600,
                                              color: black1111,
                                              fontFamily: GoogleFonts.poppins().fontFamily,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                          decoration: BoxDecoration(
                                            color: statusColor.withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(12),
                                            border: Border.all(color: statusColor),
                                          ),
                                          child: Text(
                                            statusText,
                                            style: TextStyle(
                                              color: statusColor,
                                              fontSize: font10,
                                              fontWeight: wt600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Divider(height: 20, color: greyE9E9),

                                    // Body content based on callType
                                    if (item.callType.toUpperCase() == "PHONEORDER" ||
                                        item.callType.toUpperCase() == "PHONE ORDER") ...[
                                      if (item.orderNumber.isNotEmpty && item.orderNumber != "-")
                                        Padding(
                                          padding: const EdgeInsets.only(bottom: 5),
                                          child: Text(
                                            "Order Number: ${item.orderNumber}",
                                            style: TextStyle(fontSize: 12, fontWeight: wt500, color: black1111, fontFamily: GoogleFonts.poppins().fontFamily),
                                          ),
                                        ),
                                      Padding(
                                        padding: const EdgeInsets.only(bottom: 5),
                                        child: Text(
                                          "Delivery Date: ${item.deliveryDate}",
                                          style: TextStyle(fontSize: 12, fontWeight: wt400, color: grey5454, fontFamily: GoogleFonts.poppins().fontFamily),
                                        ),
                                      ),
                                      if (item.productModel.isNotEmpty) ...[
                                        const SizedBox(height: 5),
                                        Text(
                                          "Products:",
                                          style: TextStyle(fontSize: 12, fontWeight: wt600, color: black1111, fontFamily: GoogleFonts.poppins().fontFamily),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(left: 10, top: 2, bottom: 5),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: item.productModel.map((prod) => Text(
                                              "- ${prod.productName} (${prod.quantity})",
                                              style: TextStyle(fontSize: 11, fontWeight: wt400, color: black1111, fontFamily: GoogleFonts.poppins().fontFamily),
                                            )).toList(),
                                          ),
                                        ),
                                      ],
                                      if (item.paymentType.isNotEmpty && item.paymentType != "-")
                                        Text(
                                          "Payment Type: ${item.paymentType}",
                                          style: TextStyle(fontSize: 11, fontWeight: wt400, color: grey5454, fontFamily: GoogleFonts.poppins().fontFamily),
                                        ),
                                    ] else if (item.callType.toUpperCase() == "TICKET" ||
                                        item.callType.toUpperCase() == "REGISTER COMPLAINT") ...[
                                      Text(
                                        "Complaint Issue: ${item.mainIssue}",
                                        style: TextStyle(fontSize: 12, fontWeight: wt500, color: black1111, fontFamily: GoogleFonts.poppins().fontFamily),
                                      ),
                                      if (item.complaintBrief.isNotEmpty && item.complaintBrief != "-")
                                        Padding(
                                          padding: const EdgeInsets.only(top: 4),
                                          child: Text(
                                            "Brief: ${item.complaintBrief}",
                                            style: TextStyle(fontSize: 12, fontWeight: wt400, color: grey5454, fontFamily: GoogleFonts.poppins().fontFamily),
                                          ),
                                        ),
                                    ] else if (item.callType.toUpperCase() == "SHIFT_LOCATION" ||
                                        item.callType.toUpperCase() == "SHIFT LOCATION") ...[
                                      Text(
                                        "Shift Location to: ${item.shiftedLocation.isNotEmpty ? item.shiftedLocation : 'Unknown location'}",
                                        style: TextStyle(fontSize: 12, fontWeight: wt500, color: black1111, fontFamily: GoogleFonts.poppins().fontFamily),
                                      ),
                                      if (item.shiftedDate.isNotEmpty && item.shiftedDate != "-")
                                        Padding(
                                          padding: const EdgeInsets.only(top: 4),
                                          child: Text(
                                            "Shifting Date: ${item.shiftedDate}",
                                            style: TextStyle(fontSize: 11, fontWeight: wt400, color: grey5454, fontFamily: GoogleFonts.poppins().fontFamily),
                                          ),
                                        ),
                                    ] else if (item.callType.toUpperCase() == "MARK VACATION" ||
                                        item.callType.toUpperCase() == "VACATION") ...[
                                      Text(
                                        "Vacation Dates: ${item.vacationFromDate} to ${item.vacationToDate}",
                                        style: TextStyle(fontSize: 12, fontWeight: wt500, color: black1111, fontFamily: GoogleFonts.poppins().fontFamily),
                                      ),
                                    ] else ...[
                                      if (item.mainIssue.isNotEmpty && item.mainIssue != "-")
                                        Text(
                                          "Issue: ${item.mainIssue}",
                                          style: TextStyle(fontSize: 12, fontWeight: wt500, color: black1111, fontFamily: GoogleFonts.poppins().fontFamily),
                                        ),
                                    ],

                                    if (item.customerMessage.isNotEmpty && item.customerMessage != "-") ...[
                                      const SizedBox(height: 6),
                                      Text(
                                        "Customer Message: ${item.customerMessage}",
                                        style: TextStyle(fontSize: 11, fontWeight: wt400, color: black1111, fontStyle: FontStyle.italic, fontFamily: GoogleFonts.poppins().fontFamily),
                                      ),
                                    ],
                                    if (item.cancellationReason.isNotEmpty && item.cancellationReason != "-") ...[
                                      const SizedBox(height: 6),
                                      Text(
                                        "Cancellation Reason: ${item.cancellationReason}",
                                        style: TextStyle(fontSize: 11, fontWeight: wt500, color: red3B30, fontFamily: GoogleFonts.poppins().fontFamily),
                                      ),
                                    ],

                                    const Divider(height: 20, color: greyE9E9),

                                    // Footer: Added Agent details, added date, and assignment
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            if (item.agentName.isNotEmpty && item.agentName != "-")
                                              Text(
                                                "Added By: ${item.agentName}",
                                                style: TextStyle(fontSize: 10, fontWeight: wt400, color: grey5454, fontFamily: GoogleFonts.poppins().fontFamily),
                                              ),
                                            Text(
                                              "Added Date: ${outputDateTimeFormat.format(item.createdDateTime)}",
                                              style: TextStyle(fontSize: 10, fontWeight: wt400, color: grey5454, fontFamily: GoogleFonts.poppins().fontFamily),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          "Assigned to: ${item.assignedTo == 'Customer Care'
                                              ? 'Customer Care'
                                              : item.assignedExecutiveStaffName.isNotEmpty
                                              ? item.assignedExecutiveStaffName.join(', ')
                                              : item.assignedRoute.isNotEmpty && item.assignedRoute != ''
                                              ? item.assignedRoute
                                              : item.assignedStaffName.isNotEmpty
                                              ? item.assignedStaffName.join(', ')
                                              : '-'}",
                                          style: TextStyle(fontSize: 10, fontWeight: wt500, color: grey5454, fontFamily: GoogleFonts.poppins().fontFamily),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          )
                        : Container(
                            height: height / 2,
                            alignment: Alignment.center,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text_Widget(text: "No Activities Found!", fontSize: 13, fontweight: FontWeight.w500),
                                sizedBoxHT5,
                                sizedBoxHT15,
                              ],
                            ),
                          );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


String getActivityType(String activity) {
  switch (activity.toUpperCase()) {
    case 'MARK VACATION':
    case 'VACATION':
      return 'Vacation';
    case 'SHIFT_LOCATION':
    case 'SHIFT LOCATION':
      return 'Shift Location';
    case 'TICKET':
    case 'TICKETS RAISED':
      return "Register Complaint";
    case 'PHONEORDER':
    case 'PHONE ORDER':
      return "Phone Order";
    case 'SERVICE_REQUEST':
    case 'SERVICE REQUEST':
      return "Service Request";
    case 'CALL_BACK':
    case 'CALL BACK':
      return "Call Back";
    case 'NEW_CONNECTION':
    case 'NEW CONNECTION':
      return "New Connection";
    case 'PRODUCT RETURN':
    case 'RETURN PRODUCT':
      return "Product Return";
    case 'CANCELLED_ORDER':
    case 'CANCELLED ORDER':
      return "Cancelled Order";
    default:
      return activity;
  }
}
