import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../../modalClass/activityModel.dart';
import '../activities_new_structure/activities_new_structure_dashboard.dart' show ActivitiesCallTypeDescription;

// Export the description widget
export '../activities_new_structure/activities_new_structure_dashboard.dart' show ActivitiesCallTypeDescription;

// Task List Item Widget - Reusable across all call type dashboards
class ActivityTaskListItem extends StatelessWidget {
  final ActivityModel task;

  const ActivityTaskListItem({super.key, required this.task});

  String getActivityType(String type) {
    String activityType = '';
    switch (type) {
      case 'TICKET':
        activityType = 'Tickets Raised';
        break;
      case 'PHONEORDER':
        activityType = 'Phone Orders';
        break;
      case 'SHIFT_LOCATION':
        activityType = 'Location Shifted';
        break;
      case 'MARK VACATION':
        activityType = 'On Vacation';
        break;
      case 'PRODUCT RETURN':
        activityType = 'Return Product';
        break;
      case 'OTHERCALL':
        activityType = 'Other';
        break;
      case 'NEW_CONNECTION':
        activityType = 'New Connection';
        break;
      case 'SERVICE_REQUEST':
        activityType = 'Service Request';
        break;
      case 'NEW CUSTOMER':
        activityType = 'New Customer';
        break;
      case 'EXISTING CUSTOMER':
        activityType = 'Existing Customer';
        break;
      default:
        activityType = 'New Connection';
        break;
    }
    return activityType;
  }

  Color getColorForCallType(String callType) {
    switch (callType.toUpperCase()) {
      case 'PHONEORDER':
        return Colors.blue[700]!;
      case 'TICKET':
        return Colors.orange[700]!;
      case 'SERVICE_REQUEST':
        return Colors.orange[700]!;
      case 'NEW CUSTOMER':
      case 'EXISTING CUSTOMER':
        return Colors.blue[700]!;
      case 'SHIFT_LOCATION':
        return const Color(0xff00C6E1);
      case 'PRODUCT RETURN':
        return Colors.green[700]!;
      case 'NEW_CONNECTION':
        return Colors.purple[700]!;
      case 'OTHERCALL':
        return Colors.grey[700]!;
      case 'MARK VACATION':
        return const Color(0xffDBD300);
      default:
        return Colors.grey[700]!;
    }
  }

  String getIconForCallType(String callType) {
    switch (callType.toUpperCase()) {
      case 'PHONEORDER':
        return 'assets/web/icons/phoneoRDERbLACKcOLOR.png';
      case 'TICKET':
        return 'assets/web/icons/ticketRaisedWhite.png';
      case 'SERVICE_REQUEST':
        return 'assets/web/icons/serviceBlKcOLORIcons.jpg';
      case 'NEW CUSTOMER':
        return 'assets/web/icons/newCusBlkColor.jpg';
      case 'SHIFT_LOCATION':
        return 'assets/web/icons/locationShiftedBlbColor.jpg';
      case 'PRODUCT RETURN':
        return 'assets/web/icons/return_product_white.png';
      case 'NEW_CONNECTION':
        return 'assets/icons/newCustomerBlkColor.png';
      case 'OTHERCALL':
        return 'assets/web/icons/otherIconBlkColor.png';
      case 'MARK VACATION':
        return 'assets/web/icons/vacation_white.png';
      default:
        return 'assets/icons/all.png';
    }
  }

