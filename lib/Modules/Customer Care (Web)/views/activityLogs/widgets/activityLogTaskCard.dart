import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../modalClass/activityModel.dart';
import 'activityLogTaskDetailsScreen.dart';

class ActivityLogTaskCard extends StatelessWidget {
  final ActivityModel task;

  const ActivityLogTaskCard({super.key, required this.task});

  static String getActivityType(String type) {
    switch (type.trim().toUpperCase()) {
      case 'TICKET':
      case 'TICKETS RAISED':
        return 'Tickets Raised';
      case 'PHONEORDER':
      case 'PHONE ORDER':
      case 'PHONE ORDERS':
        return 'Phone Orders';
      case 'SHIFT_LOCATION':
      case 'SHIFT LOCATION':
      case 'LOCATION SHIFTED':
        return 'Location Shifted';
      case 'MARK VACATION':
      case 'ON VACATION':
      case 'VACATION':
        return 'On Vacation';
      case 'PRODUCT RETURN':
      case 'RETURN PRODUCT':
        return 'Return Product';
      case 'OTHERCALL':
      case 'OTHER':
      case 'OTHER CALL':
        return 'Other';
      case 'NEW_CONNECTION':
      case 'NEW CONNECTION':
        return 'New Connection';
      case 'SERVICE_REQUEST':
      case 'SERVICE REQUEST':
        return 'Service Request';
      case 'NEW CUSTOMER':
        return 'New Customer';
      case 'EXISTING CUSTOMER':
        return 'Existing Customer';
      case 'CALL_BACK':
      case 'CALL BACK':
        return 'Call Back';
      case 'CANCELLED_ORDER':
      case 'CANCELLED ORDER':
      case 'CANCEL ORDER':
        return 'Cancelled Orders';
      default:
        return type.isNotEmpty ? type : 'Activity';
    }
  }

  static Color getColorForCallType(String callType) {
    switch (callType.toUpperCase().trim()) {
      case 'ALL':
        return Colors.blue[700]!;
      case 'PHONEORDER':
      case 'PHONE ORDER':
      case 'PHONE ORDERS':
        return Colors.blue[700]!;
      case 'TICKET':
      case 'TICKETS RAISED':
        return Colors.orange[700]!;
      case 'SERVICE_REQUEST':
      case 'SERVICE REQUEST':
        return Colors.orange[700]!;
      case 'NEW CUSTOMER':
      case 'EXISTING CUSTOMER':
        return Colors.blue[700]!;
      case 'SHIFT_LOCATION':
      case 'SHIFT LOCATION':
      case 'LOCATION SHIFTED':
        return const Color(0xff00C6E1);
      case 'PRODUCT RETURN':
      case 'RETURN PRODUCT':
        return Colors.green[700]!;
      case 'NEW_CONNECTION':
      case 'NEW CONNECTION':
        return Colors.purple[700]!;
      case 'OTHERCALL':
      case 'OTHER':
      case 'OTHER CALL':
        return Colors.grey[700]!;
      case 'MARK VACATION':
      case 'ON VACATION':
      case 'VACATION':
        return const Color(0xffDBD300);
      case 'CALL_BACK':
      case 'CALL BACK':
        return Colors.teal[700]!;
      case 'CANCELLED_ORDER':
      case 'CANCELLED ORDER':
      case 'CANCEL ORDER':
        return const Color(0xFFC62828);
      default:
        return Colors.grey[700]!;
    }
  }

  static String getIconForCallType(String callType) {
    switch (callType.toUpperCase().trim()) {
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
      case 'NEW CUSTOMER':
      case 'EXISTING CUSTOMER':
      case 'EXISTING_CUSTOMER':
        return 'assets/web/icons/newCusBlkColor.jpg';
      case 'SHIFT_LOCATION':
      case 'SHIFT LOCATION':
      case 'LOCATION SHIFTED':
        return 'assets/web/icons/locationShiftedBlbColor.jpg';
      case 'PRODUCT RETURN':
      case 'RETURN PRODUCT':
        return 'assets/web/icons/return_product_white.png';
      case 'NEW_CONNECTION':
      case 'NEW CONNECTION':
        return 'assets/icons/newCustomerBlkColor.png';
      case 'OTHERCALL':
      case 'OTHER':
      case 'OTHER CALL':
        return 'assets/web/icons/otherIconBlkColor.png';
      case 'MARK VACATION':
      case 'ON VACATION':
      case 'VACATION':
        return 'assets/web/icons/vacation_white.png';
      case 'CANCELLED_ORDER':
      case 'CANCELLED ORDER':
      case 'CANCEL ORDER':
        return 'assets/icons/canceldsricon.png';
      case 'CALL_BACK':
      case 'CALL BACK':
        return 'assets/web/icons/callingIcon.png';
      default:
        return 'assets/web/icons/callingIcon.png';
    }
  }

  static String getChannelIcon(String channel) {
    switch (channel.toLowerCase().trim()) {
      case 'call':
        return 'assets/web/icons/callingIcon.png';
      case 'whatsapp':
        return 'assets/web/icons/wati.png';
      case 'mail':
        return 'assets/web/icons/mail.png';
      case 'app':
        return 'assets/web/icons/laptop-phone-sync.png';
      case 'other':
        return 'assets/web/icons/basil_other.png';
      default:
        return 'assets/web/icons/callingIcon.png';
    }
  }

