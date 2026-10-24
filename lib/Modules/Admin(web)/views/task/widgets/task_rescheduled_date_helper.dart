import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Modules/Admin(web)/models/phoneOrderModel.dart';
import 'package:riviere/Modules/Admin(web)/models/raiseTicketModel.dart';
import 'package:riviere/Modules/Customer Care (Web)/modalClass/activityModel.dart';

/// Helper to format raw date/time strings to UAE formatted time string
String formatTaskUAEActivityTime(dynamic rawVal) {
  if (rawVal == null) return "-";
  final str = rawVal.toString().trim();
  if (str.isEmpty || str == '-' || str == 'null' || str == 'N/A') return "-";
  final formatted = ActivityModel.formatToUAEFormattedTime(rawVal);
  return formatted != "-" ? formatted : str;
}

/// Builds the "Rescheduled: <date>" text widget for [ActivityModel]
/// exactly matching `activities_new_structure_dashboard.dart` (lines 2542-2586).
Widget buildActivityRescheduledDateBadge(ActivityModel task) {
  if (task.rescheduledDate == "-" || task.rescheduledDate.isEmpty) {
    return const SizedBox.shrink();
  }

  final isTicket = task.callType.trim().toUpperCase() == 'TICKET' ||
      task.callType.trim().toUpperCase() == 'TICKETS RAISED';
  if (isTicket) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Text(
        'Rescheduled: ${formatTaskUAEActivityTime(task.rescheduledDate)}',
        style: GoogleFonts.poppins(
          color: Colors.orange[700],
          fontWeight: FontWeight.w500,
          fontSize: 13,
        ),
      ),
    );
  }

  // Try ISO parse first (RESCHEDULED_DATE_STR like "2026-06-23")
  // then fallback to "dd-MM-yyyy" format
  DateTime? parsed = DateTime.tryParse(task.rescheduledDate);
  if (parsed == null) {
    try {
      parsed = DateFormat('dd-MM-yyyy').parse(task.rescheduledDate);
    } catch (_) {}
  }
  if (parsed == null) {
    try {
      parsed = DateFormat('yyyy-MM-dd').parse(task.rescheduledDate);
    } catch (_) {}
  }

  if (parsed != null) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Text(
        'Rescheduled: ${DateFormat('dd MMMM yyyy').format(parsed)}',
        style: GoogleFonts.poppins(
          color: Colors.orange[700],
          fontWeight: FontWeight.w500,
          fontSize: 13,
        ),
      ),
    );
  }

  return Padding(
    padding: const EdgeInsets.only(top: 4),
    child: Text(
      'Rescheduled: ${task.rescheduledDate}',
      style: GoogleFonts.poppins(
        color: Colors.orange[700],
        fontWeight: FontWeight.w500,
        fontSize: 13,
      ),
    ),
  );
}

/// Builds the "Rescheduled: <date>" text widget for [PhoneOrderModelAdmin].
Widget buildPhoneOrderRescheduledDateBadge(PhoneOrderModelAdmin order) {
  final resDate = order.phoneOrderRescheduledDate ?? order.rescheduledDate;
  final isRescheduled = order.phoneOrderStatus.trim().toUpperCase() == 'RESCHEDULED' ||
      resDate != null ||
      order.phoneOrderRescheduledRemark.isNotEmpty;

  if (!isRescheduled && resDate == null) {
    return const SizedBox.shrink();
  }

  String formattedDate = '';
  if (resDate != null) {
    formattedDate = DateFormat('dd MMMM yyyy').format(resDate);
  } else if (order.phoneOrderRescheduledRemark.isNotEmpty) {
    formattedDate = order.phoneOrderRescheduledRemark;
  }

  if (formattedDate.isEmpty) return const SizedBox.shrink();

  return Padding(
    padding: const EdgeInsets.only(top: 4),
    child: Text(
      'Rescheduled: $formattedDate',
      style: GoogleFonts.poppins(
        color: Colors.orange[700],
        fontWeight: FontWeight.w500,
        fontSize: 13,
      ),
    ),
  );
}

/// Builds the "Rescheduled: <date>" text widget for [RaiseTicketModelAdmin].
Widget buildTicketRescheduledDateBadge(RaiseTicketModelAdmin ticket) {
  final resDate = ticket.rescheduledDate;
  final isRescheduled = ticket.ticketStatus.trim().toUpperCase() == 'RESCHEDULED' ||
      resDate != null;

  if (!isRescheduled && resDate == null) {
    return const SizedBox.shrink();
  }

  String displayStr = '';
  if (resDate != null) {
    displayStr = DateFormat('dd MMMM yyyy').format(resDate);
  } else if (ticket.rescheduledRemark.isNotEmpty) {
    displayStr = ticket.rescheduledRemark;
  }

  if (displayStr.isEmpty) return const SizedBox.shrink();

  return Padding(
    padding: const EdgeInsets.only(top: 4),
    child: Text(
      'Rescheduled: $displayStr',
      style: GoogleFonts.poppins(
        color: Colors.orange[700],
        fontWeight: FontWeight.w500,
        fontSize: 13,
      ),
    ),
  );
}
