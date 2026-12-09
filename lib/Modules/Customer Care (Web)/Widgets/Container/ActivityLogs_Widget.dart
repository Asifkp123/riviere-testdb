import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/CancelOrder_showDialogue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activityLogs/activityLogsScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Controllers/activityLogsProvider.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../modalClass/activityModel.dart';
import '../../utils/rescgeduleAlert.dart';
import '../showDialogs/cancel_vacation_show_dialog.dart';
import '../showDialogs/raise_a_ticket.dart';
import '../serviceRequestForCustomerCare.dart';
import '../../views/PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';

// Date format for output

var outputDateTimeFormat = DateFormat('dd MMMM yyyy, hh:mm a');

class ActivityLogs_Widget extends StatelessWidget {
  const ActivityLogs_Widget({super.key});

  Widget _buildOrderNumberCopyButton(BuildContext context, String orderNumber) {
    if (orderNumber.isEmpty || orderNumber == "-") {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Tooltip(
        message: "Copy Order No",
        child: InkWell(
          onTap: () {
            Clipboard.setData(ClipboardData(text: orderNumber));
            final screenWidth = MediaQuery.of(context).size.width;
            final leftMargin = (screenWidth - 320).clamp(16.0, double.infinity);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Order No copied: $orderNumber"),
                behavior: SnackBarBehavior.floating,
                margin: EdgeInsets.only(
                    left: leftMargin, right: 20, bottom: 20),
                duration: const Duration(seconds: 2),
              ),
            );
          },
          borderRadius: BorderRadius.circular(4),
          child: const Padding(
            padding: EdgeInsets.all(2),
            child: Icon(
              Icons.copy,
              size: 13,
              color: Color(0xFF3F9DFF),
            ),
          ),
        ),
      ),
    );
  }

  String _formatDateStringToWords(dynamic rawVal) {
    if (rawVal == null) return "-";
    String str = rawVal.toString().trim();
    if (str.isEmpty || str == '-' || str == 'null' || str == 'N/A' || str == '---') return "-";

    try {
      if (rawVal is Timestamp) {
        return DateFormat('dd MMMM yyyy').format(rawVal.toDate());
      }
      if (rawVal is DateTime) {
        return DateFormat('dd MMMM yyyy').format(rawVal);
      }

      final ts = int.tryParse(str);
      if (ts != null && ts > 0) {
        DateTime dt = ts.toString().length == 10
            ? DateTime.fromMillisecondsSinceEpoch(ts * 1000)
            : DateTime.fromMillisecondsSinceEpoch(ts);
        final uaeDt = dt.toUtc().add(const Duration(hours: 4));
        return DateFormat('dd MMMM yyyy').format(uaeDt);
      }

      DateTime? dt = DateTime.tryParse(str);
      if (dt == null) {
        try {
          dt = DateFormat('dd-MM-yyyy').parse(str);
        } catch (_) {}
      }
      if (dt == null) {
        try {
          dt = DateFormat('dd/MM/yyyy').parse(str);
        } catch (_) {}
      }
      if (dt == null) {
        try {
          dt = DateFormat('dd MMM yyyy').parse(str);
        } catch (_) {}
      }
      if (dt == null) {
        try {
          dt = DateFormat('dd MMMM yyyy').parse(str);
        } catch (_) {}
      }
      if (dt == null) {
        try {
          dt = DateFormat('yyyy/MM/dd').parse(str);
        } catch (_) {}
      }
      if (dt == null) {
        try {
          dt = DateFormat('yyyy-MM-dd HH:mm:ss').parse(str);
        } catch (_) {}
      }
      if (dt == null) {
        try {
          dt = DateFormat('dd-MM-yyyy HH:mm:ss').parse(str);
        } catch (_) {}
      }

      if (dt != null) {
        if (dt.year < 100) {
          dt = DateTime(dt.year + 2000, dt.month, dt.day, dt.hour, dt.minute, dt.second);
        }
        return DateFormat('dd MMMM yyyy').format(dt);
      }
    } catch (_) {}

    return str;
  }

  String _formatTimeString(dynamic rawVal) {
    if (rawVal == null) return "-";
    String str = rawVal.toString().trim();
    if (str.isEmpty || str == '-' || str == 'null' || str == 'N/A' || str == '---') return "-";

    try {
      if (rawVal is Timestamp) {
        return DateFormat('hh:mm a').format(rawVal.toDate());
      }
      if (rawVal is DateTime) {
        return DateFormat('hh:mm a').format(rawVal);
      }

      final timeTs = int.tryParse(str);
      if (timeTs != null && timeTs > 0) {
        DateTime dt = timeTs.toString().length == 10
            ? DateTime.fromMillisecondsSinceEpoch(timeTs * 1000)
            : DateTime.fromMillisecondsSinceEpoch(timeTs);
        final uaeDt = dt.toUtc().add(const Duration(hours: 4));
        return DateFormat('hh:mm a').format(uaeDt);
      }

      DateTime? dt = DateTime.tryParse(str);
      if (dt != null && (dt.hour != 0 || dt.minute != 0 || dt.second != 0)) {
        return DateFormat('hh:mm a').format(dt);
      }

      try {
        DateTime parsedT = DateFormat('yyyy-MM-dd HH:mm:ss').parse(str);
        return DateFormat('hh:mm a').format(parsedT);
      } catch (_) {}
      try {
        DateTime parsedT = DateFormat('dd-MM-yyyy HH:mm:ss').parse(str);
        return DateFormat('hh:mm a').format(parsedT);
      } catch (_) {}
      try {
        DateTime parsedT = DateFormat('hh:mm a').parse(str);
        return DateFormat('hh:mm a').format(parsedT);
      } catch (_) {}
      try {
        DateTime parsedT = DateFormat('h:mm a').parse(str);
        return DateFormat('hh:mm a').format(parsedT);
      } catch (_) {}
      try {
        DateTime parsedT = DateFormat('HH:mm:ss').parse(str);
        return DateFormat('hh:mm a').format(parsedT);
      } catch (_) {}
      try {
        DateTime parsedT = DateFormat('HH:mm').parse(str);
        return DateFormat('hh:mm a').format(parsedT);
      } catch (_) {}
    } catch (_) {}

    return "-";
  }

  String _getEffectiveDateString(ActivityModel log) {
    if (log.effectiveDate.year > 1970) {
      return _formatDateStringToWords(log.effectiveDate);
    }
    if (log.stringEffective.isNotEmpty &&
        log.stringEffective != "-" &&
        log.stringEffective != "null") {
      return _formatDateStringToWords(log.stringEffective);
    }

    final type = log.callType.trim().toUpperCase();
    if (type == "SHIFT_LOCATION" ||
        type == "SHIFT LOCATION" ||
        type == "LOCATION SHIFTED" ||
        type == "LOCATION_SHIFTED" ||
        type == "SHIFT - LOCATION") {
      if (log.shiftedDate.isNotEmpty &&
          log.shiftedDate != "-" &&
          log.shiftedDate != "null") {
        return _formatDateStringToWords(log.shiftedDate);
      }
    } else if (type == "MARK VACATION" ||
        type == "MARK_VACATION" ||
        type == "VACATION" ||
        type == "ON VACATION") {
      if (log.vacationFromDate.isNotEmpty &&
          log.vacationFromDate != "-" &&
          log.vacationFromDate != "null") {
        return _formatDateStringToWords(log.vacationFromDate);
      }
    } else if (type == "PRODUCT RETURN" ||
        type == "PRODUCT_RETURN" ||
        type == "RETURN PRODUCT" ||
        type == "RETURN_PRODUCT") {
      if (log.productReturnData != null &&
          log.productReturnData!['returnDate'] != null &&
          log.productReturnData!['returnDate'].toString().isNotEmpty &&
          log.productReturnData!['returnDate'].toString() != "-" &&
          log.productReturnData!['returnDate'].toString() != "null") {
        return _formatDateStringToWords(
            log.productReturnData!['returnDate']);
      }
      if (log.returnDate != null) {
        return _formatDateStringToWords(log.returnDate);
      }
    }

    if (log.deliveryDate.isNotEmpty &&
        log.deliveryDate != "-" &&
        log.deliveryDate != "null") {
      return _formatDateStringToWords(log.deliveryDate);
    }
    if (log.date.isNotEmpty && log.date != "-" && log.date != "null") {
      return _formatDateStringToWords(log.date);
    }
    if (log.createdDateTime.year > 1970) {
      return _formatDateStringToWords(log.createdDateTime);
    }
    return "-";
  }


  String _getCallTypeIcon(String callType) {
    switch (callType.toUpperCase()) {
      case 'PHONEORDER':
      case 'PHONE ORDER':
      case 'PHONE ORDERS':
        return 'assets/web/icons/phoneoRDERbLACKcOLOR.png';
      case 'TICKET':
      case 'TICKETS RAISED':
        return 'assets/web/icons/ticketRaisedWhite.png';
      case 'SERVICE_REQUEST':
      case 'SERVICE REQUEST':
        return 'assets/web/icons/serviceBlKcOLORIcons.jpg';
      case 'NEW_CONNECTION':
      case 'NEW CONNECTION':
        return 'assets/icons/newCustomerBlkColor.png';
      case 'SHIFT_LOCATION':
      case 'SHIFT LOCATION':
      case 'LOCATION SHIFTED':
        return 'assets/web/icons/locationShiftedBlbColor.jpg';
      case 'PRODUCT RETURN':
      case 'RETURN PRODUCT':
        return 'assets/web/icons/return_product_white.png';
      case 'OTHERCALL':
      case 'OTHER':
      case 'OTHER CALL':
        return 'assets/web/icons/otherIconBlkColor.png';
      case 'MARK VACATION':
      case 'ON VACATION':
      case 'VACATION':
        return 'assets/web/icons/vacation_white.png';
      case 'CALL_BACK':
      case 'CALL BACK':
        return 'assets/web/icons/callingIcon.png';
      default:
        return 'assets/web/icons/otherIconBlkColor.png';
    }
  }

  Widget _getCallTypeIconWidget(String callType) {
    String iconPath = _getCallTypeIcon(callType);
    if (iconPath.isEmpty) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: blue3F9D.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Image.asset(
        iconPath,
        width: 18,
        height: 18,
        color: iconPath.endsWith('.png') ? blue3F9D : null,
      ),
    );
  }

  Widget _buildAcknowledgmentBadge(ActivityModel log) {
    if (log.acknowledgmentStatus.isEmpty || log.acknowledgmentStatus == "-") {
      return const SizedBox.shrink();
    }

    final status = log.acknowledgmentStatus.trim().toUpperCase();

    final isRejected = status == 'REJECTED';
    final isApprovedOrCompleted =
        status == 'APPROVED' || status == 'COMPLETED' || status == 'ACCEPTED';

    return Tooltip(
      message: 'Acknowledgment Status',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: isRejected
              ? Colors.red.shade50
              : isApprovedOrCompleted
                  ? const Color(0xFF4CAF50).withOpacity(0.1)
                  : Colors.orange.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isRejected
                ? Colors.red.shade300
                : isApprovedOrCompleted
                    ? const Color(0xFF4CAF50)
                    : Colors.orange.shade300,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isRejected
                  ? Icons.cancel
                  : isApprovedOrCompleted
                      ? Icons.check_circle
                      : Icons.info,
              color: isRejected
                  ? Colors.red.shade400
                  : isApprovedOrCompleted
                      ? const Color(0xFF4CAF50)
                      : Colors.orange.shade400,
              size: 12,
            ),
            const SizedBox(width: 4),
            Text(
              log.acknowledgmentStatus,
              style: TextStyle(
                color: isRejected
                    ? Colors.red.shade600
                    : isApprovedOrCompleted
                        ? const Color(0xFF4CAF50)
                        : Colors.orange.shade600,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getCardStatusText(ActivityModel log, String callType,
      {List<ActivityModel>? allLogs}) {
    switch (callType.toUpperCase()) {
      case 'PHONEORDER':
      case 'PHONE ORDER':
      case 'PHONE ORDERS':
        return log.phoneOrderDeliveryStatus == "-"
            ? "PENDING"
            : log.phoneOrderDeliveryStatus == "CANCELLED"
                ? "CANCELLED"
                : (log.phoneOrderDeliveryStatus.toUpperCase() == "REASSIGNED"
                    ? "ASSIGNED"
                    : log.phoneOrderDeliveryStatus.toUpperCase());
      case 'PRODUCT RETURN':
      case 'RETURN PRODUCT':
        return log.returnStatus.toUpperCase() == "REASSIGNED"
            ? "ASSIGNED"
            : log.returnStatus.toUpperCase();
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
          return log.vacationStatus.toUpperCase() == "REASSIGNED"
              ? "ASSIGNED"
              : log.vacationStatus.toUpperCase();
        }
      case 'SHIFT_LOCATION':
      case 'SHIFT LOCATION':
      case 'LOCATION SHIFTED':
        if (log.otherCallStatus.toUpperCase() == "REASSIGN") {
          return "REASSIGN";
        }
        final s = log.shiftedStatus.isNotEmpty
            ? log.shiftedStatus.toUpperCase()
            : log.otherCallStatus.toUpperCase();
        return s == "REASSIGNED" ? "ASSIGNED" : s;
      case 'CALL_BACK':
      case 'CALL BACK':
        return log.calledStatus == "Pending"
            ? "PENDING"
            : (log.calledStatus.toUpperCase() == "REASSIGNED"
                ? "ASSIGNED"
                : log.calledStatus.toUpperCase());
      case 'NEW_CONNECTION':
      case 'NEW CONNECTION':
        if (log.customerStatus.toUpperCase() == "CANCELLED") {
          return "CANCELLED";
        }
        return log.customerStatus == "PENDING" ? "PENDING" : "COMPLETED";
      case 'OTHERCALL':
      case 'OTHER':
      case 'OTHER CALL':
        return log.calledStatus == "Pending"
            ? "PENDING"
            : (log.calledStatus.toUpperCase() == "REASSIGNED"
                ? "ASSIGNED"
                : log.calledStatus.toUpperCase());
      case 'TICKET':
      case 'TICKETS RAISED':
        return log.otherCallStatus == "-"
            ? "PENDING"
            : (log.otherCallStatus.toUpperCase() == "REASSIGNED"
                ? "ASSIGNED"
                : log.otherCallStatus.toUpperCase());
      default:
        if (log.otherCallStatus.toUpperCase() == "REASSIGN") {
          return "REASSIGN";
        }
        final s = log.customerStatus == "Resolved"
            ? "RESOLVED"
            : log.customerStatus.toUpperCase();
        return s == "REASSIGNED" ? "ASSIGNED" : s;
    }
  }

  Color _getCardStatusColor(ActivityModel log, String callType,
      {List<ActivityModel>? allLogs}) {
    String status =
        _getCardStatusText(log, callType, allLogs: allLogs).trim().toLowerCase();

    if (status == "completed" ||
        status == "delivered" ||
        status == "active" ||
        status == "resolved" ||
        status == "accepted") {
      return const Color(0xFF4CAF50);
    } else if (status == "pending") {
      return const Color(0xFFFFCC80);
    } else if (status == "assigned") {
      return const Color(0xFF2C3F9D);
    } else if (status == "reassign") {
      return const Color(0xFFE65100);
    } else if (status == "cancelled" || status == "rejected") {
      return const Color(0xFFC62828);
    } else if (status == "rescheduled" || status == "reschedule") {
      return const Color(0xFF78909C);
    } else if (status == "attending") {
      return const Color(0xFF7986CB);
    } else if (status == "on vacation") {
      return const Color(0xff91c4bf);
    } else {
      return const Color(0xFF78909C);
    }
  }
  String _formatAgentWithRole(ActivityModel log) {
    final String name = log.agentName.trim();
    String role = "-";

    if (log.addedAdminType.trim().isNotEmpty &&
        log.addedAdminType.trim() != "-" &&
        log.addedAdminType.trim().toLowerCase() != "null") {
      role = log.addedAdminType.trim();
    } else if (log.role.trim().isNotEmpty &&
        log.role.trim() != "-" &&
        log.role.trim().toLowerCase() != "null") {
      role = log.role.trim();
    }

    if (role != "-" && role == role.toUpperCase()) {
      role = role.replaceAll('_', '').toLowerCase();
    }

    return "$name ($role)";
  }
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<ActivityLogsProvider>(
      builder: (context, value, child) {
        final displayLogs = value.ThreeitemfilteractivityLogsList.where((log) {
          final type = log.callType.trim().toUpperCase();
          return type != "CANCELLED_ORDER" &&
              type != "CANCELLED ORDER" &&
              type != "CANCELLED DSR" &&
              type != "CANCELLED_DSR" &&
              type != "CANCEL_DSR";
        }).toList();

        if (value.isLastThreeLogsLoading && displayLogs.isEmpty) {
          return const SizedBox(
            height: 120,
            child: Center(
              child: CircularProgressIndicator(color: blue3F9D),
            ),
          );
        }
        if (displayLogs.isEmpty) {
          return Center(
            child: Text_Widget(
              text: "No activity logs available",
              fontSize: font14,
              fontweight: wt400,
              color: grey5454,
            ),
          );
        }
        return Row(
          children: [
            Container(
              width: width / 2.35,
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(20),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Header
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 20, right: 20, top: 10, bottom: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: "Activity Logs",
                            fontSize: font14,
                            fontweight: wt600,
                            color: black1111,
                          ),
                          InkWell(
                            onTap: () {
                              value.resetActivityLogsFilters();
                              value.applyInitalActivityLogs("ALL");
                              // value.applyInitalActivityLogsAll();
                              value.setSecondFilter(0);
                              callNext(const Activitylogsscreen(), context);
                            },
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: "View More",
                                  fontSize: font11,
                                  fontweight: wt500,
                                  color: blue3F9D,
                                ),
                                const Icon(Icons.arrow_forward_ios,
                                    color: blue3F9D, size: 11),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT5,

                    // Single ListView for all logs
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: displayLogs.length,
                      itemBuilder: (context, index) {
                        ActivityModel log = displayLogs[index];
                        print(log.id);
                        print("log.id");
                        switch (log.callType.trim().toUpperCase()) {
                          case "PHONEORDER":
                          case "PHONE_ORDER":
                          case "PHONE ORDER":
                          case "PHONEORDERS":
                          case "PHONE_ORDERS":
                          case "PHONE ORDERS":
                            return _buildPhoneOrderCard(
                                context, log, index, height, width,
                                allLogs: displayLogs);
                          case "TICKET":
                          case "TICKETS":
                          case "TICKETS RAISED":
                          case "TICKET RAISED":
                            return _buildLogCard(context, log, "Ticket Raised",
                                height, width, index,
                                allLogs: displayLogs);
                          case "SHIFT_LOCATION":
                          case "SHIFT LOCATION":
                          case "LOCATION SHIFTED":
                          case "LOCATION_SHIFTED":
                          case "SHIFT - LOCATION":
                            return _buildLogCard(context, log,
                                "Shift - Location", height, width, index,
                                allLogs: displayLogs);
                          case "MARK VACATION":
                          case "MARK_VACATION":
                          case "VACATION":
                            return _buildVacationCard(context, log,
                                "Mark Vacation", height, width, index,
                                allLogs: displayLogs);
                          case "OTHERCALL":
                          case "OTHER_CALL":
                          case "OTHER CALL":
                          case "OTHER":
                            return _buildLogCard(context, log, "Other Call",
                                height, width, index,
                                allLogs: displayLogs);
                          case "CALL_BACK":
                          case "CALL_BACK_REQUEST":
                          case "CALL BACK":
                          case "CALLBACK":
                            return _buildLogCard(context, log, "Call Back",
                                height, width, index,
                                allLogs: displayLogs);
                          case "NEW_CONNECTION":
                          case "NEW CONNECTION":
                            return _buildLogCard(context, log, "New Connection",
                                height, width, index,
                                allLogs: displayLogs);
                          case "SERVICE_REQUEST":
                          case "SERVICE REQUEST":
                            return _buildLogCard(context, log,
                                "Service Request", height, width, index,
                                allLogs: displayLogs);
                          case "PRODUCT RETURN":
                          case "PRODUCT_RETURN":
                          case "RETURN PRODUCT":
                          case "RETURN_PRODUCT":
                            return _buildReturnProductCard(
                                context, log, index, height, width,
                                allLogs: displayLogs);
                          default:
                            return _buildLogCard(
                                context,
                                log,
                                log.callType.isNotEmpty
                                    ? log.callType
                                    : "Activity Log",
                                height,
                                width,
                                index,
                                allLogs: displayLogs);
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildPhoneOrderCard(BuildContext context, ActivityModel log,
      int index, double height, double width,
      {List<ActivityModel>? allLogs}) {
    print(
        "Phone Order Log: ${log.id}, Status: ${log.phoneOrderDeliveryStatus} payment Status: ${log.phoneOrderTransactionStatus}");
    print("🟡 Phone Order - productModel.length: ${log.productModel.length}");
    print("🟡 Phone Order - productModel items:");
    for (var i = 0; i < log.productModel.length; i++) {
      var p = log.productModel[i];
      print(
          "  [$i] ${p.productName} | Qty: ${p.quantity} | Price: ${p.productPrice} | Category: ${p.productCategory}");
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 33),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: greyE9E9),
          boxShadow: [
            BoxShadow(
              color: black0000.withOpacity(0.04),
              spreadRadius: 0,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row 1: Call Type Icon, Order Icon & Number, Statuses
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    _getCallTypeIconWidget(log.callType),
                    const SizedBox(width: 15),
                    Row(
                      children: [
                        const Icon(Icons.receipt_long_outlined,
                            size: 16, color: grey5454),
                        const SizedBox(width: 6),
                        Text_Widget(
                          text: log.orderNumber.isNotEmpty
                              ? log.orderNumber
                              : "-",
                          fontSize: font12,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        _buildOrderNumberCopyButton(context, log.orderNumber),
                      ],
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      height: height / 35,
                      width: width / 15,
                      decoration: BoxDecoration(
                        color: _getCardStatusColor(log, log.callType,
                            allLogs: allLogs),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: _getCardStatusText(log, log.callType,
                              allLogs: allLogs),
                          fontSize: font10,
                          color: Colors.white,
                          fontweight: wt600,
                        ),
                      ),
                    ),
                    sizedBoxWT10,
                    // Show status change button only when assigned to Customer Care and not cancelled
                    if (log.assignedTo == "Customer Care" &&
                        log.phoneOrderDeliveryStatus != "CANCELLED")
                      Consumer<ActivityLogsProvider>(
                        builder: (context, activityProvider, child) {
                          print("log.phoneOrderDeliveryStatus");
                          return GestureDetector(
                            onTap: () {},
                            child: activityProvider.buildStatusChangeDialog(
                              log.calledStatus,
                              log.id,
                              log.callType,
                              context,
                              log,
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ],
            ),
            sizedBoxHT10,
            // Row 2: Customer Message (Left) and Delivery Date (Right)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text_Widget(
                    text: log.customerMessage.isNotEmpty
                        ? log.customerMessage
                        : "-",
                    fontSize: font12,
                    fontweight: wt400,
                    color: black1111,
                    textOverflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Builder(
                  builder: (context) {
                    final hasDelivered = log.deliveredDate != null &&
                        log.deliveredDate != "-" &&
                        log.deliveredDate.toString().trim().isNotEmpty &&
                        log.deliveredDate.toString().trim() != "null";
                    final formattedDeliveredDate = hasDelivered
                        ? _formatDateStringToWords(log.deliveredDate)
                        : "-";

                    final cardStatus = _getCardStatusText(log, log.callType, allLogs: allLogs)
                        .trim()
                        .toUpperCase();
                    final isCancelled = cardStatus == "CANCELLED" ||
                        log.phoneOrderDeliveryStatus.trim().toUpperCase() == "CANCELLED" ||
                        log.cancelledOrderStatus.trim().toUpperCase() == "CANCELLED";

                    final isRescheduled = cardStatus == "RESCHEDULED" ||
                        cardStatus == "RESCHEDULE" ||
                        log.phoneOrderDeliveryStatus.trim().toUpperCase() == "RESCHEDULED" ||
                        log.calledStatus.trim().toUpperCase() == "RESCHEDULED" ||
                        log.customerStatus.trim().toUpperCase() == "RESCHEDULED" ||
                        log.otherCallStatus.trim().toUpperCase() == "RESCHEDULED";

                    final isDelivered = hasDelivered &&
                        formattedDeliveredDate != "-" &&
                        !isCancelled &&
                        !isRescheduled;
                    final formattedDeliveredTime = isDelivered
                        ? _formatTimeString(log.deliveredDate)
                        : "-";

                    final formattedEffectiveDate = _getEffectiveDateString(log);

                    final dynamic rawRescheduledDate = (log.phoneOrderRescheduledDate.isNotEmpty &&
                            log.phoneOrderRescheduledDate != "-" &&
                            log.phoneOrderRescheduledDate != "null")
                        ? log.phoneOrderRescheduledDate
                        : (log.rescheduledDate.isNotEmpty &&
                                log.rescheduledDate != "-" &&
                                log.rescheduledDate != "null")
                            ? log.rescheduledDate
                            : "-";
                    final formattedRescheduledDate = rawRescheduledDate != "-"
                        ? _formatDateStringToWords(rawRescheduledDate)
                        : "-";

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            Text_Widget(
                              text: "Effective date :",
                              fontSize: font11,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            sizedBoxWT10,
                            Text_Widget(
                              text: formattedEffectiveDate,
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                        if (isRescheduled && formattedRescheduledDate != "-") ...[
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              Text_Widget(
                                text: "Rescheduled Date :",
                                fontSize: font11,
                                fontweight: wt400,
                                color: grey5454,
                              ),
                              sizedBoxWT10,
                              Text_Widget(
                                text: formattedRescheduledDate,
                                fontSize: font12,
                                fontweight: wt500,
                                color: black1111,
                              ),
                            ],
                          ),
                        ],
                        if (isDelivered) ...[
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              Text_Widget(
                                text: "Delivery Date :",
                                fontSize: font11,
                                fontweight: wt400,
                                color: grey5454,
                              ),
                              sizedBoxWT10,
                              Text_Widget(
                                text: formattedDeliveredDate,
                                fontSize: font12,
                                fontweight: wt500,
                                color: black1111,
                              ),
                            ],
                          ),
                          if (formattedDeliveredTime != "-") ...[
                            const SizedBox(height: 3),
                            Row(
                              children: [
                                Text_Widget(
                                  text: "Delivery Time :",
                                  fontSize: font11,
                                  fontweight: wt400,
                                  color: grey5454,
                                ),
                                sizedBoxWT10,
                                Text_Widget(
                                  text: formattedDeliveredTime,
                                  fontSize: font12,
                                  fontweight: wt500,
                                  color: black1111,
                                ),
                              ],
                            ),
                          ],
                        ],
                        if (log.acknowledgmentStatus.isNotEmpty &&
                            log.acknowledgmentStatus != "-") ...[
                          const SizedBox(height: 6),
                          _buildAcknowledgmentBadge(log),
                        ],
                      ],
                    );
                  },
                ),
              ],
            ),
            if (log.cancellationReason.isNotEmpty &&
                log.cancellationReason != "-") ...[
              sizedBoxHT5,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: "Cancellation Reason: ",
                    fontSize: font11,
                    fontweight: wt600,
                    color: red3B30,
                  ),
                  Expanded(
                    child: Text_Widget(
                      text: log.cancellationReason,
                      fontSize: font11,
                      fontweight: wt400,
                      color: black1111,
                    ),
                  ),
                ],
              ),
            ],
            if (log.rescheduledReason.isNotEmpty &&
                log.rescheduledReason != "-" &&
                log.rescheduledReason != "null") ...[
              sizedBoxHT5,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: "Reschedule Reason: ",
                    fontSize: font11,
                    fontweight: wt600,
                    color: blue3F9D,
                  ),
                  Expanded(
                    child: Text_Widget(
                      text: log.rescheduledReason,
                      fontSize: font11,
                      fontweight: wt400,
                      color: black1111,
                    ),
                  ),
                ],
              ),
            ],
            // sizedBoxHT10,
            // Row 4: Added Agent, Added Date, Assigned to
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (log.agentName.isNotEmpty && log.agentName != "-")
                      Padding(
                        padding: const EdgeInsets.only(bottom: 2),
                        child: Row(
                          children: [
                            Text_Widget(
                              text: "Added Agent: ",
                              fontSize: font10,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: _formatAgentWithRole(log),
                              fontSize: font10,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                      ),
                    Row(
                      children: [
                        Text_Widget(
                          text: "Added Date: ",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                        Text_Widget(
                          text:
                              outputDateTimeFormat.format(log.createdDateTime),
                          fontSize: font10,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                    if (log.paymentType == "Bank Transfer" ||
                        log.paymentType.trim().toUpperCase() == "BANK TRANSFER" ||
                        log.paymentType == "Payment Link" ||
                        log.paymentType.trim().toUpperCase() == "PAYMENT LINK") ...[
                      Row(
                        children: [
                          Text_Widget(
                            text: (log.paymentType == "Payment Link" || log.paymentType.trim().toUpperCase() == "PAYMENT LINK")
                                ? "Payment Link Status: "
                                : "Bank Transfer Status: ",
                            fontSize: font10,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          Builder(builder: (context) {
                            final statusStr = (log.paymentType == "Payment Link" || log.paymentType.trim().toUpperCase() == "PAYMENT LINK")
                                ? (log.paymentLinkStatus.isNotEmpty ? log.paymentLinkStatus : log.bankTransferStatus)
                                : log.bankTransferStatus;
                            return Text_Widget(
                              text: statusStr,
                              fontSize: font12,
                              fontweight: wt500,
                              color: statusStr.trim().toUpperCase() == "APPROVED"
                                  ? const Color(0xFF4CAF50)
                                  : statusStr.trim().toUpperCase() == "PENDING"
                                      ? const Color(0xFFFFC107)
                                      : statusStr.trim().toUpperCase() == "REJECTED"
                                          ? const Color(0xFFC62828)
                                          : black1111,
                            );
                          }),
                        ],
                      ),
                      if (log.referenceCode.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Row(
                            children: [
                              Text_Widget(
                                text: "Reference Code: ",
                                fontSize: font10,
                                fontweight: wt400,
                                color: grey5454,
                              ),
                              Text_Widget(
                                text: log.referenceCode,
                                fontSize: font10,
                                fontweight: wt500,
                                color: black1111,
                              ),
                            ],
                          ),
                        ),
                    ],
                  ],
                ),
                Text_Widget(
                  text: "Assigned to: ${log.assignedToDisplay}",
                  fontSize: font10,
                  fontweight: wt500,
                  color: grey5454,
                ),
              ],
            ),
            // Transaction Document (if payment is Bank Transfer or Payment Link)
            if (log.phoneOrderDeliveryStatus != "CANCELLED" &&
                (log.paymentType == "Bank Transfer" ||
                    log.paymentType == "Payment Link")) ...[
              sizedBoxHT10,
              InkWell(
                onTap: () {
                  final bytes = log.transactionImage;
                  if (bytes == null || bytes.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('No photo available')),
                    );
                    return;
                  }
                  showDialog(
                    context: context,
                    barrierColor: Colors.black87,
                    builder: (context) {
                      return Dialog(
                        backgroundColor: Colors.transparent,
                        insetPadding: const EdgeInsets.all(20),
                        child: Container(
                          constraints: const BoxConstraints(
                            maxWidth: 700,
                            maxHeight: 750,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Header
                              Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(20, 16, 12, 12),
                                child: Row(
                                  children: [
                                    const Expanded(
                                      child: Text(
                                        'Transaction Document',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () =>
                                          Navigator.of(context).pop(),
                                      icon: const Icon(Icons.close),
                                      tooltip: 'Close',
                                    ),
                                  ],
                                ),
                              ),

                              // Image
                              Flexible(
                                child: Container(
                                  width: double.infinity,
                                  color: Colors.grey.shade100,
                                  padding: const EdgeInsets.all(16),
                                  child: InteractiveViewer(
                                    minScale: 0.5,
                                    maxScale: 5,
                                    child: Image.memory(
                                      bytes,
                                      fit: BoxFit.contain,
                                      filterQuality: FilterQuality.high,
                                      gaplessPlayback: true,
                                    ),
                                  ),
                                ),
                              ),

                              // Bottom hint
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 12,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.zoom_in,
                                      size: 16,
                                      color: Colors.grey.shade600,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      'Scroll to zoom',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: height / 16,
                  decoration: BoxDecoration(
                    color: greyF4F4,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text_Widget(
                        text: "Uploaded Image",
                        fontSize: font10,
                        color: greenC759,
                        fontweight: wt600,
                      ),
                      sizedBoxWT10,
                      Text_Widget(
                        text: outputDateTimeFormat.format(log.createdDateTime),
                        fontSize: font8,
                        color: grey5454,
                        fontweight: wt400,
                      ),
                    ],
                  ),
                ),
              ),
            ],
            // Row 5: Action buttons
            if (log.phoneOrderDeliveryStatus != "CANCELLED" &&
                log.phoneOrderDeliveryStatus != "COMPLETED") ...[
              sizedBoxHT15,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return Reschedule_ShowDialog(
                            docID: log.id,
                            date: log.deliveryDate,
                            index: index,
                          );
                        },
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        border: Border.all(color: blue3F9D),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.calendar_today,
                            color: blue3F9D,
                            size: 16,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Reschedule",
                            fontSize: font12,
                            fontweight: wt500,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),
                  Consumer<ActivityLogsProvider>(
                    builder: (context1, value10, child) {
                      return InkWell(
                        onTap: () {
                          value10.clearCancelCt();
                          showDialog(
                            context: context,
                            builder: (context) {
                              return CancelOrder_showDialogue(
                                id: log.id,
                                index: index,
                                callType: log.callType,
                              );
                            },
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            border: Border.all(color: red3B30),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.cancel,
                                color: red3B30,
                                size: 16,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: "Cancel Order",
                                fontSize: font12,
                                fontweight: wt500,
                                color: red3B30,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _handleReassignPhoneOrder(BuildContext context, ActivityModel log) async {
    showLoaderDialog(context);
    try {
      final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      await provider.updatePhoneOrder(log);
      await provider.fetchPhoneOrderJobRoles();
      await provider.getAllProducts(
        log.customerRegion,
        log.customerPrice.toString(),
      );
      final activityPro = Provider.of<ActivityLogsProvider>(context, listen: false);
      activityPro.selectedCustomerRegion = log.customerRegion;
      activityPro.selectedCustomerID = log.customerId;
      activityPro.selectedCustomerRouteId = log.customerRoute;
    } catch (e) {
      print("Error in _handleReassignPhoneOrder: $e");
    } finally {
      hideLoader(context);
    }

    final String targetId = log.phoneOrderId.isNotEmpty
        ? log.phoneOrderId
        : log.id;

    callNext(
      PhoneOrderPage_CustomerCareWeb(
        isEditDetails: false,
        region: log.customerRegion,
        cusID: log.customerId,
        docID: targetId,
        isEdit: true,
        isReassign: true,
        routeId: log.customerRoute,
        cusDsrBottles: log.customerDsrBottles ?? 0,
        routeNo: log.customerRoute,
        customerCode: log.customerCode,
      ),
      context,
    );
  }

  Widget _buildReturnProductCard(
    BuildContext context,
    ActivityModel log,
    int index,
    double height,
    double width, {
    List<ActivityModel>? allLogs,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 33),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: greyE9E9),
          boxShadow: [
            BoxShadow(
              color: black0000.withOpacity(0.04),
              spreadRadius: 0,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row 1: Call Type Icon, Order Icon & Number, Statuses
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    _getCallTypeIconWidget(log.callType),
                    const SizedBox(width: 15),
                    Row(
                      children: [
                        const Icon(Icons.receipt_long_outlined,
                            size: 16, color: grey5454),
                        const SizedBox(width: 6),
                        Text_Widget(
                          text: log.orderNumber.isNotEmpty
                              ? log.orderNumber
                              : "-",
                          fontSize: font12,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        _buildOrderNumberCopyButton(context, log.orderNumber),
                      ],
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      height: height / 35,
                      width: width / 15,
                      decoration: BoxDecoration(
                        color: _getCardStatusColor(log, log.callType,
                            allLogs: allLogs),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: _getCardStatusText(log, log.callType,
                              allLogs: allLogs),
                          fontSize: font10,
                          color: Colors.white,
                          fontweight: wt600,
                        ),
                      ),
                    ),
                    sizedBoxWT10,
                    if (log.assignedTo == "Customer Care")
                      Consumer<ActivityLogsProvider>(
                        builder: (context, activityProvider, child) {
                          return GestureDetector(
                            onTap: () {},
                            child: activityProvider.buildStatusChangeDialog(
                              log.returnStatus,
                              log.id,
                              log.callType,
                              context,
                              log,
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ],
            ),
            sizedBoxHT10,

            // Row 2: Return Details (Left) and Return Date (Right)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: log.productReturnData != null
                      ? ListView(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            if ((log.productReturnData?['fiveGallonBottle']
                                        ?['return'] ??
                                    0) >
                                0)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 2),
                                child: Text_Widget(
                                  text:
                                      '5 Gallon Bottle  ${log.productReturnData?['fiveGallonBottle']?['return']}',
                                  fontSize: font12,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                              ),
                            ...((log.productReturnData?['products']
                                        as Map<String, dynamic>?) ??
                                    {})
                                .entries
                                .map((entry) {
                              final productName = entry.key;
                              final returnCount = entry.value['return'] ?? 0;
                              if (returnCount > 0) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 2),
                                  child: Text_Widget(
                                    text: '$productName  $returnCount',
                                    fontSize: font12,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                );
                              }
                              return const SizedBox.shrink();
                            }).toList(),
                          ],
                        )
                      : const SizedBox.shrink(),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        Text_Widget(
                          text: "Effective date :",
                          fontSize: font11,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: _getEffectiveDateString(log),
                          fontSize: font12,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                    if (log.acknowledgmentStatus.isNotEmpty &&
                        log.acknowledgmentStatus != "-") ...[
                      const SizedBox(height: 6),
                      _buildAcknowledgmentBadge(log),
                    ],
                  ],
                ),
              ],
            ),
            if (log.cancellationReason.isNotEmpty &&
                log.cancellationReason != "-") ...[
              sizedBoxHT5,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: "Cancellation Reason: ",
                    fontSize: font11,
                    fontweight: wt600,
                    color: red3B30,
                  ),
                  Expanded(
                    child: Text_Widget(
                      text: log.cancellationReason,
                      fontSize: font11,
                      fontweight: wt400,
                      color: black1111,
                    ),
                  ),
                ],
              ),
            ],
            if (log.rescheduledReason.isNotEmpty &&
                log.rescheduledReason != "-" &&
                log.rescheduledReason != "null") ...[
              sizedBoxHT5,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: "Reschedule Reason: ",
                    fontSize: font11,
                    fontweight: wt600,
                    color: blue3F9D,
                  ),
                  Expanded(
                    child: Text_Widget(
                      text: log.rescheduledReason,
                      fontSize: font11,
                      fontweight: wt400,
                      color: black1111,
                    ),
                  ),
                ],
              ),
            ],
            sizedBoxHT10,

            // Row 3: Added Agent, Added Date, Assigned to
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (log.agentName.isNotEmpty && log.agentName != "-")
                      Padding(
                        padding: const EdgeInsets.only(bottom: 2),
                        child: Row(
                          children: [
                            Text_Widget(
                              text: "Added Agent: ",
                              fontSize: font10,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            Text_Widget(
                                text: _formatAgentWithRole(log),
                              fontSize: font10,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                      ),
                    Row(
                      children: [
                        Text_Widget(
                          text: "Added Date: ",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                        Text_Widget(
                          text:
                              outputDateTimeFormat.format(log.createdDateTime),
                          fontSize: font10,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                  ],
                ),
                Text_Widget(
                  text: "Assigned to: ${log.assignedToDisplay}",
                  fontSize: font10,
                  fontweight: wt500,
                  color: grey5454,
                ),
              ],
            ),

            // Row 5: Action buttons
            if (log.returnStatus.toUpperCase() != "COMPLETED" &&
                log.returnStatus.toUpperCase() != "CANCELLED" &&
                log.returnStatus.toUpperCase() != "RESOLVED") ...[
              sizedBoxHT15,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          String taskDate = (log.deliveryDate.isNotEmpty &&
                                  log.deliveryDate != "-")
                              ? log.deliveryDate
                              : log.date;
                          return Reschedule_ShowDialog(
                            docID: log.id,
                            date: taskDate,
                            index: index,
                          );
                        },
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        border: Border.all(color: blue3F9D),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.calendar_today,
                            color: blue3F9D,
                            size: 16,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Reschedule",
                            fontSize: font11,
                            fontweight: wt500,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),
                  Consumer<ActivityLogsProvider>(
                    builder: (context1, value10, child) {
                      return InkWell(
                        onTap: () {
                          value10.clearCancelCt();
                          showDialog(
                            context: context,
                            builder: (context) {
                              return CancelOrder_showDialogue(
                                id: log.id,
                                index: index,
                                callType: log.callType,
                              );
                            },
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            border: Border.all(color: red3B30),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.cancel,
                                color: red3B30,
                                size: 16,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: "Cancel Return",
                                fontSize: font11,
                                fontweight: wt500,
                                color: red3B30,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildVacationCard(
    BuildContext context,
    ActivityModel log,
    String title,
    double height,
    double width,
    int index, {
    List<ActivityModel>? allLogs,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 33),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: greyE9E9),
          boxShadow: [
            BoxShadow(
              color: black0000.withOpacity(0.04),
              spreadRadius: 0,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row 1: Call Type Icon, Order Icon & Number, Statuses
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    _getCallTypeIconWidget(log.callType),
                    const SizedBox(width: 15),
                    Row(
                      children: [
                        const Icon(Icons.receipt_long_outlined,
                            size: 16, color: grey5454),
                        const SizedBox(width: 6),
                        Text_Widget(
                          text: log.orderNumber.isNotEmpty
                              ? log.orderNumber
                              : "-",
                          fontSize: font12,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        _buildOrderNumberCopyButton(context, log.orderNumber),
                      ],
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      height: height / 35,
                      width: width / 15,
                      decoration: BoxDecoration(
                        color: _getCardStatusColor(log, log.callType,
                            allLogs: allLogs),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: _getCardStatusText(log, log.callType,
                              allLogs: allLogs),
                          fontSize: font10,
                          color: Colors.white,
                          fontweight: wt600,
                        ),
                      ),
                    ),
                    sizedBoxWT10,
                    if (log.assignedTo == "Customer Care")
                      Consumer<ActivityLogsProvider>(
                        builder: (context, activityProvider, child) {
                          return GestureDetector(
                            onTap: () {},
                            child: activityProvider.buildStatusChangeDialog(
                              log.vacationStatus,
                              log.id,
                              log.callType,
                              context,
                              log,
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ],
            ),
            sizedBoxHT10,

            // Row 2: Customer Message (Left) and Vacation Date Range (Right)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text_Widget(
                    text: log.customerMessage.isNotEmpty
                        ? log.customerMessage
                        : "-",
                    fontSize: font12,
                    fontweight: wt400,
                    color: black1111,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        Text_Widget(
                          text: "Effective date :",
                          fontSize: font11,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: _getEffectiveDateString(log),
                          fontSize: font12,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Text_Widget(
                          text: "Vacation:",
                          fontSize: font11,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text:
                              "${_formatDateStringToWords(log.vacationFromDate)} to ${_formatDateStringToWords(log.vacationToDate)}",
                          fontSize: font11,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                    if (log.acknowledgmentStatus.isNotEmpty &&
                        log.acknowledgmentStatus != "-") ...[
                      const SizedBox(height: 6),
                      _buildAcknowledgmentBadge(log),
                    ],
                  ],
                ),
              ],
            ),
            if (log.cancellationReason.isNotEmpty &&
                log.cancellationReason != "-") ...[
              sizedBoxHT5,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: "Cancellation Reason: ",
                    fontSize: font11,
                    fontweight: wt600,
                    color: red3B30,
                  ),
                  Expanded(
                    child: Text_Widget(
                      text: log.cancellationReason,
                      fontSize: font11,
                      fontweight: wt400,
                      color: black1111,
                    ),
                  ),
                ],
              ),
            ],
            if (log.rescheduledReason.isNotEmpty &&
                log.rescheduledReason != "-" &&
                log.rescheduledReason != "null") ...[
              sizedBoxHT5,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: "Reschedule Reason: ",
                    fontSize: font11,
                    fontweight: wt600,
                    color: blue3F9D,
                  ),
                  Expanded(
                    child: Text_Widget(
                      text: log.rescheduledReason,
                      fontSize: font11,
                      fontweight: wt400,
                      color: black1111,
                    ),
                  ),
                ],
              ),
            ],
            sizedBoxHT10,

            // Row 3: Added Agent, Added Date, Assigned to
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (log.agentName.isNotEmpty && log.agentName != "-")
                      Padding(
                        padding: const EdgeInsets.only(bottom: 2),
                        child: Row(
                          children: [
                            Text_Widget(
                              text: "Added Agent: ",
                              fontSize: font10,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            Text_Widget(
                                text: _formatAgentWithRole(log),
                              fontSize: font10,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                      ),
                    Row(
                      children: [
                        Text_Widget(
                          text: "Added Date: ",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                        Text_Widget(
                          text:
                              outputDateTimeFormat.format(log.createdDateTime),
                          fontSize: font10,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                  ],
                ),
                Text_Widget(
                  text: "Assigned to: ${log.assignedToDisplay}",
                  fontSize: font10,
                  fontweight: wt500,
                  color: grey5454,
                ),
              ],
            ),

            // Row 5: Action buttons
            if (log.vacationStatus.toUpperCase() != 'CANCELLED' &&
                log.vacationStatus.toUpperCase() != 'COMPLETED') ...[
              sizedBoxHT15,
              Consumer<ActivityLogsProvider>(
                builder: (context1, value10, child) {
                  return Align(
                    alignment: Alignment.centerRight,
                    child: InkWell(
                      onTap: () {
                        print("sdfsdfmmnmmm ${log.id}");
                        value10.clearCancelCt();
                        showDialog(
                          context: context,
                          builder: (context) {
                            return CancelVacationShowDialog(
                              id: log.id,
                              index: index,
                              customerId: log.customerId,
                            );
                          },
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          border: Border.all(color: red3B30),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.cancel,
                              color: red3B30,
                              size: 16,
                            ),
                            sizedBoxWT5,
                            Text_Widget(
                              text: "Cancel Vacation",
                              fontSize: font12,
                              fontweight: wt500,
                              color: red3B30,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLogCard(BuildContext context, ActivityModel log, String title,
      double height, double width, int index,
      {List<ActivityModel>? allLogs}) {
    bool canReschedule = true;
    String status = log.calledStatus.toUpperCase();
    String typeStatus = log.otherCallStatus.toUpperCase();
    String returnStatus = log.returnStatus.toUpperCase();
    String customerStatus = log.customerStatus.toUpperCase();
    String vacationStatus = log.vacationStatus.toUpperCase();

    if (status == "COMPLETED" ||
        status == "CANCELLED" ||
        status == "RESOLVED" ||
        typeStatus == "COMPLETED" ||
        typeStatus == "CANCELLED" ||
        typeStatus == "RESOLVED" ||
        returnStatus == "COMPLETED" ||
        returnStatus == "CANCELLED" ||
        customerStatus == "COMPLETED" ||
        customerStatus == "CANCELLED" ||
        customerStatus == "RESOLVED" ||
        vacationStatus == "COMPLETED" ||
        vacationStatus == "CANCELLED") {
      canReschedule = false;
    }

    final typeUpper = log.callType.toUpperCase();
    bool isCancellableCallType = typeUpper == "TICKET" ||
        typeUpper == "TICKETS RAISED" ||
        typeUpper == "SERVICE_REQUEST" ||
        typeUpper == "SERVICE REQUEST" ||
        typeUpper == "SHIFT_LOCATION" ||
        typeUpper == "SHIFT LOCATION" ||
        typeUpper == "LOCATION SHIFTED" ||
        typeUpper == "NEW_CONNECTION" ||
        typeUpper == "NEW CONNECTION" ||
        typeUpper == "OTHERCALL" ||
        typeUpper == "OTHER" ||
        typeUpper == "OTHER CALL";

    // Determine the message text to show for this call type
    String messageText;
    switch (title) {
      case "Shift - Location":
        messageText = log.shiftingLocation.isNotEmpty
            ? log.shiftingLocation
            : log.customerMessage;
        break;
      case "New Connection":
        messageText = log.customerMessage.isNotEmpty
            ? log.customerMessage
            : log.customerName;
        break;
      default:
        messageText = log.customerMessage.isNotEmpty
            ? log.customerMessage
            : (log.complaintBrief.isNotEmpty &&
                    log.complaintBrief != "-" &&
                    log.complaintBrief.toLowerCase() != "null"
                ? log.complaintBrief
                : log.subIssue);
    }

    final bool isLogRescheduled = log.otherCallStatus.trim().toUpperCase() == "RESCHEDULED" ||
        log.calledStatus.trim().toUpperCase() == "RESCHEDULED" ||
        log.customerStatus.trim().toUpperCase() == "RESCHEDULED";

    final formattedEffectiveDate = _getEffectiveDateString(log);

    final dynamic rawRescheduledDate = (log.phoneOrderRescheduledDate.isNotEmpty &&
            log.phoneOrderRescheduledDate != "-" &&
            log.phoneOrderRescheduledDate != "null")
        ? log.phoneOrderRescheduledDate
        : (log.rescheduledDate.isNotEmpty &&
                log.rescheduledDate != "-" &&
                log.rescheduledDate != "null")
            ? log.rescheduledDate
            : "-";
    final formattedRescheduledDate = rawRescheduledDate != "-"
        ? _formatDateStringToWords(rawRescheduledDate)
        : "-";

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 33),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: greyE9E9),
          boxShadow: [
            BoxShadow(
              color: black0000.withOpacity(0.04),
              spreadRadius: 0,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row 1: Call Type Icon, Order Icon & Number, Statuses
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    _getCallTypeIconWidget(log.callType),
                    const SizedBox(width: 15),
                    Row(
                      children: [
                        const Icon(Icons.receipt_long_outlined,
                            size: 16, color: grey5454),
                        const SizedBox(width: 6),
                        Text_Widget(
                          text: log.orderNumber.isNotEmpty
                              ? log.orderNumber
                              : "-",
                          fontSize: font12,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        _buildOrderNumberCopyButton(context, log.orderNumber),
                      ],
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      height: height / 35,
                      width: width / 15,
                      decoration: BoxDecoration(
                        color: _getCardStatusColor(log, log.callType,
                            allLogs: allLogs),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: _getCardStatusText(log, log.callType,
                              allLogs: allLogs),
                          fontSize: font10,
                          color: Colors.white,
                          fontweight: wt600,
                        ),
                      ),
                    ),
                    sizedBoxWT10,
                    if (log.assignedTo == "Customer Care")
                      Consumer<ActivityLogsProvider>(
                        builder: (context, activityProvider, child) {
                          return GestureDetector(
                            onTap: () {},
                            child: activityProvider.buildStatusChangeDialog(
                              log.calledStatus,
                              log.id,
                              log.callType,
                              context,
                              log,
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ],
            ),
            sizedBoxHT10,

            // Row 2: Customer Message (Left) and Relevant Date / Acknowledgment (Right)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text_Widget(
                    text: messageText,
                    fontSize: font12,
                    fontweight: wt400,
                    color: black1111,
                    textOverflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        Text_Widget(
                          text: "Effective date :",
                          fontSize: font11,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: formattedEffectiveDate,
                          fontSize: font12,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                    if (isLogRescheduled && formattedRescheduledDate != "-") ...[
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Text_Widget(
                            text: "Rescheduled Date :",
                            fontSize: font11,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          sizedBoxWT10,
                          Text_Widget(
                            text: formattedRescheduledDate,
                            fontSize: font12,
                            fontweight: wt500,
                            color: black1111,
                          ),
                        ],
                      ),
                    ],
                    if (log.acknowledgmentStatus.isNotEmpty &&
                        log.acknowledgmentStatus != "-") ...[
                      const SizedBox(height: 6),
                      _buildAcknowledgmentBadge(log),
                    ],
                  ],
                ),
              ],
            ),
            if (log.cancellationReason.isNotEmpty &&
                log.cancellationReason != "-") ...[
              sizedBoxHT5,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: "Cancellation Reason: ",
                    fontSize: font11,
                    fontweight: wt600,
                    color: red3B30,
                  ),
                  Expanded(
                    child: Text_Widget(
                      text: log.cancellationReason,
                      fontSize: font11,
                      fontweight: wt400,
                      color: black1111,
                    ),
                  ),
                ],
              ),
            ],
            if (log.rescheduledReason.isNotEmpty &&
                log.rescheduledReason != "-" &&
                log.rescheduledReason != "null") ...[
              sizedBoxHT5,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: "Reschedule Reason: ",
                    fontSize: font11,
                    fontweight: wt600,
                    color: blue3F9D,
                  ),
                  Expanded(
                    child: Text_Widget(
                      text: log.rescheduledReason,
                      fontSize: font11,
                      fontweight: wt400,
                      color: black1111,
                    ),
                  ),
                ],
              ),
            ],
            sizedBoxHT10,

            // Row 3: Added Agent, Added Date, Assigned to
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (log.agentName.isNotEmpty && log.agentName != "-")
                      Padding(
                        padding: const EdgeInsets.only(bottom: 2),
                        child: Row(
                          children: [
                            Text_Widget(
                              text: "Added Agent: ",
                              fontSize: font10,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            Text_Widget(
                                text: _formatAgentWithRole(log),
                              fontSize: font10,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                      ),
                    Row(
                      children: [
                        Text_Widget(
                          text: "Added Date: ",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                        Text_Widget(
                          text:
                              outputDateTimeFormat.format(log.createdDateTime),
                          fontSize: font10,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                    if (log.paymentType == "Bank Transfer" ||
                        log.paymentType.trim().toUpperCase() == "BANK TRANSFER" ||
                        log.paymentType == "Payment Link" ||
                        log.paymentType.trim().toUpperCase() == "PAYMENT LINK") ...[
                      Row(
                        children: [
                          Text_Widget(
                            text: (log.paymentType == "Payment Link" || log.paymentType.trim().toUpperCase() == "PAYMENT LINK")
                                ? "Payment Link Status: "
                                : "Bank Transfer Status: ",
                            fontSize: font10,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          Builder(builder: (context) {
                            final statusStr = (log.paymentType == "Payment Link" || log.paymentType.trim().toUpperCase() == "PAYMENT LINK")
                                ? (log.paymentLinkStatus.isNotEmpty ? log.paymentLinkStatus : log.bankTransferStatus)
                                : log.bankTransferStatus;
                            return Text_Widget(
                              text: statusStr,
                              fontSize: font12,
                              fontweight: wt500,
                              color: statusStr.trim().toUpperCase() == "APPROVED"
                                  ? const Color(0xFF4CAF50)
                                  : statusStr.trim().toUpperCase() == "PENDING"
                                      ? const Color(0xFFFFC107)
                                      : statusStr.trim().toUpperCase() == "REJECTED"
                                          ? const Color(0xFFC62828)
                                          : black1111,
                            );
                          }),
                        ],
                      ),
                      if (log.referenceCode.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Row(
                            children: [
                              Text_Widget(
                                text: "Reference Code: ",
                                fontSize: font10,
                                fontweight: wt400,
                                color: grey5454,
                              ),
                              Text_Widget(
                                text: log.referenceCode,
                                fontSize: font10,
                                fontweight: wt500,
                                color: black1111,
                              ),
                            ],
                          ),
                        ),
                    ],
                  ],
                ),
                Text_Widget(
                  text: "Assigned to: ${log.assignedToDisplay}",
                  fontSize: font10,
                  fontweight: wt500,
                  color: grey5454,
                ),
              ],
            ),

            // Row 5: Action buttons (reschedule if applicable)
            if (canReschedule) ...[
              sizedBoxHT15,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (log.acknowledgmentStatus.toUpperCase() == "REJECTED" ||
                      log.otherCallStatus.toUpperCase() == "REASSIGN" ||
                      log.customerStatus.toUpperCase() == "REASSIGN" ||
                      log.calledStatus.toUpperCase() == "REASSIGN") ...[
                    // No reassign option for Customer Care when rejected/reassign pending with Sales Manager
                    const SizedBox.shrink(),
                  ] else ...[
                    InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            String taskDate = (log.deliveryDate.isNotEmpty &&
                                    log.deliveryDate != "-")
                                ? log.deliveryDate
                                : log.date;
                            return Reschedule_ShowDialog(
                              docID: log.id,
                              date: taskDate,
                              index: index,
                            );
                          },
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          border: Border.all(color: blue3F9D),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.calendar_today,
                              color: blue3F9D,
                              size: 16,
                            ),
                            sizedBoxWT5,
                            Text_Widget(
                              text: "Reschedule",
                              fontSize: font11,
                              fontweight: wt500,
                              color: blue3F9D,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  if (isCancellableCallType) ...[
                    const Spacer(),
                    Consumer<ActivityLogsProvider>(
                      builder: (context1, value10, child) {
                        return InkWell(
                          onTap: () {
                            value10.clearCancelCt();
                            showDialog(
                              context: context,
                              builder: (context) {
                                return CancelOrder_showDialogue(
                                  id: log.id,
                                  index: index,
                                  callType: log.callType,
                                );
                              },
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              border: Border.all(color: red3B30),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.cancel,
                                  color: red3B30,
                                  size: 16,
                                ),
                                sizedBoxWT5,
                                Text_Widget(
                                  text: "Cancel",
                                  fontSize: font11,
                                  fontweight: wt500,
                                  color: red3B30,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget buildStatusChip(String status, {VoidCallback? onTap}) {
    Color backgroundColor;
    Color textColor;
    Color borderColor;
    IconData? icon;
    Image? image;

    switch (status.toLowerCase()) {
      case 'pending':
        backgroundColor = Color(0xffFFF5CC);
        textColor = Color(0xffE5B800);
        borderColor = Color(0xffE5B800);
        icon = null;
        image = const Image(
          image: AssetImage(
            "assets/web/pending_icon.png",
          ),
          height: 15,
          width: 15,
        );
        break;
      case 'attending':
        backgroundColor = Colors.purple[50]!;
        textColor = Colors.purple[700]!;
        borderColor = Colors.purple[200]!;
        icon = Icons.person;
        break;
      case 'completed':
        backgroundColor = Colors.green[50]!;
        textColor = Colors.green[700]!;
        borderColor = Colors.green[200]!;
        icon = Icons.check_circle;
        break;
      default:
        backgroundColor = Colors.grey[50]!;
        textColor = Colors.grey[700]!;
        borderColor = Colors.grey[200]!;
        icon = Icons.info;
    }

    Widget statusWidget = Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          (icon == null && image != null)
              ? image
              : Icon(icon, size: 14, color: textColor),
          const SizedBox(width: 4),
          Text(
            status,
            style: GoogleFonts.poppins(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          // if (onTap != null) ...[
          const SizedBox(width: 4),
          Icon(Icons.keyboard_arrow_down, size: 18, color: textColor),
          // ],
        ],
      ),
    );

    // Wrap with GestureDetector if onTap is provided
    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: statusWidget,
      );
    }

    return statusWidget;
  }
}