  Widget _buildInfoField(
    IconData icon,
    String label,
    String value, {
    Color? iconColor,
    bool showCopy = false,
  }) {
    if (value.isEmpty || value == "-") {
      return const SizedBox.shrink();
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 14,
          color: iconColor ?? Colors.grey[500],
        ),
        const SizedBox(width: 4),
        Text(
          value,
          style: GoogleFonts.poppins(
            color: Colors.grey[700],
            fontWeight: FontWeight.w400,
            fontSize: 12,
          ),
        ),
        if (showCopy) ...[
          const SizedBox(width: 4),
          Builder(
            builder: (context) {
              return InkWell(
                onTap: () {
                  Clipboard.setData(ClipboardData(text: value));
                  final screenWidth = MediaQuery.of(context).size.width;
                  final leftMargin =
                      (screenWidth - 320).clamp(16.0, double.infinity);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("$label copied: $value"),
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
              );
            },
          ),
        ],
      ],
    );
  }

  static String _formatEffectiveDateTime(dynamic rawVal) {
    if (rawVal == null) return "-";
    String trimmed = rawVal.toString().trim();
    if (trimmed.isEmpty ||
        trimmed == '-' ||
        trimmed.toLowerCase() == 'null' ||
        trimmed.toLowerCase() == 'n/a' ||
        trimmed == '---') {
      return "-";
    }

    try {
      DateTime? dt;
      if (rawVal is Timestamp) {
        dt = rawVal.toDate();
      } else if (rawVal is DateTime) {
        dt = rawVal;
      } else {
        final ts = int.tryParse(trimmed);
        if (ts != null && ts > 0) {
          DateTime epochDt = ts.toString().length == 10
              ? DateTime.fromMillisecondsSinceEpoch(ts * 1000)
              : DateTime.fromMillisecondsSinceEpoch(ts);
          dt = epochDt.toUtc().add(const Duration(hours: 4));
        } else {
          dt = DateTime.tryParse(trimmed);
          if (dt == null) {
            final patterns = [
              'dd-MM-yyyy HH:mm:ss',
              'dd-MM-yyyy hh:mm a',
              'dd/MM/yyyy HH:mm:ss',
              'dd/MM/yyyy hh:mm a',
              'yyyy-MM-dd HH:mm:ss',
              'dd-MM-yyyy',
              'dd/MM/yyyy',
              'yyyy-MM-dd',
              'dd MMM yyyy',
              'dd MMMM yyyy',
            ];
            for (final p in patterns) {
              try {
                dt = DateFormat(p).parse(trimmed);
                break;
              } catch (_) {}
            }
          }
        }
      }

      if (dt != null) {
        return DateFormat('dd MMMM yyyy').format(dt);
      }
    } catch (_) {}

    return trimmed;
  }

  static String getEffectiveDateTime(ActivityModel task) {
    try {
      if (task.effectiveDate.year > 1970) {
        return _formatEffectiveDateTime(task.effectiveDate);
      }
      if (task.stringEffective.isNotEmpty &&
          task.stringEffective != "-" &&
          task.stringEffective != "null") {
        return _formatEffectiveDateTime(task.stringEffective);
      }

      final type = task.callType.trim().toUpperCase();
      if (type == "SHIFT_LOCATION" ||
          type == "SHIFT LOCATION" ||
          type == "LOCATION SHIFTED" ||
          type == "LOCATION_SHIFTED" ||
          type == "SHIFT - LOCATION") {
        if (task.shiftedDate.isNotEmpty &&
            task.shiftedDate != "-" &&
            task.shiftedDate != "null") {
          return _formatEffectiveDateTime(task.shiftedDate);
        }
      } else if (type == "MARK VACATION" ||
          type == "MARK_VACATION" ||
          type == "VACATION" ||
          type == "ON VACATION") {
        if (task.vacationFromDate.isNotEmpty &&
            task.vacationFromDate != "-" &&
            task.vacationFromDate != "null") {
          return _formatEffectiveDateTime(task.vacationFromDate);
        }
      } else if (type == "PRODUCT RETURN" ||
          type == "PRODUCT_RETURN" ||
          type == "RETURN PRODUCT" ||
          type == "RETURN_PRODUCT") {
        if (task.productReturnData != null &&
            task.productReturnData!['returnDate'] != null &&
            task.productReturnData!['returnDate'].toString().isNotEmpty &&
            task.productReturnData!['returnDate'].toString() != "-" &&
            task.productReturnData!['returnDate'].toString() != "null") {
          return _formatEffectiveDateTime(task.productReturnData!['returnDate']);
        }
        if (task.returnDate != null) {
          return _formatEffectiveDateTime(task.returnDate);
        }
      }

      if (task.deliveryDate.isNotEmpty &&
          task.deliveryDate != "-" &&
          task.deliveryDate != "null") {
        return _formatEffectiveDateTime(task.deliveryDate);
      }
      if (task.date.isNotEmpty && task.date != "-" && task.date != "null") {
        return _formatEffectiveDateTime(task.date);
      }
      if (task.createdDateTime.year > 1970) {
        return _formatEffectiveDateTime(task.createdDateTime);
      }
    } catch (_) {}

    return "-";
  }

  static String getBookingDateTime(ActivityModel task) {
    try {
      final ct = task.callType.trim().toUpperCase();
      if ((ct == 'NEW CUSTOMER' ||
           ct == 'NEW_CUSTOMER' ||
           ct == 'EXISTING CUSTOMER' ||
           ct == 'EXISTING_CUSTOMER' ||
           ct == 'NEW CONNECTION' ||
           ct == 'NEW_CONNECTION') &&
          task.createdDateTime.year > 1970) {
        return DateFormat('dd MMMM yyyy, hh:mm a').format(task.createdDateTime);
      }

      // 1. Try integer epoch timestamps (seconds or milliseconds)
      final dateTs = int.tryParse(task.date.toString().trim());
      final timeTs = int.tryParse(task.time.toString().trim());

      DateTime? dateTime;

      if (dateTs != null && dateTs > 0) {
        dateTime = dateTs.toString().length == 10
            ? DateTime.fromMillisecondsSinceEpoch(dateTs * 1000)
            : DateTime.fromMillisecondsSinceEpoch(dateTs);
      } else if (timeTs != null && timeTs > 0) {
        dateTime = timeTs.toString().length == 10
            ? DateTime.fromMillisecondsSinceEpoch(timeTs * 1000)
            : DateTime.fromMillisecondsSinceEpoch(timeTs);
      }

      if (dateTime != null) {
        final uaeDateTime = dateTime.toUtc().add(const Duration(hours: 4));
        return DateFormat('dd MMMM yyyy, hh:mm a').format(uaeDateTime);
      }

      // 2. Check if task.time is a full DateTime string (e.g. "2026-10-30 00:10:27")
      final timeStr = task.time.toString().trim();
      if (timeStr.isNotEmpty && timeStr != '-' && timeStr.toLowerCase() != 'null') {
        DateTime? parsedTimeDt = DateTime.tryParse(timeStr);
        if (parsedTimeDt != null) {
          return DateFormat('dd MMMM yyyy, hh:mm a').format(parsedTimeDt);
        }
      }

      // 3. Format Date portion
      String datePart = task.date.toString().trim();
      if (datePart.isNotEmpty && datePart != '-' && datePart.toLowerCase() != 'null') {
        DateTime? parsedDate = DateTime.tryParse(datePart);
        if (parsedDate == null) {
          try {
            parsedDate = DateFormat('dd-MM-yyyy').parse(datePart);
          } catch (_) {}
        }
        if (parsedDate == null) {
          try {
            parsedDate = DateFormat('dd/MM/yyyy').parse(datePart);
          } catch (_) {}
        }
        if (parsedDate != null) {
          datePart = DateFormat('dd MMMM yyyy').format(parsedDate);
        }
      } else if (task.createdDateTime.year > 1970) {
        datePart = DateFormat('dd MMMM yyyy').format(task.createdDateTime);
      } else {
        datePart = '';
      }

      // 4. Format Time portion
      String timePart = task.time.toString().trim();
      if (timePart.isNotEmpty && timePart != '-' && timePart.toLowerCase() != 'null') {
        try {
          DateTime parsedT = DateFormat('hh:mm a').parse(timePart);
          timePart = DateFormat('hh:mm a').format(parsedT);
        } catch (_) {
          try {
            DateTime parsedT = DateFormat('HH:mm:ss').parse(timePart);
            timePart = DateFormat('hh:mm a').format(parsedT);
          } catch (_) {
            try {
              DateTime parsedT = DateFormat('HH:mm').parse(timePart);
              timePart = DateFormat('hh:mm a').format(parsedT);
            } catch (_) {}
          }
        }
      } else if (task.createdDateTime.year > 1970) {
        timePart = DateFormat('hh:mm a').format(task.createdDateTime);
      } else {
        timePart = '';
      }

      if (datePart.isNotEmpty && timePart.isNotEmpty) {
        return '$datePart, $timePart';
      } else if (datePart.isNotEmpty) {
        return datePart;
      } else if (timePart.isNotEmpty) {
        return timePart;
      }

      if (task.createdDateTime.year > 1970) {
        return DateFormat('dd MMMM yyyy, hh:mm a').format(task.createdDateTime);
      }

      return '-';
    } catch (e) {
      return '${task.date}  ${task.time}'.trim();
    }
  }

  static String formatFullDateTime(dynamic rawVal, [dynamic dateFallback, dynamic timeFallback]) {
    if (rawVal == null) return '';
    String trimmed = rawVal.toString().trim();
    if (trimmed.isEmpty ||
        trimmed == '-' ||
        trimmed.toLowerCase() == 'null' ||
        trimmed.toLowerCase() == 'n/a' ||
        trimmed == '---') {
      return '';
    }

    // 1. If it's a Timestamp, DateTime, or numeric epoch
    if (rawVal is Timestamp) {
      return DateFormat('dd MMMM yyyy, hh:mm a').format(rawVal.toDate());
    }
    if (rawVal is DateTime) {
      return DateFormat('dd MMMM yyyy, hh:mm a').format(rawVal);
    }
    final ts = int.tryParse(trimmed);
    if (ts != null && ts > 0 && trimmed.length >= 10) {
      DateTime dt = trimmed.length == 10
          ? DateTime.fromMillisecondsSinceEpoch(ts * 1000)
          : DateTime.fromMillisecondsSinceEpoch(ts);
      final uaeDt = dt.toUtc().add(const Duration(hours: 4));
      return DateFormat('dd MMMM yyyy, hh:mm a').format(uaeDt);
    }

    // 2. Check if already formatted as "dd MMMM yyyy, hh:mm a"
    if (RegExp(r'^\d{1,2}\s+[A-Za-z]+\s+\d{4},\s*\d{1,2}:\d{2}\s*(?:AM|PM|am|pm)$').hasMatch(trimmed)) {
      return trimmed;
    }

    // 3. Try to parse as full DateTime
    DateTime? dt = DateTime.tryParse(trimmed);
    final patterns = [
      'yyyy-MM-dd HH:mm:ss',
      'yyyy-MM-dd HH:mm',
      'dd-MM-yyyy hh:mm a',
      'dd/MM/yyyy hh:mm a',
      'dd-MM-yyyy HH:mm:ss',
      'dd/MM/yyyy HH:mm:ss',
      'dd-MM-yyyy HH:mm',
      'dd/MM/yyyy HH:mm',
      'dd MMM yyyy, hh:mm a',
      'dd MMMM yyyy, hh:mm a',
      'dd MMM yyyy HH:mm:ss',
      'dd MMMM yyyy HH:mm:ss',
      'yyyy/MM/dd HH:mm:ss',
      'yyyy/MM/dd HH:mm',
    ];
    if (dt == null) {
      for (final pattern in patterns) {
        try {
          dt = DateFormat(pattern).parse(trimmed);
          break;
        } catch (_) {}
      }
    }

    if (dt != null) {
      if (dt.hour == 0 && dt.minute == 0 && dt.second == 0 && !trimmed.contains(':')) {
        // Only had date portion, check if timeFallback is available
        if (timeFallback != null) {
          String tStr = timeFallback.toString().trim();
          DateTime? parsedTime;
          try {
            parsedTime = DateFormat('hh:mm a').parse(tStr);
          } catch (_) {
            try {
              parsedTime = DateFormat('HH:mm:ss').parse(tStr);
            } catch (_) {
              try {
                parsedTime = DateFormat('HH:mm').parse(tStr);
              } catch (_) {}
            }
          }
          if (parsedTime != null) {
            dt = DateTime(dt.year, dt.month, dt.day, parsedTime.hour, parsedTime.minute, parsedTime.second);
            return DateFormat('dd MMMM yyyy, hh:mm a').format(dt);
          }
          if (tStr.isNotEmpty && tStr != '-' && tStr.toLowerCase() != 'null') {
            return '${DateFormat('dd MMMM yyyy').format(dt)}, $tStr';
          }
        }
        return DateFormat('dd MMMM yyyy').format(dt);
      }
      return DateFormat('dd MMMM yyyy, hh:mm a').format(dt);
    }

    // 4. Check if trimmed is TIME ONLY (e.g. "11:30 AM", "14:20:00")
    DateTime? timeOnly;
    final timePatterns = ['hh:mm a', 'h:mm a', 'HH:mm:ss', 'HH:mm'];
    for (final tp in timePatterns) {
      try {
        timeOnly = DateFormat(tp).parse(trimmed);
        break;
      } catch (_) {}
    }

    if (timeOnly != null && dateFallback != null) {
      String dStr = dateFallback.toString().trim();
      DateTime? dPart;
      if (dateFallback is Timestamp) {
        dPart = dateFallback.toDate();
      } else if (dateFallback is DateTime) {
        dPart = dateFallback;
      } else if (dStr.isNotEmpty && dStr != '-' && dStr.toLowerCase() != 'null') {
        dPart = DateTime.tryParse(dStr);
        final datePatterns = [
          'dd-MM-yyyy',
          'dd/MM/yyyy',
          'yyyy-MM-dd',
          'dd MMM yyyy',
          'dd MMMM yyyy',
          'yyyy/MM/dd',
        ];
        if (dPart == null) {
          for (final dp in datePatterns) {
            try {
              dPart = DateFormat(dp).parse(dStr);
              break;
            } catch (_) {}
          }
        }
      }
      if (dPart != null) {
        final combined = DateTime(dPart.year, dPart.month, dPart.day, timeOnly.hour, timeOnly.minute, timeOnly.second);
        return DateFormat('dd MMMM yyyy, hh:mm a').format(combined);
      }
      if (dStr.isNotEmpty && dStr != '-' && dStr.toLowerCase() != 'null') {
        return '$dStr, $trimmed';
      }
    }

    // 5. Check if trimmed is DATE ONLY
    final datePatterns = [
      'dd-MM-yyyy',
      'dd/MM/yyyy',
      'yyyy-MM-dd',
      'dd MMM yyyy',
      'dd MMMM yyyy',
      'yyyy/MM/dd',
    ];
    for (final dp in datePatterns) {
      try {
        final dOnly = DateFormat(dp).parse(trimmed);
        if (timeFallback != null) {
          String tStr = timeFallback.toString().trim();
          if (tStr.isNotEmpty && tStr != '-' && tStr.toLowerCase() != 'null') {
            return '${DateFormat('dd MMMM yyyy').format(dOnly)}, $tStr';
          }
        }
        return DateFormat('dd MMMM yyyy').format(dOnly);
      } catch (_) {}
    }

    return trimmed;
  }

  static String getStatusText(ActivityModel activity) =>
      _getStatusText(activity);

  static String _getStatusText(ActivityModel activity) {
    switch (activity.callType.toUpperCase().trim()) {
      case 'CALL_BACK':
      case 'CALL BACK':
        return activity.calledStatus.isNotEmpty ? activity.calledStatus : "Pending";
      case 'TICKET':
      case 'TICKETS RAISED':
        return activity.otherCallStatus.isNotEmpty
            ? activity.otherCallStatus
            : (activity.customerStatus.isNotEmpty ? activity.customerStatus : "Pending");
      case 'PHONEORDER':
      case 'PHONE ORDER':
      case 'PHONE_ORDER':
      case 'PHONEORDERS':
      case 'PHONE_ORDERS':
      case 'PHONE ORDERS':
        final status = activity.phoneOrderDeliveryStatus.toUpperCase().trim();
        return status == "PENDING"
            ? "Pending"
            : status == "ATTENDING"
                ? "Attending"
                : status == "CANCELLED"
                    ? "Cancelled"
                    : status == "RESCHEDULED"
                        ? "Rescheduled"
                        : status == "DELIVERED"
                            ? "Delivered"
                            : (activity.phoneOrderDeliveryStatus.isNotEmpty
                                ? activity.phoneOrderDeliveryStatus
                                : "Pending");
      case 'SHIFT_LOCATION':
      case 'SHIFT LOCATION':
      case 'LOCATION SHIFTED':
        return activity.shiftedStatus.isNotEmpty
            ? activity.shiftedStatus
            : (activity.otherCallStatus.isNotEmpty
                ? activity.otherCallStatus
                : "Pending");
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
                        : (activity.returnStatus.isNotEmpty
                            ? activity.returnStatus
                            : "Pending");
      case 'OTHERCALL':
      case 'OTHER':
      case 'OTHER CALL':
        return activity.otherCallStatus.isNotEmpty ? activity.otherCallStatus : "Pending";
      case 'MARK VACATION':
      case 'ON VACATION':
      case 'VACATION':
      case 'MARK_VACATION':
        final vStatus = activity.vacationStatus.toUpperCase().trim();
        return vStatus.isEmpty || vStatus == "-"
            ? (activity.correspondedStatus.isEmpty || activity.correspondedStatus == "-"
                ? "On Vacation"
                : activity.correspondedStatus)
            : (vStatus == "ON_VACATION" || vStatus == "ON VACATION")
                ? "On Vacation"
                : (vStatus == "CANCELLED" || vStatus == "CANCELED")
                    ? "Cancelled"
                    : vStatus == "COMPLETED"
                        ? "Completed"
                        : activity.vacationStatus;
      case 'NEW_CONNECTION':
      case 'NEW CONNECTION':
      case 'SERVICE_REQUEST':
      case 'SERVICE REQUEST':
      case 'NEW CUSTOMER':
      case 'EXISTING CUSTOMER':
        return activity.customerStatus.isNotEmpty && activity.customerStatus != "-"
            ? activity.customerStatus
            : (activity.calledStatus.isNotEmpty && activity.calledStatus != "-"
                ? activity.calledStatus
                : "Pending");
      case 'CANCELLED_ORDER':
      case 'CANCELLED ORDER':
      case 'CANCEL ORDER':
        return "Cancelled";
      default:
        return activity.correspondedStatus.isNotEmpty && activity.correspondedStatus != "-"
            ? activity.correspondedStatus
            : (activity.calledStatus.isNotEmpty ? activity.calledStatus : "Pending");
    }
  }

  static Widget buildStatusBadge(ActivityModel task) =>
      _buildSingleStatusContainer(task);

  static Widget _buildSingleStatusContainer(ActivityModel task) {
    String status = _getStatusText(task).trim();
    if (status.isEmpty || status == "-") {
      status = "Pending";
    }

    Color backgroundColor;
    Color textColor;
    IconData? icon;
    Image? image;

    switch (status.toUpperCase()) {
      case 'PENDING':
        backgroundColor = const Color(0xFFFFCC80);
        textColor = Colors.white;
        image = const Image(
          image: AssetImage("assets/web/pending_icon.png"),
          height: 15,
          width: 15,
        );
        break;

      case 'REASSIGN':
        backgroundColor = const Color(0xFFE65100);
        textColor = Colors.white;
        icon = Icons.replay;
        break;

      case 'ATTENDING':
        backgroundColor = const Color(0xFF7986CB);
        textColor = Colors.white;
        icon = Icons.person;
        break;

      case 'COMPLETED':
      case 'DELIVERED':
      case 'RESOLVED':
      case 'VERIFIED':
      case 'ACTIVE':
      case 'ACCEPTED':
        backgroundColor = const Color(0xFF4CAF50);
        textColor = Colors.white;
        icon = Icons.check;
        break;

      case 'CANCELLED':
      case 'REJECTED':
        backgroundColor = const Color(0xFFC62828);
        textColor = Colors.white;
        icon = Icons.cancel;
        break;

      case 'RESCHEDULE':
      case 'RESCHEDULED':
        backgroundColor = const Color(0xFF78909C);
        textColor = Colors.white;
        icon = Icons.schedule;
        break;

      default:
        backgroundColor = const Color(0xFF91C4BF);
        textColor = Colors.white;
        icon = Icons.info;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: icon == null && image != null ? Colors.transparent : textColor,
              shape: BoxShape.circle,
            ),
            child: (icon == null && image != null)
                ? image
                : Icon(
                    icon,
                    size: 10,
                    color: Colors.white,
                  ),
          ),
          const SizedBox(width: 6),
          Text(
            status,
            style: GoogleFonts.poppins(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildAcknowledgmentBadge(ActivityModel task) {
    final ackStatus = task.acknowledgmentStatus.trim().toUpperCase();
    final rawBy = task.acknowledgedBy.trim();
    final ackBy = (rawBy.isNotEmpty &&
            rawBy != '-' &&
            rawBy.toLowerCase() != 'null')
        ? rawBy
        : '';
    final ackTime = formatFullDateTime(task.acknowledgedAt);

    if ((ackStatus.isEmpty || ackStatus == '-' || ackStatus == 'NULL') &&
        ackBy.isEmpty &&
        ackTime.isEmpty) {
      return const SizedBox.shrink();
    }

    Color bgColor;
    Color borderColor;
    Color fgColor;
    IconData icon;
    String statusLabel;

    switch (ackStatus) {
      case 'ACCEPTED':
        bgColor = const Color(0xFFF0FDF4);
        borderColor = const Color(0xFFBBF7D0);
        fgColor = const Color(0xFF15803D);
        icon = Icons.check_circle_outline;
        statusLabel = 'Accepted';
        break;
      case 'REJECTED':
        bgColor = const Color(0xFFFEF2F2);
        borderColor = const Color(0xFFFECACA);
        fgColor = const Color(0xFFB91C1C);
        icon = Icons.cancel_outlined;
        statusLabel = 'Rejected';
        break;
      case 'CANCELLED':
      case 'CANCELED':
        bgColor = const Color(0xFFFEF2F2);
        borderColor = const Color(0xFFFECACA);
        fgColor = const Color(0xFFB91C1C);
        icon = Icons.cancel_outlined;
        statusLabel = 'Cancelled';
        break;
      case 'PENDING':
        bgColor = const Color(0xFFFFF7ED);
        borderColor = const Color(0xFFFED7AA);
        fgColor = const Color(0xFFC2410C);
        icon = Icons.hourglass_empty;
        statusLabel = 'Ack: Pending';
        break;
      default:
        bgColor = const Color(0xFFF1F5F9);
        borderColor = const Color(0xFFCBD5E1);
        fgColor = const Color(0xFF334155);
        icon = Icons.verified_user_outlined;
        statusLabel = ackStatus.isNotEmpty && ackStatus != '-' && ackStatus != 'NULL'
            ? ackStatus[0] + ackStatus.substring(1).toLowerCase()
            : 'Acknowledged';
    }

    final parts = <String>[
      statusLabel,
      if (ackBy.isNotEmpty) 'by $ackBy',
      if (ackTime.isNotEmpty) '• $ackTime',
    ];

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 340),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: borderColor, width: 0.8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: fgColor),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                parts.join(' '),
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  color: fgColor,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _getDateTimeText(ActivityModel activity) {
    final callType = activity.callType.toUpperCase().trim();
    if (callType == 'PHONEORDER' ||
        callType == 'PHONE ORDER' ||
        callType == 'PHONE_ORDER' ||
        callType == 'PHONEORDERS' ||
        callType == 'PHONE_ORDERS' ||
        callType == 'PHONE ORDERS') {
      final status = _getStatusText(activity).toUpperCase().trim();
      if (status == 'RESCHEDULED' || status == 'CANCELLED') {
        return activity.statusActionDateTime.isEmpty
            ? ""
            : activity.statusActionDateTime;
      }
      if (activity.deliveryTime.isNotEmpty && activity.deliveryTime != "-") {
        if (activity.deliveryTime.startsWith(RegExp(r'^\d{4}-\d{2}-\d{2}'))) {
          return activity.deliveryTime;
        }
        if (activity.deliveryDate.isNotEmpty && activity.deliveryDate != "-") {
          return "${activity.deliveryDate} ${activity.deliveryTime}";
        }
        return activity.deliveryTime;
      }
      if (activity.deliveryDate.isNotEmpty && activity.deliveryDate != "-") {
        return activity.deliveryDate;
      }
    }
    if (callType == 'MARK VACATION' ||
        callType == 'ON VACATION' ||
        callType == 'VACATION' ||
        callType == 'MARK_VACATION') {
      if (activity.statusActionDateTime.isNotEmpty &&
          activity.statusActionDateTime != "-") {
        if (RegExp(r'^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}$')
            .hasMatch(activity.statusActionDateTime.trim())) {
          return activity.statusActionDateTime;
        }
        String uaeFormatted = ActivityModel.formatToUAEFormattedTime(
            activity.statusActionDateTime, activity.date);
        return uaeFormatted != "-"
            ? uaeFormatted
            : activity.statusActionDateTime;
      }
    }
    return activity.statusActionDateTime.isEmpty || activity.statusActionDateTime == "-"
        ? ""
        : activity.statusActionDateTime;
  }

  static String getActionTimeText(ActivityModel task, String statusUpper) {
    dynamic dateFallback = task.date.isNotEmpty && task.date != '-'
        ? task.date
        : (task.deliveryDate.isNotEmpty && task.deliveryDate != '-'
            ? task.deliveryDate
            : (task.createdDateTime.year > 1970 ? task.createdDateTime : null));

    dynamic timeFallback = task.time.isNotEmpty && task.time != '-'
        ? task.time
        : (task.deliveryTime.isNotEmpty && task.deliveryTime != '-'
            ? task.deliveryTime
            : null);

    // 1. Delivered / Completed / Resolved / Verified
    if (statusUpper == 'DELIVERED' ||
        statusUpper == 'COMPLETED' ||
        statusUpper == 'RESOLVED' ||
        statusUpper == 'VERIFIED' ||
        statusUpper == 'ACTIVE' ||
        statusUpper == 'ACCEPTED') {
      // Priority 1: Check completedDate (from COMPLETED_DATE)
      if (task.completedDate != null &&
          task.completedDate != '-' &&
          task.completedDate.toString().trim().isNotEmpty &&
          task.completedDate.toString().trim() != 'null') {
        final formatted = formatFullDateTime(task.completedDate, dateFallback, timeFallback);
        if (formatted.isNotEmpty) return formatted;
      }

      // Priority 2: Check completedByDate
      if (task.completedByDate.isNotEmpty &&
          task.completedByDate != '-' &&
          task.completedByDate.toLowerCase() != 'null') {
        final formatted = formatFullDateTime(task.completedByDate, dateFallback, timeFallback);
        if (formatted.isNotEmpty) return formatted;
      }

      // Priority 3: Check deliveredDate
      if (task.deliveredDate != null &&
          task.deliveredDate != '-' &&
          task.deliveredDate.toString().trim().isNotEmpty &&
          task.deliveredDate.toString().trim() != 'null') {
        final formatted = formatFullDateTime(task.deliveredDate, dateFallback, timeFallback);
        if (formatted.isNotEmpty) return formatted;
      }

      // Priority 4: Check statusActionDateTime
      if (task.statusActionDateTime.isNotEmpty &&
          task.statusActionDateTime != '-' &&
          task.statusActionDateTime.toLowerCase() != 'null') {
        final formatted = formatFullDateTime(task.statusActionDateTime, dateFallback, timeFallback);
        if (formatted.isNotEmpty) return formatted;
      }

      // Priority 5: Fallback to delivery date/time
      if (task.deliveryDate.isNotEmpty &&
          task.deliveryDate != '-' &&
          task.deliveryTime.isNotEmpty &&
          task.deliveryTime != '-') {
        final combined = '${task.deliveryDate} ${task.deliveryTime}';
        final formatted = formatFullDateTime(combined, dateFallback, timeFallback);
        if (formatted.isNotEmpty) return formatted;
      }

      if (task.deliveryTime.isNotEmpty && task.deliveryTime != '-') {
        final formatted = formatFullDateTime(task.deliveryTime, dateFallback, timeFallback);
        if (formatted.isNotEmpty) return formatted;
      }
    }

    // 2. Cancelled / Rejected
    if (statusUpper == 'CANCELLED' || statusUpper == 'CANCELED' || statusUpper == 'REJECTED') {
      if (task.cancelledDate != null &&
          task.cancelledDate != '-' &&
          task.cancelledDate.toString().trim().isNotEmpty &&
          task.cancelledDate.toString().trim() != 'null') {
        final formatted = formatFullDateTime(task.cancelledDate, dateFallback, timeFallback);
        if (formatted.isNotEmpty) return formatted;
      }

      if (task.statusActionDateTime.isNotEmpty &&
          task.statusActionDateTime != '-' &&
          task.statusActionDateTime.toLowerCase() != 'null') {
        final formatted = formatFullDateTime(task.statusActionDateTime, dateFallback, timeFallback);
        if (formatted.isNotEmpty) return formatted;
      }
    }

    // 3. Rescheduled
    if (statusUpper == 'RESCHEDULE' || statusUpper == 'RESCHEDULED') {
      if (task.rescheduledDate.isNotEmpty &&
          task.rescheduledDate != '-' &&
          task.rescheduledDate.toLowerCase() != 'null') {
        final formatted = formatFullDateTime(task.rescheduledDate, dateFallback, timeFallback);
        if (formatted.isNotEmpty) return formatted;
      }

      if (task.statusActionDateTime.isNotEmpty &&
          task.statusActionDateTime != '-' &&
          task.statusActionDateTime.toLowerCase() != 'null') {
        final formatted = formatFullDateTime(task.statusActionDateTime, dateFallback, timeFallback);
        if (formatted.isNotEmpty) return formatted;
      }
    }

    // 4. Default from statusActionDateTime
    final actionDt = task.statusActionDateTime.trim();
    if (actionDt.isNotEmpty && actionDt != '-' && actionDt.toLowerCase() != 'null') {
      final formatted = formatFullDateTime(actionDt, dateFallback, timeFallback);
      if (formatted.isNotEmpty) return formatted;
    }

    // 5. Fallback to _getDateTimeText
    final dtText = _getDateTimeText(task);
    if (dtText.isNotEmpty && dtText != '-' && dtText.toLowerCase() != 'null') {
      final formatted = formatFullDateTime(dtText, dateFallback, timeFallback);
      if (formatted.isNotEmpty) return formatted;
    }

    return "";
  }

  @override
  Widget build(BuildContext context) {
    String routeStr = task.customerRoute.isNotEmpty && task.customerRoute != "-"
        ? task.customerRoute
        : task.assignedRoute;

    String locationStr = task.location.isNotEmpty && task.location != "-"
        ? task.location
        : (task.customerRegion.isNotEmpty && task.customerRegion != "-"
            ? task.customerRegion
            : (task.shiftedLocation.isNotEmpty && task.shiftedLocation != "-"
                ? task.shiftedLocation
                : (task.shiftingLocation.isNotEmpty &&
                        task.shiftingLocation != "No Location selected"
                    ? task.shiftingLocation
                    : "-")));

    String buildingStr = "";
    if (task.customerBuildingName.isNotEmpty &&
        task.customerBuildingName != "-") {
      buildingStr += task.customerBuildingName;
    }
    if (task.buildingNumber.isNotEmpty && task.buildingNumber != "-") {
      if (buildingStr.isNotEmpty) {
        buildingStr += " (${task.buildingNumber})";
      } else {
        buildingStr = task.buildingNumber;
      }
    }

    final statusStr = _getStatusText(task).trim();
    final statusUpper = statusStr.toUpperCase();
    final isPending = statusUpper == 'PENDING' || statusUpper.isEmpty;

    String actionLabel = 'Completed';
    IconData actionIcon = Icons.check_circle_outline;
    Color actionColor = Colors.green[700]!;

    if (statusUpper == 'CANCELLED' || statusUpper == 'CANCELED' || statusUpper == 'REJECTED') {
      actionLabel = statusUpper == 'REJECTED' ? 'Rejected' : 'Cancelled';
      actionIcon = Icons.cancel_outlined;
      actionColor = const Color(0xFFC62828);
    } else if (statusUpper == 'RESCHEDULE' || statusUpper == 'RESCHEDULED') {
      actionLabel = 'Rescheduled';
      actionIcon = Icons.schedule_outlined;
      actionColor = const Color(0xFF78909C);
    } else if (statusUpper == 'DELIVERED') {
      actionLabel = 'Delivered';
      actionIcon = Icons.check_circle_outline;
      actionColor = Colors.green[700]!;
    } else if (statusUpper == 'COMPLETED' ||
        statusUpper == 'RESOLVED' ||
        statusUpper == 'VERIFIED' ||
        statusUpper == 'ACTIVE' ||
        statusUpper == 'ACCEPTED') {
      actionLabel = 'Completed';
      actionIcon = Icons.check_circle_outline;
      actionColor = Colors.green[700]!;
    } else if (statusUpper == 'ATTENDING') {
      actionLabel = 'Attending';
      actionIcon = Icons.person_outline;
      actionColor = const Color(0xFF7986CB);
    } else if (statusUpper == 'REASSIGN') {
      actionLabel = 'Reassigned';
      actionIcon = Icons.replay;
      actionColor = const Color(0xFFE65100);
    } else if (statusUpper == 'ON VACATION' || statusUpper == 'ON_VACATION') {
      actionLabel = 'On Vacation';
      actionIcon = Icons.beach_access_outlined;
      actionColor = const Color(0xffDBD300);
    } else {
      actionLabel = statusStr.isNotEmpty ? statusStr : 'Updated';
      actionIcon = Icons.access_time;
      actionColor = Colors.grey[700]!;
    }

    final actionTimeStr = !isPending ? getActionTimeText(task, statusUpper) : '';

    return Row(
      children: [
        // Task Icon
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: getColorForCallType(task.callType).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: getIconForCallType(task.callType).isNotEmpty
                ? ColorFiltered(
                    colorFilter: ColorFilter.mode(
                      getColorForCallType(task.callType),
                      BlendMode.srcIn,
                    ),
                    child: Image.asset(
                      getIconForCallType(task.callType),
                      width: 24,
                      height: 24,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.help_outline,
                          size: 24,
                          color: getColorForCallType(task.callType),
                        );
                      },
                    ),
                  )
                : Icon(
                    Icons.help_outline,
                    size: 24,
                    color: getColorForCallType(task.callType),
                  ),
          ),
        ),
        const SizedBox(width: 12),

        // Task Content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Customer Message
              Text(
                task.customerMessage.isNotEmpty
                    ? task.customerMessage
                    : "No message",
                style: GoogleFonts.poppins(
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 8),

              // Task Details Row
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    // Task ID
                    Text(
                      "#${task.sl}",
                      style: GoogleFonts.poppins(
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(width: 24),

                    // Call Type Icon with Tooltip
                    if (getIconForCallType(task.callType).isNotEmpty) ...[
                      Tooltip(
                        message: getActivityType(task.callType),
                        child: Image.asset(
                          getIconForCallType(task.callType),
                          width: 16,
                          height: 16,
                          color: Colors.red,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.help_outline,
                              size: 16,
                              color: Colors.red,
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 24),
                    ],

                    // Channel Icon
                    Image.asset(
                      getChannelIcon(task.selectedChannel),
                      width: 16,
                      height: 16,
                      color: Colors.grey[600],
                    ),
                    const SizedBox(width: 24),

                    // Customer Name
                    Icon(Icons.person, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      task.customerName.isNotEmpty && task.customerName != '-'
                          ? task.customerName
                          : "N/A",
                      style: GoogleFonts.poppins(
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Customer Code
                    Icon(Icons.badge_outlined, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      task.customerCode.isNotEmpty && task.customerCode != '-'
                          ? task.customerCode
                          : "N/A",
                      style: GoogleFonts.poppins(
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Customer Phone
                    Icon(Icons.phone, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      task.customerMainPhoneNumber.isNotEmpty &&
                              task.customerMainPhoneNumber != '-'
                          ? task.customerMainPhoneNumber
                          : (task.customerPhoneNumber.isNotEmpty &&
                                  task.customerPhoneNumber.first.toString() != '-'
                              ? task.customerPhoneNumber.first.toString()
                              : "N/A"),
                      style: GoogleFonts.poppins(
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              // Additional Info Wrap
              Wrap(
                spacing: 16,
                runSpacing: 4,
                children: [
                  _buildInfoField(Icons.receipt_long_outlined, "Order No",
                      task.orderNumber, showCopy: true),
                  _buildInfoField(Icons.alt_route, "Route", routeStr),
                  _buildInfoField(Icons.location_on_outlined, "Location", locationStr),
                  _buildInfoField(Icons.apartment, "Building", buildingStr),
                  _buildInfoField(Icons.layers_outlined, "Floor", task.customerFloorNo),
                  _buildInfoField(Icons.meeting_room_outlined, "Room", task.customerRoomNo),
                  _buildInfoField(
                    Icons.person_add_outlined,
                    "Agent",
                    (task.addedAdminType.isNotEmpty &&
                            task.addedAdminType != '-' &&
                            task.addedAdminType.toLowerCase() != 'customer care')
                        ? task.addedAdminType
                        : task.agentName,
                    iconColor: Colors.red,
                  ),
                  if (task.assignedTo.isNotEmpty && task.assignedTo != '-')
                    _buildInfoField(
                      Icons.assignment_ind_outlined,
                      "Assigned To",
                      task.assignedToDisplay,
                      iconColor: Colors.blue[700],
                    ),
                  if ((task.callType.toLowerCase() == 'phone orders' ||
                          task.callType.toUpperCase() == 'PHONE ORDER' ||
                          task.callType.toUpperCase() == 'PHONEORDER' ||
                          task.callType.toUpperCase() == 'PHONE_ORDER' ||
                          task.callType.toUpperCase() == 'PHONE_ORDERS' ||
                          task.callType.toUpperCase() == 'PHONEORDERS') &&
                      (task.paymentType.trim().toUpperCase() == 'BANK TRANSFER' ||
                          task.paymentType.trim().toUpperCase() == 'BANKTRANSFER' ||
                          task.paymentType.trim().toUpperCase() == 'PAYMENT LINK' ||
                          task.paymentType.trim().toUpperCase() == 'PAYMENTLINK') &&
                      task.referenceCode.isNotEmpty)
                    _buildInfoField(Icons.pin_outlined, "Ref Code", task.referenceCode),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(width: 12),

        // Right-aligned Schedule & Status block
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 1. Booked Date Section
            Row(  
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  'assets/web/icons/calendarIcon.svg',
                  width: 13,
                ),
                const SizedBox(width: 5),
                Text(
                  'Booked: ${getBookingDateTime(task)}',
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF64748B),
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            // Effective Date Section
            const SizedBox(height: 3),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  'assets/web/icons/calendarIcon.svg',
                  width: 13,
                ),
                const SizedBox(width: 5),
                Text(
                  'Effective Date: ${getEffectiveDateTime(task)}',
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF64748B),
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            // 2. Action Date & Time (Completed, Cancelled, Rescheduled, etc.)
            if (!isPending && actionTimeStr.isNotEmpty) ...[
              const SizedBox(height: 3),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(actionIcon, size: 12, color: actionColor),
                  const SizedBox(width: 4),
                  Text(
                    '$actionLabel: $actionTimeStr',
                    style: GoogleFonts.poppins(
                      color: actionColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 11.5,
                    ),
                  ),
                ],
              ),
            ],

            // 3. Acknowledgement & Status Badges
            const SizedBox(height: 6),
            Wrap(
              alignment: WrapAlignment.end,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 6,
              children: [
                _buildAcknowledgmentBadge(task),
                _buildSingleStatusContainer(task),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

/// Clickable card container used across all Activity Log tab screens.
class ActivityLogTaskListCard extends StatelessWidget {
  final ActivityModel task;

  const ActivityLogTaskListCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 16, right: 16, top: 8),
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: Colors.grey.shade200),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ActivityLogTaskDetailsScreen(task: task),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: ActivityLogTaskCard(task: task),
          ),
        ),
      ),
    );
  }
}