  String _getChannelIcon(String channel) {
    switch (channel.toLowerCase()) {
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
        return 'assets/web/icons/laptop-phone-sync.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    print("Sl No.............: ${task.sl}, Call Type............: ${task.callType}");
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
            child: ColorFiltered(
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
                task.customerMessage.isNotEmpty ? task.customerMessage : "No message",
                style: GoogleFonts.poppins(
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 8),

              // Task Details Row
              Row(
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

                  // Call Type
                  Text(
                    getActivityType(task.callType),
                    style: GoogleFonts.poppins(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(width: 24),

                  // Channel Icon
                  Image.asset(
                    _getChannelIcon(task.selectedChannel),
                    width: 16,
                    height: 16,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: 4),
                  Text(
                    task.selectedChannel.isNotEmpty
                        ? task.selectedChannel.trim() =="WhatsApp"?
                    "Wati":task.selectedChannel

                        : "Call",                    style: GoogleFonts.poppins(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(width: 24),

                  // Customer Name
                  Icon(Icons.person, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    task.customerName.isNotEmpty ? task.customerName : "N/A",
                    style: GoogleFonts.poppins(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(width: 24),

                  // Date
                  SvgPicture.asset('assets/web/icons/calendarIcon.svg', width: 16),
                  const SizedBox(width: 4),
                  Text(
                    task.callType == 'NEW CUSTOMER' || task.callType == 'NEW_CONNECTION'
                        ? DateFormat('dd MMMM yyyy').format(task.createdDateTime)
                        : task.date,
                    style: GoogleFonts.poppins(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(width: 24),

                  // Time
                  SvgPicture.asset('assets/web/icons/timeHalfPassIcon.svg', width: 16),
                  const SizedBox(width: 4),
                  Text(
                    task.time,
                    style: GoogleFonts.poppins(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(width: 12),

        // Status Display
        _buildStatusDisplay(task),
      ],
    );
  }
}

// Status Display Widget
Widget buildActivityStatusDisplay(ActivityModel task) {
  Color backgroundColor;
  Color textColor;
  IconData? icon;
  Image? image;
  String status = "";

  String getActivityType(String type) {
    print(type);
    print("type1234433");
    String activityType = '';
    switch (type) {
      case 'TICKET':
        activityType = 'Tickets Raised';
        break;
      case 'PHONEORDER':
        activityType = 'Phone Orders';
        break;
      case 'SHIFT_LOCATION':
        activityType = 'Location Shifted';
        break;
      case 'MARK VACATION':
        activityType = 'On Vacation';
        break;
      case 'PRODUCT RETURN':
        activityType = 'Return Product';
        break;
      case 'OTHERCALL':
        activityType = 'Other';
        break;
      case 'NEW_CONNECTION':
        activityType = 'New Connection';
        break;
      case 'SERVICE_REQUEST':
        activityType = 'Service Request';
        break;
      case 'NEW CUSTOMER':
        activityType = 'New Customer';
        break;
      case 'EXISTING CUSTOMER':
        activityType = 'Existing Customer';
        break;
      default:
        activityType = 'New Connection';
        break;
    }
    return activityType;
  }

  switch (getActivityType(task.callType)) {
    case 'Phone Orders':
      status = (task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED' ||
              task.phoneOrderDeliveryStatus.trim().toUpperCase() == 'CANCELLED')
          ? 'CANCELLED'
          : task.phoneOrderDeliveryStatus;
      break;
    case 'Tickets Raised':
      status = task.customerStatus;
      break;
    case 'Service Request':
      status = task.customerStatus;
      break;
    case 'New Customer':
      status = task.customerStatus;
      break;
    case 'Location Shifted':
      status = task.shiftedStatus;
      break;
    case 'Return Product':
      status = task.returnStatus;
      break;
    case 'New Connection':
      status = task.customerStatus;
      break;
    case 'Other':
      status = task.customerStatus;
      break;
    case 'On Vacation':
      status = task.vacationStatus;
      break;
    case 'Existing Customer':
    case 'EXISTING CUSTOMER':
      status = task.calledStatus;
      break;
    default:
      status = task.customerStatus;
  }

  switch (status.toUpperCase()) {
    case 'PENDING':
      backgroundColor = const Color(0xffFFF5CC);
      textColor = const Color(0xffE5B800);
      image = const Image(
        image: AssetImage("assets/web/pending_icon.png"),
        height: 15,
        width: 15,
      );
      break;
    case 'ATTENDING':
      backgroundColor = Colors.purple[100]!;
      textColor = Colors.purple[800]!;
      icon = Icons.person;
      break;
    case 'COMPLETED':
    case 'DELIVERED':
    case 'RESOLVED':
    case 'VERIFIED':
    case 'ACTIVE':
      backgroundColor = Colors.green[100]!;
      textColor = Colors.green[800]!;
      icon = Icons.check;
      break;
    case 'CANCELLED':
    case 'CANCELED':
      backgroundColor = const Color(0xFFFFEBEE);
      textColor = const Color(0xFFC62828);
      icon = Icons.cancel;
      break;
    default:
      backgroundColor = Colors.grey[100]!;
      textColor = Colors.grey[800]!;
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
          status=="ON_VACATION"?"Vacation":status,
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

// Helper function for status display (used internally)
Widget _buildStatusDisplay(ActivityModel task) {
  return buildActivityStatusDisplay(task);
}





